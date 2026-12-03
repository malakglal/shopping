class Productsmodel {
  //  "status": true,
  //   "message": "Products retrieved successfully.",
  //   "data"

    bool status;
    String message;
    List<dynamic>data;
    Productsmodel({required this.status, required this.message, required this.data});
factory Productsmodel.fromJson(Map<String,dynamic>json){
  return Productsmodel(
    status: json['status'],
    message: json['message'],
    data: json['data'],
  );
}
}