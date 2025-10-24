import 'dart:io';

void main() async {
  File file = File('students.csv');

  List<String> students = [
    'Name,Age,Address',
    'Tanha,21,Dhaka',
    'Ayesha,22,Chittagong',
    'Anika,23,Khulna',
  ];

  await file.writeAsString(students.join('\n'));
  print('Student data written to students.csv');

  String contents = await file.readAsString();
  print('\nReading from students.csv:\n$contents');
}
