class House {
  int id;
  String name;
  double price;

  House(this.id, this.name, this.price);

  @override
  String toString() {
    return 'House(id: $id, name: $name, price: \$${price.toStringAsFixed(2)})';
  }
}

void main() {
  var house1 = House(1, 'Oak Villa', 150000);
  var house2 = House(2, 'Maple Cottage', 185500);
  var house3 = House(3, 'Pine Estate', 220750);

  var houses = [house1, house2, house3];

  for (var house in houses) {
    print(house);
  }
}
