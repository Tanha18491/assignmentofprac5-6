import 'dart:io';

void main() {
  File file = File('hello.txt');
  file.writeAsStringSync('Tanha');
  print('Name written to hello.txt');
}
