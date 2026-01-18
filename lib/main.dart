import 'package:cash/login_view.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
    
  }
}
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
void initState(){
  super.initState();
  Future.delayed(Duration(seconds: 3),(){
    Navigator.push(
    context,
    MaterialPageRoute<void>(
      builder: (context) => loginScreen(),
    ),
  );


  });
}
@override

  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
         gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment(0.8, 1),
            colors: <Color>[
              Color.fromARGB(255, 197, 180, 231),
              Color.fromARGB(255, 223, 160, 226),
              Color.fromARGB(255, 228, 161, 209),
              Color.fromARGB(255, 221, 156, 183),
              Color(0xffca485c),
              Color.fromARGB(255, 212, 171, 165),
              Color.fromARGB(255, 211, 180, 234),
              Color.fromARGB(255, 196, 247, 194),
            ], // Gradient from 
        ),
      ),

child: Column(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    Image.asset("assets/images/splash.png",
    height: 120),
    SizedBox(height: 20),
    Text("Cash Payment",style: TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.bold,color: const Color.fromARGB(255, 247, 238, 156)
    ),)
    
  ],
),


      ));
  }
}

