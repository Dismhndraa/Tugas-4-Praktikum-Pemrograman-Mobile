import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: MyApp(name: "Teknik Informatika", year: 2026)));
}

class MyApp extends StatelessWidget {
  //nisialisasi Variable
  final String name;
  final int year;

  //constructor/tempat untuk menerima data dari variable
  MyApp({required this.name, required this.year});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Pertemuan 4"),
        backgroundColor: Colors.blueAccent,
      ),
      body: NumberScreen(),
    );
  }
}

class NumberScreen extends StatefulWidget {
  @override
  //inisialisasi state
  _NumberScreenState createState() => _NumberScreenState();
}

//class satete
class _NumberScreenState extends State<NumberScreen> {
  String name = 'Laptop GAMING (GApai MImpimu kING)';
  String image = 'https://picsum.photos/id/8/367/267';
  int qty = 0;
  int price = 5000000;

  @override
  Widget build(BuildContext) {
    int totalPrice = qty * price;
    return Scaffold(
      body: Column(
        children: [
          Card(
            child: Padding(
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                    flex: 20,
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          name,
                          style: TextStyle(fontWeight: .bold, fontSize: 16),
                        ),
                        Image.network(
                          image,
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                        ),
                        Text(
                          'Harga: Rp. 5.000.000',
                          style: TextStyle(fontSize: 16),
                        ),
                        Text(
                          'Total: Rp $totalPrice',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 6,
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove),
                          onPressed: () {
                            setState(() {
                              if (qty > 0) qty--;
                            });
                          },
                        ),
                        Text(qty.toString()),
                        IconButton(
                          icon: Icon(Icons.add),
                          onPressed: () {
                            setState(() {
                              qty++;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
