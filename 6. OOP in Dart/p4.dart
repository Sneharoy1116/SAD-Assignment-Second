class Animal {
  int id;
  String name;
  String color;

  Animal({required this.id, required this.name, required this.color});

  void showDetails() {
    print('ID: $id');
    print('Name: $name');
    print('Color: $color');
  }
}

class Cat extends Animal {
  String sound;

  Cat({required int id, required String name, required String color, required this.sound})
      : super(id: id, name: name, color: color);

  @override
  void showDetails() {
    super.showDetails();
    print('Sound: $sound');
  }
}

void main() {
  Cat cat = Cat(id: 1, name: 'Whiskers', color: 'Gray', sound: 'Meow');
  cat.showDetails();
}
