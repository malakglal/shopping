import 'package:flutter/widgets.dart';
 import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping/Provider/Providerr.dart';
import 'package:shopping/Screens/LoginScreen.dart';
import 'package:shopping/Screens/ProductScreen.dart';

class SignupScreen extends StatelessWidget {
    SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final keyform=GlobalKey<FormState>();
    TextEditingController namecontroller=TextEditingController();
     TextEditingController emailcontroller=TextEditingController();
     TextEditingController passwordcontroller=TextEditingController();
    
    return Scaffold(
                  
                backgroundColor: const Color.fromARGB(255, 222, 149, 185),

              body:SingleChildScrollView(
              
             child: Column(
                 children: [
                     Column(
                       children: [
                         Icon(Icons.app_registration,size: 100,),
                         Text(
                          "Register",style: TextStyle(fontSize: 30),)
                          
                       ],
                     ),

                  Consumer<Providerr>(builder: 
                  (builder,provider,child){
                    return Form(
                      key: keyform,
                      child: 
                    Column(
                      children: [
                        TextFormField(
                          controller: namecontroller,
                               decoration: InputDecoration(
                                       labelText:"UserName",
                                       border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(30)
                                       ),
                                       
                               ),
                               validator: (value) {
                                 if(value==null||value.trim().isEmpty){
                                  return "invalid";
                                 }
                                 return null;
                               },
                        ),
                        SizedBox(height: 30,),
                         TextFormField(
                          controller: emailcontroller,
                               decoration: InputDecoration(
                                       labelText:"Email",
                                       border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(30)
                                       ),
                                       
                               ),
                               validator: (value) {
                                 if(value==null||value.trim().isEmpty||!value.contains("@")||!value.contains(".")){
                                  return "invalid";
                                 }
                                 return null;
                               },
                        ),
                         SizedBox(height: 30,),
                         TextFormField(
                          controller: passwordcontroller,
                               decoration: InputDecoration(
                                       labelText:"Password",
                                       border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(30)
                                       ),
                                       
                               ),
                               validator: (value) {
                                 if(value==null||value.trim().isEmpty||value.length<5){
                                  return "invalid";
                                 }
                                 return null;
                               },
                        ),
                        SizedBox(height: 60,),
                        ElevatedButton(onPressed: ()async{
                          if(keyform.currentState!.validate()){
                          await provider.signupprovider(name: namecontroller.text,
                           email: emailcontroller.text,
                            password: passwordcontroller.text
                            );
                            
                               Navigator.push(context, 
                          MaterialPageRoute(builder: 
                             (context)=>Productscreen()
                             )
                               );
                            }
                          }

                        
                        
                        , child: Text("Sign Up")
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                             Text("Already Have Account"),
                            
                            TextButton(onPressed: (){
                                   Navigator.push(context, 
                                   MaterialPageRoute(builder: 
                                   ((context) => Loginscreen()
                                   )
                                   )
                                   );
                            }
                            
                            , child:Text("Log In")),
                          ],
                        )
                      ],
                    )
                    );
                  }
                  )
                        
                 ],
                
              ),
              )
    );
  }
}