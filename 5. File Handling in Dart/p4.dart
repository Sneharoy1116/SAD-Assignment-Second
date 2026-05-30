import 'dart:io';

void main() async {
  final source = File('hello.txt');
  final destination = File('hello_copy.txt');

  try {
    await source.copy(destination.path);
    print('Copied hello.txt to hello_copy.txt');
  } catch (e) {
    print('Error copying file: $e');
  }
}
