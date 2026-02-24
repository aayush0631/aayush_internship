import 'package:test/test.dart';
import 'package:my_first_dart_project/variables.dart';

void main (){
  test('present() should increase attendance and internWorking', () {
    // Reset static before test
    InternLog.internWorking = null;

    // Create intern
    var intern = InternLog('Aayush');

    // Call present
    intern.present();

    // Simple checks
    expect(intern.attendance, 1);
    expect(InternLog.internWorking, 1);
  });
}