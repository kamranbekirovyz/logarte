import 'package:flutter_test/flutter_test.dart';
import 'package:logarte/logarte.dart';

void main() {
  test('log buffer keeps the newest entries and drops the oldest', () {
    final logarte = Logarte(logBufferLength: 3, disableDebugConsoleLogs: true);

    List<String> messages() =>
        logarte.logs.value.map((e) => e.contents.first).toList();

    for (var i = 1; i <= 4; i++) {
      logarte.log('Request $i');
    }
    expect(messages(), ['Request 4', 'Request 3', 'Request 2']);

    logarte.log('Request 5');
    expect(messages(), ['Request 5', 'Request 4', 'Request 3']);
  });
}
