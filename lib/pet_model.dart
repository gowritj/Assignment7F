class Pet {
  String id;
  String name;
  String age;
  String breed;
  String location;
  String imageUrl;
  String ownerId;

  Pet({
    required this.id,
    required this.name,
    required this.age,
    required this.breed,
    required this.location,
    required this.imageUrl,
    required this.ownerId,
  });

  factory Pet.fromMap(String id, Map<String, dynamic> data) {
    return Pet(
      id: id,
      name: data['name'],
      age: data['age'],
      breed: data['breed'],
      location: data['location'],
      imageUrl: data['imageUrl'],
      ownerId: data['ownerId'],
    );
  }
}
