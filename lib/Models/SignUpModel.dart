class Signupmodel {

bool status;
String message;
 
 
Signupmodel({required this.status, required this.message});
factory Signupmodel.fromJson(Map<String,dynamic>json){
  return Signupmodel(
    status: json['status'],
    message: json['message'],
    
  );
} 
}