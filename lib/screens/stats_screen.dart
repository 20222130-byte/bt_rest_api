import 'package:flutter/material.dart';
import '../models/product.dart';

class StatsScreen extends StatelessWidget {
  final List<Product> products;

  StatsScreen({required this.products});

  double totalPrice() =>
      products.fold(0, (sum, p) => sum + p.price);

  double maxPrice() =>
      products.isEmpty
          ? 0
          : products.map((e) => e.price).reduce((a, b) => a > b ? a : b);

  double minPrice() =>
      products.isEmpty
          ? 0
          : products.map((e) => e.price).reduce((a, b) => a < b ? a : b);

  Widget buildCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color, color.withOpacity(0.7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.4),
            blurRadius: 10,
            offset: Offset(0, 5),
          )
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.white.withOpacity(0.2),
            child: Icon(icon, color: Colors.white, size: 28),
          ),
          SizedBox(width: 20),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                        color: Colors.white70, fontSize: 14)),
                SizedBox(height: 5),
                Text(value,
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold)),
              ],
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Statistics Dashboard"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: products.isEmpty
            ? Center(child: CircularProgressIndicator())
            : Column(
          children: [
            buildCard(
              title: "Total Products",
              value: "${products.length}",
              icon: Icons.inventory,
              color: Colors.indigo,
            ),

            buildCard(
              title: "Total Price",
              value: "${totalPrice().toStringAsFixed(2)} \$",
              icon: Icons.attach_money,
              color: Colors.green,
            ),

            buildCard(
              title: "Highest Price",
              value: "${maxPrice()} \$",
              icon: Icons.trending_up,
              color: Colors.orange,
            ),

            buildCard(
              title: "Lowest Price",
              value: "${minPrice()} \$",
              icon: Icons.trending_down,
              color: Colors.red,
            ),
          ],
        ),
      ),
    );
  }
}