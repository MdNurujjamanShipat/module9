

// Zoo Management System

abstract class Animal {

  String _name;

  Animal(this._name);


  String getName() => _name;

  String makeSound();
}

class Lion extends Animal {
  double _maneSize; // private property

  Lion(String name, this._maneSize) : super(name);

  double get maneSize => _maneSize;

  set maneSize(double size) {
    if (size > 0) {
      _maneSize = size;
    } else {
      print("Invalid mane size! Must be positive.");
    }
  }

  @override
  String makeSound() => "Roar!";
}

class Elephant extends Animal {
  double _trunkLength; // private property

  Elephant(String name, this._trunkLength) : super(name);

  double get trunkLength => _trunkLength;

  set trunkLength(double length) {
    if (length > 0) {
      _trunkLength = length;
    } else {
      print("Invalid trunk length! Must be positive.");
    }
  }

  @override
  String makeSound() => "Trumpet!";
}

class Parrot extends Animal {
  int _vocabularySize; // private property

  // Constructor
  Parrot(String name, this._vocabularySize) : super(name);

  int get vocabularySize => _vocabularySize;

  // Setter with validation
  set vocabularySize(int size) {
    if (size >= 0) {
      _vocabularySize = size;
    } else {
      print("Invalid vocabulary size! Cannot be negative.");
    }
  }

  @override
  String makeSound() => "Squawk! Hello!";
}

void main() {
  // Create a list
  List<Animal> zoo = [];

  // Add animals
  zoo.add(Lion("Simba", 25.5));
  zoo.add(Elephant("Dumbo", 150.0));
  zoo.add(Parrot("Polly", 50));

  // Loop and print details
  for (var animal in zoo) {
    print("Animal Name: ${animal.getName()}");

    if (animal is Lion) {
      print("Mane Size: ${animal.maneSize} cm");
    } else if (animal is Elephant) {
      print("Trunk Length: ${animal.trunkLength} cm");
    } else if (animal is Parrot) {
      print("Vocabulary Size: ${animal.vocabularySize} words");
    }

    print("Sound: ${animal.makeSound()}");
    print("-------------------------");
  }
}
