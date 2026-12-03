import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shopping/Models/CartModel.dart';
class Cartservice {

static Dio dio=Dio();
static late SharedPreferences p;
static String?token;


//init function

    static Future<void>init()async{
           p=await SharedPreferences.getInstance();
           token=p.getString("token");
    }


 // get all cart function

 static Future<Cartmodel>getcart()async{
   try{

    Response r= await dio.get("https://e-shoppingapi.runasp.net/api/Cart",
    options: Options(headers: {"Authorization":"Bearer $token"}),
    );
    return Cartmodel.fromJson(r.data);

   }catch(j){
    throw Exception(j.toString());
   }
 }

 // add function

           static Future<void>addtocart(int productid,num quantity)async{
              try{
                      
                  Response v=await dio.post("https://e-shoppingapi.runasp.net/api/Cart",data: {
                         "ProductId":productid,
                         "Quantity":quantity,
                  },
                  options: Options(headers: {"Authorization":"Bearer $token"})
                  
                  );

              }catch(j){
                 throw Exception(j.toString());
                 }
               }





      //Delete function

       static Future<void>deletecart(int cartid)async{
              try{
                  Response v=await dio.delete("https://e-shoppingapi.runasp.net/api/Cart/$cartid",
                  options: Options(headers: {"Authorization":"Bearer $token"})
                  );
              }catch(j){
                 throw Exception(j.toString());
                 }
               }


          //Update


          static Future<void>Updatecart(int id,num quantity)async{
                 try{
                           Response r=await dio.put('https://e-shoppingapi.runasp.net/api/Cart/$id',
                           data: {"Quantity":quantity},
                           options: Options(headers: {"Authorization":"Bearer $token"})
                           );
                 }catch(j){
                 throw Exception(j.toString());
                 }
          }
}