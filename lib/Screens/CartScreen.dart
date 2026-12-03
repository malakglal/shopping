import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping/Provider/Providerr.dart';

class Cartscreen extends StatelessWidget {
    Cartscreen({super.key});

  @override
  Widget build(BuildContext context) {
   return Scaffold(
      appBar: AppBar(
        backgroundColor:const Color.fromARGB(255, 222, 149, 185),
          title: Center(child: Text("Your Cart")),
      ),
      
    
      body: Consumer<Providerr>(builder: 
       (builder,provider,child){
        final n=provider.cartmodel?.data;
          if(n==null){
           provider.getallcartprovider();
                 }
              
        return ListView.builder(
          
          itemCount: provider.cartmodel?.data.length??0,
          itemBuilder: (context, index) {
            return Card(
              elevation: 5,
              
                   child: ListTile(
                    leading: Image.network(
                      provider.cartmodel?.data[index]['image']??"",
                      fit: BoxFit.cover,
                    ),
                    
                    title: Text(provider.cartmodel?.data[index]['name']??""),
                    subtitle: Text(provider.cartmodel?.data[index]['description']??""),
                       trailing:  Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(provider.cartmodel!.data[index]['id'].toString()),
                          SizedBox(height: 10,),
                          Text(provider.cartmodel!.data[index]['price'].toString()),
                          
                          IconButton(onPressed: ()async{
                                await provider.deleteprovider(
                                  provider.cartmodel!.data[index]['id']
                                );
                          }, icon: Icon(Icons.delete,color: Colors.red,)),
                           
                          IconButton(onPressed: ()async{
                              await provider.updateprovider(
                                provider.cartmodel!.data[index]['id'],9
                              );
                          }, icon: Icon(Icons.edit,color: Colors.yellow,))
                      ],
                    
                       ),
                      
                    
                      
                   ),
            );
          },
        
        );
       }
      ),
   );
  }
}