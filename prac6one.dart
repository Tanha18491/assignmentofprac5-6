class Laptop {
  int id;
  String name;
  int ram;

  Laptop(this.id, this.name, this.ram);
}

void main() {
  Laptop l1 = Laptop(1, "Dell", 8);
  Laptop l2 = Laptop(2, "HP", 16);
  Laptop l3 = Laptop(3, "Asus", 12);

  List<Laptop> laptops = [l1, l2, l3];

  for (var laptop in laptops) {
    print("ID: ${laptop.id}, Name: ${laptop.name}, RAM: ${laptop.ram}GB");
  }
}
