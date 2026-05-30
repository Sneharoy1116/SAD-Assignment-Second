import 'dart:io';

Future<void> main() async {
  final csvFile = File('students.csv');

  final students = [
    ['Name', 'Age', 'Address'],
    ['Alice Johnson', '20', '123 Maple Street'],
    ['Bob Williams', '22', '456 Oak Avenue'],
    ['Cathy Brown', '19', '789 Pine Road'],
  ];

  final csvContent = students
      .map((row) => row.map(_escapeField).join(','))
      .join('\n');

  await csvFile.writeAsString(csvContent);
  print('CSV file written to ${csvFile.path}\n');

  final lines = await csvFile.readAsLines();
  print('Contents of students.csv:');
  for (var line in lines) {
    print(line);
  }
}

String _escapeField(String value) {
  if (value.contains(',') || value.contains('"') || value.contains('\n')) {
    final escaped = value.replaceAll('"', '""');
    return '"$escaped"';
  }
  return value;
}
