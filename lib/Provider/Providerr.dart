 
import 'package:flutter/material.dart';
import 'package:shopping/Models/CartModel.dart';
import 'package:shopping/Models/LoginModel.dart';
import 'package:shopping/Models/ProductsModel.dart';
import 'package:shopping/Models/SignUpModel.dart';
import 'package:shopping/Services/CartService.dart';
import 'package:shopping/Services/LoginService.dart';
import 'package:shopping/Services/ProductService.dart';
import 'package:shopping/Services/SignUpservice.dart';
 
 

 class Providerr extends ChangeNotifier {
    Signupmodel? signupmodel;
  Loginmodel?loginmodel;
Productsmodel?productsmodel;
Cartmodel?cartmodel;
//sign up

          Future<void>signupprovider({
                   required String name,
                  required String email,
                   required String password, 
          })async{
                try{
                    signupmodel=await Signupservice.signupdata(name: name, email: email, password: password);
                    notifyListeners();
                }catch(o){
                  throw Exception(o);
                }
          }


//login

         Future<void>loginprovider({
                
                  required String email,
                   required String password, 
          })async{
                try{
                    loginmodel=await LoginService.logindata(email: email, password: password);
                    notifyListeners();
                }catch(o){
                  throw Exception(o);
                }
          }

          //get products

          Future<void>productprovider()async{
            try{
              productsmodel=await Productservice.productsdata();
             notifyListeners();
            }catch(o){
                  throw Exception(o);
                }
          }


    //get cart
      Future<void>getallcartprovider()async
      {
        cartmodel=await Cartservice.getcart();
        notifyListeners();
      }


    //add 
      Future<void>addcartprovider(int productid,num quantity)async{
      await Cartservice.addtocart(productid, quantity);
      await getallcartprovider();
      notifyListeners();
      }

    //delete

      Future<void>deleteprovider(int cartid)async{
        await Cartservice.deletecart(cartid);
          await getallcartprovider();
            notifyListeners();
      }

          //update

          Future<void>updateprovider(int id,num quantity)async{
              print("Update started");
                print("Cart ID: $id");
  print("Quantity: $quantity");

            await Cartservice.Updatecart(id, quantity);

  print("Update request finished");
            await getallcartprovider();
              notifyListeners();
          }

 }