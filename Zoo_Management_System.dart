
abstract class Animal {
  String _name; 

  
  Animal(this._name);

  
  String getName() {
    return _name;
  }


  void makeSound();
}



class Lion extends Animal {
  double _maneSize; 

  Lion(String name, this._maneSize) : super(name);

  
  double get maneSize => _maneSize;

  
  set maneSize(double value) {
    if (value <= 0) {
      throw Exception("Mane size must be positive.");
    }
    _maneSize = value;
  }

  @override
  void makeSound() {
    print("Roarrr!");
  }
}



class Elephant extends Animal {
  double _trunkLength; 

  Elephant(String name, this._trunkLength) : super(name);

  double get trunkLength => _trunkLength;

  set trunkLength(double value) {
    if (value <= 0) {
      throw Exception("Trunk length must be positive.");
    }
    _trunkLength = value;
  }

  @override
  void makeSound() {
    print("Pawoooo!");
  }
}


class Parrot extends Animal {
  int _vocabularySize; 

  Parrot(String name, this._vocabularySize) : super(name);

  int get vocabularySize => _vocabularySize;

  set vocabularySize(int value) {
    if (value < 0) {
      throw Exception("Vocabulary size cannot be negative.");
    }
    _vocabularySize = value;
  }

  @override
  void makeSound() {
    print("Squawk! Hello!");
  }
}



void main() {
  List<Animal> zoo = [];

  
  Lion lion = Lion("Simba", 25.5);
  Elephant elephant = Elephant("Dumbo", 150.0);
  Parrot parrot = Parrot("Polly", 50);

  
  zoo.addAll([lion, elephant, parrot]);

  
  for (var animal in zoo) {
    print("Animal Name: ${animal.getName()}");

    if (animal is Lion) {
      print("Mane Size: ${animal.maneSize} cm");
    } else if (animal is Elephant) {
      print("Trunk Length: ${animal.trunkLength} cm");
    } else if (animal is Parrot) {
      print("Vocabulary Size: ${animal.vocabularySize} words");
    }

    print("Sound: ");
    animal.makeSound();
    print("---------------------------");
  }
}
