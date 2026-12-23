import 'dart:async';

/// One typed preference. Supply an uncached reader or reload before reading.
class PreferenceSync<T> {
  PreferenceSync(this.read);
  final Future<T> Function() read;
  final _updates = StreamController<T>.broadcast();
  int _revision = 0;
  bool _loaded = false;
  T? _value;

  Stream<T> get changes => _updates.stream;
  bool get loaded => _loaded;
  T? get value => _value;

  /// Returns false if a newer refresh superseded this read.
  Future<bool> refresh() async {
    if (_updates.isClosed) throw StateError('PreferenceSync is closed');
    final ticket = ++_revision;
    final result = await read();
    if (ticket != _revision) return false;
    final changed = !_loaded || _value != result;
    _loaded = true;
    _value = result;
    if (changed) _updates.add(result);
    return true;
  }

  Future<void> close() {
    _revision++;
    return _updates.close();
  }
}
