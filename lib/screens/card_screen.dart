import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:register_screen/providers/counter_provider.dart';
import 'package:register_screen/providers/user_info.dart';
import 'package:register_screen/screens/counter_page.dart';

class CardScreen extends StatelessWidget {
  const CardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    String name = context.read<UserInfo>().userName;
    return Scaffold(
      backgroundColor: Colors.orange[100],
      appBar: AppBar(
         title: Column(
           crossAxisAlignment: CrossAxisAlignment.start,
           children: [
             Text("Hi ${name.split(' ')[0]}",style: TextStyle(fontSize: 16,color: Colors.black),),
             Text("How are you today?",style: TextStyle(fontSize: 12,color: Colors.grey),)
           ],
         ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Classical Chair high Quality',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            Text("just try you won't regret", style: TextStyle(fontSize: 20)),
            SizedBox(
              height: 500,
              child: Consumer<CounterProvider>(
                builder:(_,counter,_){
                  return Stack(
                  children: [
                    Positioned(
                      top: 130,
                      left: 100,
                      child: Container(
                        height: 300,
                        width: 250,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    Positioned(
                        left: 100,
                        top: 70,
                        child: Image.asset("assets/images/chair.png",height: 250,),),
                    Positioned(
                        top: 340,
                        left: 180,
                        child: Row(
                          children: [
                            Text("Quantity: "),
                            Text(counter.counter.toString()),
                          ],
                        ),),
                    Positioned(
                      top: 250,
                      left: 10,
                      child: Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.white
                        ),
                        child: IconButton(onPressed: (){
                          counter.dec();
                        }, icon: Icon(Icons.remove)),
                      ),
                    ),
                    Positioned(
                      top: 250,
                      right: 10,
                      child: Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: Colors.white
                        ),
                        child: IconButton(onPressed: (){
                         counter.inc();
                        }, icon: Icon(Icons.add)),
                      ),
                    )
                  ],
                );},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
