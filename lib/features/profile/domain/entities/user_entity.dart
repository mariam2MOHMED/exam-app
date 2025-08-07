class UserEntity{
  String?id;
  String?username;
  String?firstName;
  String?lastName;
  String?email;
  String?phone;
  String?role;
  String?createdAt;
  bool?isVerified;
  String?password;
  UserEntity(
      {this.id,
    this.username,
    this.firstName,
    this.lastName,
        this.password,
    this.email,
    this.phone,
    this.role,
    this.createdAt,
    this.isVerified}
      );

}
