import 'package:dio/dio.dart';
import 'package:shopping/Models/ProductsModel.dart';

class Productservice {

  static Dio dio =Dio();
  static Future<Productsmodel>productsdata()async{
      try{
               Response response=await dio.get('https://e-shoppingapi.runasp.net/api/products');
             return  Productsmodel.fromJson(response.data);
      }catch(o){
        throw Exception(o.toString());
      }
  }
}