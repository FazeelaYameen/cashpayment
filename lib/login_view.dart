import 'package:cash/signup_view.dart';
import 'package:flutter/material.dart';

class loginScreen extends StatelessWidget {
  const loginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body:SafeArea(
        child:  SingleChildScrollView(
        child: Column(
          children: [Container(
            height: 220,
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
        ),),
           ),
           Transform.translate(offset:Offset(0,-60),
          child:Container(
            padding:EdgeInsets.all(20),
            margin: EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
           
           children: [
            Text("Cash Payment",style: TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.bold,color: const Color.fromARGB(255, 247, 238, 156)
    ),),SizedBox(height: 20),
    TextField(
      decoration: InputDecoration(
        labelText: "Email",
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    ),
    SizedBox(
      height: 15,
    ),
    TextField(
      obscureText: true,decoration: InputDecoration(
        labelText: "passsword"
,border :OutlineInputBorder(
  borderRadius: BorderRadius.circular(10)
)  ,   ),
    ),SizedBox(height: 30),
    SizedBox(
      width: double.infinity,height: 50,
      child: ElevatedButton(style:ElevatedButton.styleFrom (
        backgroundColor: Colors.yellow,shape: StadiumBorder()
      ),onPressed: (){

Navigator.push(
    context,
    MaterialPageRoute<void>(
      builder: (context) => SignupScreen(),
    ),
  );






      }, child: Text("Login")),
    )
  
           ], ),
          
          
          
          ),
          
        

          ),],
          
        ),
      ),
    ));
  }}