class Cartmodel {
  //  "status": true,
  //   "message": "Products retrieved successfully.",
  //   "data"
//gggggggg
  //kkkkk
    bool status;
    String message;
    List<dynamic>data;
    Cartmodel({required this.status, required this.message, required this.data});
factory Cartmodel.fromJson(Map<String,dynamic>json){
  return Cartmodel(
    status: json['status'],
    message: json['message'],
    data: json['data'],
  );
}
}
