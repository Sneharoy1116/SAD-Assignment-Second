import 'dart:io';

void main() {
  final file = File('hello.txt');
  file.writeAsStringSync('Mritt\n', mode: FileMode.append, flush: true);
  print('Added name to hello.txt');
}
