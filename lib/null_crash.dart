// class User {
//   String? name;
//   int? age;
//
//   void printInfo() {
//     print('Name length: ${name!.length}');
//     print('Age: $age');
//   }
// }

class User {
  final String name;
  final int age;

  User({required this.name, required this.age});

  void printInfo() {
    print('Name length: ${name.length}');
    print('Age: $age');
  }
}
