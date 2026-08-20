class Contact {
  int? id;
  String name;
  String phone;
  String email;
  String address;
  int isFavorite; 

  Contact({
    this.id,
    required this.name,
    required this.phone,
    this.email = '',
    this.address = '',
    this.isFavorite = 0,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'email': email,
      'address': address,
      'isFavorite': isFavorite,
    };
  }

  factory Contact.fromMap(Map<String, dynamic> map) {
    return Contact(
      id: map['id'],
      name: map['name'],
      phone: map['phone'],
      email: map['email'],
      address: map['address'],
      isFavorite: map['isFavorite'],
    );
  }

  // name short form showing in contact avatar icon
  String get initials {
    List<String> nameSplit = name.trim().split(' ');
    if (nameSplit.length >= 2) {
      return (nameSplit[0][0] + nameSplit[1][0]).toUpperCase();
    } else if (nameSplit.length == 1 && nameSplit[0].isNotEmpty) {
      return nameSplit[0][0].toUpperCase();
    }
    return '';
  }
}