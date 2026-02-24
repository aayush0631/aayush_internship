import 'package:test/test.dart';
import 'package:my_first_dart_project/my_first_dart_project.dart' as my_first_dart_project;


void main() {
  test('sum_diff', () {
    expect(my_first_dart_project.firstPrint(), 10);
  });
}
