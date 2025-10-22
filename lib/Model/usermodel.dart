

class Data {
  int? id;
  String? name;
  String? gender;
  String? mobile;
  String? email;
  String? address;
  String? city;
  String? photo;
  String? createdAt;

  Data({
    this.id,
    this.name,
    this.gender,
    this.mobile,
    this.email,
    this.address,
    this.city,
    this.photo,
    this.createdAt,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    gender = json['gender'];
    mobile = json['mobile'];
    email = json['email'];
    address = json['address'];
    city = json['city'];
    photo = json['photo'];
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['name'] = name;
    data['gender'] = gender;
    data['mobile'] = mobile;
    data['email'] = email;
    data['address'] = address;
    data['city'] = city;
    data['photo'] = photo;
    data['created_at'] = createdAt;
    return data;
  }
}
