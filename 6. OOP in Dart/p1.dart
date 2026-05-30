
class Laptop {
	int id;
	String name;
	int ram; // in GB

	Laptop(this.id, this.name, this.ram);

	@override
	String toString() => 'Laptop(id: $id, name: $name, ram: ${ram}GB)';
}

void main() {
	var l1 = Laptop(1, 'Dell Inspiron', 8);
	var l2 = Laptop(2, 'HP Pavilion', 16);
	var l3 = Laptop(3, 'MacBook Air', 8);

	var laptops = [l1, l2, l3];

	for (var l in laptops) {
		print(l);
	}
}
