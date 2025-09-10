import 'dart:convert';

CustomeridxGetResponse customeridxGetResponseFromJson(String str) =>
    CustomeridxGetResponse.fromJson(json.decode(str));

String customeridxGetResponseToJson(CustomeridxGetResponse data) =>
    json.encode(data.toJson());

class CustomeridxGetResponse {
  int idx;
  String fullname;
  String phone;
  String email;
  String image;

  CustomeridxGetResponse({
    required this.idx,
    required this.fullname,
    required this.phone,
    required this.email,
    required this.image,
  });

  factory CustomeridxGetResponse.fromJson(Map<String, dynamic> json) =>
      CustomeridxGetResponse(
        idx: json["idx"],
        fullname: json["fullname"],
        phone: json["phone"],
        email: json["email"],
        image: json["image"],
      );

  Map<String, dynamic> toJson() => {
    "idx": idx,
    "fullname": fullname,
    "phone": phone,
    "email": email,
    "image": image,
  };
}
