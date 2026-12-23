# preference_sync_kit

Refresh typed preference values and prevent stale asynchronous reads from replacing newer results.

## Install from GitHub

Add this entry to your app’s dependencies in pubspec.yaml and run `flutter pub get`. Pin a reviewed commit instead of main for reproducible builds.

~~~yaml
dependencies:
  preference_sync_kit:
    git:
      url: https://github.com/kalai7788/preference_sync_kit.git
      ref: main
~~~

## Using it with [shared_preferences](https://pub.dev/packages/shared_preferences)

This is an independent helper. Add the plugin separately and import `package:preference_sync_kit/preference_sync_kit.dart`. The snippet uses app-specific callbacks and assumes the plugin is imported.

~~~dart
final prefs = SharedPreferencesAsync();
final theme = PreferenceSync<String?>(() => prefs.getString('theme'));
final subscription = theme.changes.listen(updateTheme);
await theme.refresh();
~~~

Refresh again on resume or after an external write. Only the latest request can update the value. This is a broadcast stream without replay. Cancel the subscription and await theme.close() during teardown.

## Tests

Run `dart pub get` and `dart test` in this repository. See the [test cases](test/preference_sync_kit_test.dart) for executable examples.

[MIT license](LICENSE)
