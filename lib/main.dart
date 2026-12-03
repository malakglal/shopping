import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping/Provider/Providerr.dart';
import 'package:shopping/Screens/SignUp.dart';
import 'package:shopping/Services/CartService.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
         await Cartservice.init();
  runApp(
 
    ChangeNotifierProvider(create: 
    (context)=>Providerr(),
    child:MyApp() ,
    )
    
    );
 
}

 class MyApp extends StatelessWidget {
    MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
                home: SignupScreen(),
    );
  }
}