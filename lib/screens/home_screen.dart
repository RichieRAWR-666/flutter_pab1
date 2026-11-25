import 'package:flutter/material.dart';
import 'package:flutter_pab1/models/candi.dart';
import 'package:flutter_pab1/models/candi_data.dart';
import 'package:flutter_pab1/widgets/item_card.dart';

class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //TODO 1 Membuat appbar dengan judul wisata candi
      appBar: AppBar(title: Text('Wisata Candi'),),
      //TODO 2 Buat body dengan GridView.builder
      body: GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2), 
      padding: EdgeInsets.all(8),
      itemCount: candiList.length,
      itemBuilder: (context, index) {
        Candi candi = candiList[index];
        return ItemCard(candi: candi);
      },
      ),
      //TODO 3 Buat ItemCard sebagai return value dari gridview.builder
    );
  }
}