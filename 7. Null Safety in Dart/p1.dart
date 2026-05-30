// In Dart null safety, the `?` operator is used to declare a nullable type.
// It means a variable can hold either a value of that type or null.

void main() {
  int? mayBeNull = null; // `int?` means this can be an int or null.
  String? maybeString;

  // The `?.` operator is also used for null-aware access.
  // If the left-hand side is null, the expression returns null instead of throwing.
  print(maybeString?.length); // prints: null

  // Without `?` on the type, `int value = null;` would be invalid.
  // The `?` in the type helps Dart distinguish nullable types from non-nullable ones.
}
