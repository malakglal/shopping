import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:shopping/Provider/Providerr.dart';
import 'package:shopping/Screens/CartScreen.dart';

class Productscreen extends StatelessWidget {
    Productscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor:const Color.fromARGB(255, 222, 149, 185),
          title: Center(child: Text("Shopping")),
          actions: [
            IconButton(onPressed: (){
               Navigator.push(context, MaterialPageRoute(builder: 
               ((context) => Cartscreen()
               )));
            }
            
            , icon: Icon(Icons.shopping_cart),color:const Color.fromARGB(255, 237, 88, 138),)
          ],
      ),

          body: Consumer<Providerr>(builder: 
                (builder,provider,child){
                  final b=provider.productsmodel?.data;
                  if(b==null){
                    provider.productprovider();
                  }
                  return GridView.builder(gridDelegate: 
                  SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
                  mainAxisSpacing: 10.0,
                  crossAxisSpacing: 10.0
                  ),
                  itemCount: provider.productsmodel?.data.length??0,
                   itemBuilder: (context, index) {
                       return Card(
                      
                                elevation: 60,
                             child: Column(
                               children: [

                                Expanded(
                                  child: Image.network(provider.productsmodel!.data[index]['image'],
                                  fit: BoxFit.cover,
                                  ),
                                  
                                   ),


                                  Expanded(
                                    flex: 1,
                                    child: SingleChildScrollView(child:
                                    Column(
                                      children: [
                                                 Text(provider.productsmodel!.data[index]['name']),
                                        Text(provider.productsmodel!.data[index]['description']),
                                         Text(provider.productsmodel!.data[index]['price'].toString(),style: TextStyle(color: Colors.green),),
                                      ],
                                    ),
                                    
                                    )

                                      
                                      
                                  ),
                                  ElevatedButton(onPressed: ()async{
                                        await provider.addcartprovider(
                                          provider.productsmodel!.data[index]['id'],1

                                        );
                                  }
                                  
                                  , child: Text("Add To Cart"))
                               ],
                             ),
                        );
                       
                   },
                   
                   );
                }
                )
    
    );
  }
}