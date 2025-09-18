import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:register_screen/providers/counter_provider.dart';
import 'package:register_screen/providers/user_info.dart';
import 'package:register_screen/screens/card_screen.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    String name = Provider.of<UserInfo>(context).userName;
    String phone = Provider.of<UserInfo>(context).phone;
    String email = Provider.of<UserInfo>(context).email;
    return Scaffold(
      backgroundColor: Colors.orange[100],
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Center(
          child: Column(
            children: [
              Image.asset('assets/images/chair.png', height: 350, width: 350),
              Container(
                height: 150,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text('Welcome to our Store'),
                    ),
                    SizedBox(height: 12),
                    Align(
                      alignment: Alignment.topLeft,
                      child: Text('''
                  Welcome ${name.split(' ')[0]} 🙌
                  your email is $email and 
                  your phone number is $phone'''),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12),
              Align(
                alignment: Alignment.centerRight,
                child: Container(
                  height: 25,
                  width: 70,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white,
                  ),
                  child: Consumer<CounterProvider>(
                    builder: (_,counter,_) {
                      return  Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [GestureDetector(
                            onTap: ()=>counter.dec(),
                            child: Icon(Icons.remove,size: 16,)), Text(counter.counter.toString()),
                          GestureDetector(
                              onTap: ()=>counter.inc(),child: Icon(Icons.add,size: 16,))],
                      );
                    },
                  ),
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (_)=>CardScreen()));
                  },
                  child: Container(height: 50,width: 150,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.orange
                  ),
                  margin: EdgeInsets.only(top: 30),
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(Icons.shopping_cart,color: Colors.white,),
                        Text('Add to cart',style: TextStyle(color: Colors.white),)
                      ],
                    ),),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
