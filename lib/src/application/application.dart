import 'package:flutter/material.dart';

import '../features/auth/auth.dart';
import '../features/users/users.dart';


class FormApp extends StatelessWidget {
  const FormApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp( 
      title: "Registration App",
      debugShowCheckedModeBanner: false,
      theme: ThemeData( 
        textTheme: TextTheme(
          
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: false, 
      ),
      home: UsersList(),
      // home: Auth(), // Auth Section
    );
  }
}