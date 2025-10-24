import 'dart:io';

void main() async {
  File sourceFile = File('hello.txt');
  await sourceFile.copy('hello_copy.txt');
  print('File copied to hello_copy.txt');
}
