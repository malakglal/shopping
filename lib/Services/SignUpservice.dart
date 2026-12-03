import 'package:dio/dio.dart';
import 'package:shopping/Models/SignUpModel.dart';
class Signupservice {

  static Dio dio = Dio();
  static Future<Signupmodel>signupdata({
    required String name,
    required String email,
    required String password,
  }) async{
    try{
            Response response = await dio.post("https://e-shoppingapi.runasp.net/api/auth/register",data: {
              "name":name,
              "email":email,
              "password":password,
            });
            return Signupmodel.fromJson(response.data);
    }catch(e){
      throw Exception(e.toString());
    }
  }

}