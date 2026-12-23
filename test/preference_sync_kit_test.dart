import 'dart:async';
import 'package:test/test.dart';
import 'package:preference_sync_kit/preference_sync_kit.dart';

void main() {
  test('older reads cannot replace recent values', () async {
    final old = Completer<int>();
    var first = true;
    final pref = PreferenceSync<int>(() async {
      if (!first) return 2;
      first = false;
      return old.future;
    });
    final changes = pref.changes.toList();
    final lateRead = pref.refresh();
    await pref.refresh();
    await pref.refresh();
    old.complete(1);
    expect(await lateRead, isFalse);
    expect(pref.value, 2);
    await pref.close();
    expect(await changes, [2]);
  });
}
