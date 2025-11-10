import 'package:flutter/material.dart';
import "friends.dart";

void main(){
   runApp(const MyApp());
}

class MyApp extends StatelessWidget{
        const MyApp({super.key()});
        @override
        Widget  build(){
          return MaterialApp(
            home : Scaffold(
                appBar : AppBar(
                  title: Text("Quiz Structure"),
                  body : ListView.builder(itemBuilder: (BuildContext context, int index){
                    title : Text(friends[index])
                  })
                )
          )
        }
}