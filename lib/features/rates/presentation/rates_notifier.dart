import 'dart:async';

import 'package:flutter/foundation.dart';

import 'package:finwise/core/api/api_exception.dart';
import 'package:finwise/core/state/view_state.dart';
import 'package:finwise/features/rates/domain/rates_repository.dart';
import 'package:finwise/features/rates/domain/rates_snapshot.dart';

class RatesNotifier extends ChangeNotifier {
  RatesNotifier(this._repository, this._cache, {DateTime Function()? clock})
      : _clock = clock ?? DateTime.now;

  final RatesRepository _repository;
  final RatesCache _cache;
  final DateTime Function() _clock;

  ViewState<RatesView> _state = const Loading();
  String _base = 'KZT';
  String _query = '';
  bool _refreshing = false;
  bool _started = false;
  int _generation = 0;
  bool _disposed = false;

  ViewState<RatesView> get state => _state;
  String get base => _base;
  String get query => _query;
  bool get isRefreshing => _refreshing;
  DateTime now() => _clock();

  RatesSnapshot? get snapshot => switch (_state) {
        Ready(:final data) => data.snapshot,
        _ => null,
      };

  /// The searched list; empty when the search matches nothing.
  List<CurrencyRate> get visible => switch (_state) {
        Ready(:final data) => data.filter(_query),
        _ => const [],
      };

  /// Safe to call from initState: the load starts in a microtask, after the
  /// current build.
  void ensureLoaded(String base) {
    if (_started && base == _base) return;
    _started = true;
    scheduleMicrotask(() => load(base: base));
  }

  /// Network first; on any failure fall back to the file cache and mark the
  /// data as stale. Only with no cache at all does the screen show an error.
  Future<void> load({String? base}) async {
    _started = true;
    if (base != null && base != _base) {
      _base = base;
      _state = const Loading();
    }
    final generation = ++_generation;
    if (_state is! Ready<RatesView>) _state = const Loading();
    _refreshing = true;
    _notify();
    ViewState<RatesView> next;
    try {
      final fresh = await _repository.fetchLatest(_base);
      await _cache.save(fresh, _clock());
      next = fresh.rates.isEmpty ? const Empty() : Ready(RatesView(snapshot: fresh));
    } on ApiException catch (error) {
      final cached = await _cache.read(_base);
      next = cached == null
          ? Failure(error)
          : Ready(
              RatesView(
                snapshot: cached.snapshot,
                isStale: true,
                cachedAt: cached.savedAt,
                lastError: error,
              ),
            );
    }
    if (generation != _generation) return;
    _state = next;
    _refreshing = false;
    _notify();
  }

  void setQuery(String value) {
    if (value == _query) return;
    _query = value;
    _notify();
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
