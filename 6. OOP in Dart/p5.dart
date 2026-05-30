class Camera {
  int _id;
  String _brand;
  String _color;
  double _price;

  Camera(this._id, this._brand, this._color, this._price);

  int get id => _id;
  set id(int value) => _id = value;

  String get brand => _brand;
  set brand(String value) => _brand = value;

  String get color => _color;
  set color(String value) => _color = value;

  double get price => _price;
  set price(double value) => _price = value;

  @override
  String toString() {
    return 'ID: $_id, Brand: $_brand, Color: $_color, Price: \$${_price.toStringAsFixed(2)}';
  }
}

void main() {
  Camera camera1 = Camera(1, 'Canon', 'Black', 450.0);
  Camera camera2 = Camera(2, 'Nikon', 'Silver', 520.0);
  Camera camera3 = Camera(3, 'Sony', 'White', 600.0);

  print('Camera 1 details: ${camera1.toString()}');
  print('Camera 2 details: ${camera2.toString()}');
  print('Camera 3 details: ${camera3.toString()}');
}
