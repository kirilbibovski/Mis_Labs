import 'package:flutter/material.dart';
import 'screens/lista_na_ispiti.dart';


void main(){
  runApp(const IspitiApp());
}


class IspitiApp extends StatelessWidget{
  const IspitiApp({super.key});



  @override
  Widget build(BuildContext context){
    return MaterialApp(
      title:'Распоред за испити - 222020',
      theme:ThemeData(
        primarySwatch:Colors.blue,
      ),
      home: const ListaNaIspiti(),
      debugShowCheckedModeBanner:false,
    );
  }
}