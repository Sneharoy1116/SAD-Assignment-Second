import 'dart:io';

void main() {
  final file = File('hello_copy.txt');

  if (file.existsSync()) {
    file.deleteSync();
    print('Deleted hello_copy.txt');
  } else {
    print('File hello_copy.txt does not exist.');
  }
}
