import 'dart:io';

void main() {
  final file = File('names.txt');

  // Ensure the file exists and has your name. If it does not exist,
  // write your name first, then append your friend's name.
  if (!file.existsSync()) {
    file.writeAsStringSync('My Name\n');
  }

  final friendName = 'Friend Name';
  file.writeAsStringSync('$friendName\n', mode: FileMode.append);

  print('Appended "$friendName" to ${file.path}.');
}
