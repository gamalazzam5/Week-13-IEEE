import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:register_screen/providers/counter_provider.dart';
import 'package:register_screen/providers/selected_terms.dart';
import 'package:register_screen/providers/user_info.dart';
import 'package:register_screen/screens/counter_page.dart';
import 'screens/home_page.dart';

void main (){
  runApp(RegisterTest());
}

class RegisterTest extends StatelessWidget {
  const RegisterTest({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<SelectedTerms>(create: (_)=> SelectedTerms()),
        ChangeNotifierProvider<UserInfo>(create: (_)=> UserInfo()),
        ChangeNotifierProvider<CounterProvider>(create: (_)=> CounterProvider()),

      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: HomePage(),
      ),
    );
  }
}
