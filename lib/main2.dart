import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: MyApp(name: "Teknik Informatika")
    )
  );
}

class MyApp extends StatelessWidget{
  @override
  //inisialisasi variabel untuk menyimpan data yang akan ditampilkan
  NumberScreenState createState() => NumberScreenState();
}

//class state (logic dan data)
class NumberScreenState extends State<NumberScreen>
  String name = "Produk Pertama";
  String photo = "https://picsum.photos/id/0/367/267"
  int qty = 0;

