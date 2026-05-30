import 'dart:io';

void main() {
  for (var i = 1; i <= 100; i++) {
    final file = File('file_$i.txt');
    file.writeAsStringSync('This is file number $i.');
  }
  print('Created 100 files successfully.');
}
