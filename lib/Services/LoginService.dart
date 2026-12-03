import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shopping/Models/LoginModel.dart';

class LoginService {

  static Dio dio = Dio();
   static late SharedPreferences g;

  static Future<Loginmodel>logindata({
    required String email,
    required String password,
  }) async{
    try{
         g=await SharedPreferences.getInstance();
            Response response = await dio.post("https://e-shoppingapi.runasp.net/api/auth/login",data: {
             
              "email":email,
              "password":password,
            });
           
           if(response.data['status']==true){
      await g.setString("token", response.data['data']['token']);
           }

            return Loginmodel.fromJson(response.data);
    }catch(e){
      throw Exception(e.toString());
    }
  }

}