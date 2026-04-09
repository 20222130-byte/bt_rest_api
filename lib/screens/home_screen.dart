import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/api_service.dart';
import '../widgets/product_item.dart';
import 'about_screen.dart';
import 'contact_screen.dart';
import 'stats_screen.dart';
import '../main.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Product> products = [];
  List<Product> filtered = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    products = await ApiService.fetchProducts();
    filtered = products;
    setState(() {});
  }

  void search(String value) {
    filtered = products
        .where((p) =>
        p.title.toLowerCase().contains(value.toLowerCase()))
        .toList();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: Text("Shop App")),

      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              child: Text("Menu", style: TextStyle(fontSize: 24)),
            ),

            ListTile(
              leading: Icon(Icons.home),
              title: Text("Home"),
              onTap: () {
                Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => HomeScreen()));
              },
            ),

            ListTile(
              leading: Icon(Icons.bar_chart),
              title: Text("Statistics"),
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) =>
                            StatsScreen(products: products)));
              },
            ),

            ListTile(
              leading: Icon(Icons.info),
              title: Text("About"),
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => AboutScreen()));
              },
            ),

            ListTile(
              leading: Icon(Icons.contact_mail),
              title: Text("Contact"),
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => ContactScreen()));
              },
            ),

            Divider(),

            // 🌙 DARK MODE SWITCH
            SwitchListTile(
              title: Text("Dark Mode"),
              secondary: Icon(Icons.dark_mode),
              value: isDark,
              onChanged: (value) {
                themeNotifier.value =
                value ? ThemeMode.dark : ThemeMode.light;
              },
            ),
          ],
        ),
      ),

      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(10),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search...",
                border: OutlineInputBorder(),
              ),
              onChanged: search,
            ),
          ),

          Expanded(
            child: filtered.isEmpty
                ? Center(child: CircularProgressIndicator())
                : GridView.builder(
              itemCount: filtered.length,
              gridDelegate:
              SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.75),
              itemBuilder: (c, i) =>
                  ProductItem(product: filtered[i]),
            ),
          )
        ],
      ),
    );
  }
}