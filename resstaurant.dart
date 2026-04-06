import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MenuApp(),
    );
  }
}

class MenuApp extends StatefulWidget {
  @override
  _MenuAppState createState() => _MenuAppState();
}

class _MenuAppState extends State<MenuApp> {
  String screen = "home";
  String selectedItem = "";
  int selectedPrice = 0;
  String selectedImage = "";

  @override
  Widget build(BuildContext context) {
    if (screen == "home") return homeScreen();
    if (screen == "menu") return menuScreen();
    return detailsScreen();
  }

  Widget homeScreen() {
    return Scaffold(
      backgroundColor: Colors.orange[50],
      appBar: AppBar(
        title: Text("Restaurant"),
        backgroundColor: Colors.orange,
      ),
      body: Center(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
          child: Text("View Menu"),
          onPressed: () {
            setState(() {
              screen = "menu";
            });
          },
        ),
      ),
    );
  }

  Widget menuScreen() {
    return Scaffold(
      backgroundColor: Colors.orange[50],
      appBar: AppBar(
        title: Text("Menu"),
        backgroundColor: Colors.orange,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            setState(() {
              screen = "home";
            });
          },
        ),
      ),
      body: ListView(
        children: [
          menuItem("Pizza", 250,
              "https://images.unsplash.com/photo-1601924582975-7e6b5b43e0b2"),
          menuItem("Burger", 150,
              "https://images.unsplash.com/photo-1550547660-d9450f859349"),
          menuItem("Pasta", 200,
              "https://images.unsplash.com/photo-1521389508051-d7ffb5dc8c1b"),
        ],
      ),
    );
  }

  Widget menuItem(String name, int price, String image) {
    return Card(
      margin: EdgeInsets.all(10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 5,
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(image, width: 50, height: 50, fit: BoxFit.cover),
        ),
        title: Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("₹$price"),
        trailing: Icon(Icons.arrow_forward, color: Colors.orange),
        onTap: () {
          setState(() {
            selectedItem = name;
            selectedPrice = price;
            selectedImage = image;
            screen = "details";
          });
        },
      ),
    );
  }

  Widget detailsScreen() {
    return Scaffold(
      backgroundColor: Colors.orange[50],
      appBar: AppBar(
        title: Text("Details"),
        backgroundColor: Colors.orange,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            setState(() {
              screen = "menu";
            });
          },
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(selectedImage, height: 150),
            SizedBox(height: 20),
            Text(selectedItem,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text("Price: ₹$selectedPrice",
                style: TextStyle(fontSize: 18, color: Colors.grey[700])),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              child: Text("Back to Menu"),
              onPressed: () {
                setState(() {
                  screen = "menu";
                });
              },
            )
          ],
        ),
      ),
    );
  }
}
