class House {
  int id;
  String name;
  double price;

  House(this.id, this.name, this.price);
}

void main() {
  House h1 = House(1, "White House", 9000000);
  House h2 = House(2, "Sukher Nir", 3900000);
  House h3 = House(3, "Tanha Villa", 9800000);

  List<House> houses = [h1, h2, h3];

  for (var house in houses) {
    print("ID: ${house.id}, Name: ${house.name}, Price: ${house.price}");
  }
}
