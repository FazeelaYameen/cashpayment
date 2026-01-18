
import 'package:cash/wallet_view.dart';

import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
backgroundColor: Colors.white,
body: SingleChildScrollView(
  child: Column(
    children: [
      header(),
      const SizedBox(height: 70),
       sendAgain(),
       const SizedBox(height: 30),
      transactions(),
      const SizedBox(height:90),



ElevatedButton(
  onPressed:(){
 Navigator.push(
    context,
    MaterialPageRoute<void>(
      builder: (context) => const WalletPage(),
    ),
  );
},
child:const Text("open wallet"),
),

    ],
  ),
),
 );
}
}
Widget header(){
  return Stack(
    clipBehavior: Clip.none,
    children: [
      Container(
        height:280,
        width: double.infinity,
        decoration:  BoxDecoration(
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
            ], // Gradien
        ),
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30),bottomRight: Radius.circular(30),
        ),
      ),
      ),
      SafeArea(child:Padding(padding:const EdgeInsets.all(20),
     child: Column(
       children:[
         Row( 
         children: [
         
            Icon(Icons.account_balance_wallet,color: Colors.white),
            SizedBox(width: 8),
               
          Text("Cash Payment",
        style: TextStyle(
          color: Colors.yellow,fontSize: 22,fontWeight: FontWeight.bold),
          )
          ,],
          ),
        const SizedBox(
          height: 30,
        ),
       
        Text("YOUR Amount",
        style: TextStyle
        (color: Colors.lightBlue,fontSize:15,fontWeight: FontWeight.bold),),
        SizedBox(height: 15),
        const Text("Rs.5000",style:TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.lightBlue),),
         ], ),),),
        

Positioned(
        bottom: -40,
        left: 20,
        right: 20,
        child: Container(
         padding: const EdgeInsets.symmetric(vertical: 20),
         decoration: BoxDecoration(
          color: Colors.grey[200],borderRadius: BorderRadius.circular(25),),
          child:Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              actionButton(Icons.swap_horizontal_circle_sharp,"Transfer"),
                actionButton(Icons.account_balance_wallet,"Top Up"),
                  actionButton(Icons.download,"WithDraw"),
                    actionButton(Icons.more,"more"),
            
            ],
          ),),
),],);}
   Widget actionButton(IconData icon,String text){
  return Column (
    children:[
    CircleAvatar(
      radius: 22,
      backgroundColor: Colors.lightGreen,
      child: Icon(icon,color: Colors.lightBlue),
    ),
  
  const SizedBox(height: 6),
  Text(text,style: TextStyle(fontSize: 12)),
  ],
      
  );
  
}





Widget sendAgain(){
  return Padding(padding: 
  const EdgeInsets.symmetric(horizontal: 20),
  child: Column(children: [
    const Text("SendAgain",
    style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
    const SizedBox(
      height: 15
    ),
    Row(
      children: [
        CircleAvatar(
          radius:25,child: Icon(Icons.add),
        ),SizedBox(width:15),
         CircleAvatar(
          radius:25),
          SizedBox(width: 15),
           CircleAvatar(
          radius:25),
          SizedBox(width: 15),
          CircleAvatar(radius:25),


      ],
    )

  ],),);
}
Widget transactions() {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text("Transactions",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        SizedBox(height: 15),
        ListTile(
          leading: Icon(Icons.arrow_upward, color: Colors.red),
          title: Text("Transfer"),
          trailing: Text("- Rs 600"),
        ),
        ListTile(
          leading: Icon(Icons.arrow_downward, color: Colors.green),
          title: Text("Top Up"),
          trailing: Text("+ Rs 1200"),
        ),
      ],
    ),
  );








}






   
 
    
  



    
  
