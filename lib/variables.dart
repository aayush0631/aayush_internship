import 'dart:io';

const String appName = 'Attendance System';

late String apiToken;

class InternLog {
  // Instance variables → per intern
  String userName;
  int? attendance; // nullable attendance

  // Static → shared across all interns
  static int? internWorking;

  // Constructor
  InternLog(this.userName);

  // Method to mark present
  void present() {
    // Nullable attendance logic
    if (attendance == null) {
      attendance = 1; // first attendance
    } else {
      attendance = attendance! + 1; // increment
    }
    
    InternLog.internWorking = (InternLog.internWorking ?? 0) + 1;
  }
}

void runInternLog() {
  print('Welcome to $appName');

  late String username;

  // Dynamic → unknown API response
  dynamic apiResponse;

  print('Enter your name:');
  String? input = stdin.readLineSync();

  // Local variable → temporary input validation
  if (input == null || input.isEmpty) {
    print("No username entered");
    return;
  } else {
    username = input;
  }

  // Implicit variable → type obvious
  InternLog intern1 = InternLog(username);

  // Mark attendance
  intern1.present();

  // Simulated API response
  apiResponse = {
    "token": "intern_api_123",
    "expires": 3600,
  };

  // Assign late global variable
  apiToken = apiResponse["token"];

  print('\n--- ATTENDANCE REPORT ---');
  print('Intern Name: ${intern1.userName}');
  print('Attendance Count: ${intern1.attendance}');
  print('Total Interns Working Today: ${InternLog.internWorking}');
  print('API Token (late global): $apiToken');
}
