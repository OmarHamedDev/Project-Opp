abstract class PersonModel {
  late String _id;
  late String _name;
  late double _age;

  PersonModel({required String id, required String name, required double age}) {
    this.id = id;
    this.name = name;
    this.age = age;
  }
  set id(String value) {
    _id = value.trim().isEmpty ? throw ArgumentError("ID is Valid ") : value;
  }

  set name(String value) {
    _name =
        value.trim().isEmpty
            ? throw ArgumentError("Name cannot be empty")
            : value;
  }

  set age(double value) {
    _age =
        value <= 0 ? throw ArgumentError("Age must be greater than 0") : value;
  }

  String get id => _id;
  String get name => _name;
  double get age => _age;

  void viewDetails() {
    print("Id   : $_id");
    print("Name : $_name");
    print("Age  : $_age");
  }
}



