class Loginmodel {

bool status;
String message;
Map<String, dynamic> data;
 
Loginmodel({required this.status, required this.message, required this.data});
factory Loginmodel.fromJson(Map<String,dynamic>json){
  return Loginmodel(
    status: json['status'],
    message: json['message'],
    data: json['data'],
  );
} 
}