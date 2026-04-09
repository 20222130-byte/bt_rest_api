import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("About Us"),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // LOGO
            Center(
              child: CircleAvatar(
                radius: 50,
                backgroundImage: NetworkImage(
                  "https://cdn-icons-png.flaticon.com/512/3081/3081559.png",
                ),
              ),
            ),
            SizedBox(height: 20),

            Center(
              child: Text(
                "Shop App Flutter",
                style: TextStyle(
                    fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),

            SizedBox(height: 10),

            Center(
              child: Text(
                "Version 1.0.0",
                style: TextStyle(color: Colors.grey),
              ),
            ),

            Divider(height: 30),

            // GIỚI THIỆU
            Text(
              "Giới thiệu",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              "Đây là ứng dụng bán hàng được xây dựng bằng Flutter. "
                  "Ứng dụng giúp người dùng xem danh sách sản phẩm, tìm kiếm và thống kê dữ liệu một cách dễ dàng.",
              style: TextStyle(fontSize: 16),
            ),

            Divider(height: 30),

            // TÍNH NĂNG
            Text(
              "Tính năng chính",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),

            ListTile(
              leading: Icon(Icons.check_circle, color: Colors.green),
              title: Text("Hiển thị danh sách sản phẩm từ API"),
            ),
            ListTile(
              leading: Icon(Icons.search, color: Colors.blue),
              title: Text("Tìm kiếm sản phẩm"),
            ),
            ListTile(
              leading: Icon(Icons.bar_chart, color: Colors.orange),
              title: Text("Thống kê giá sản phẩm"),
            ),
            ListTile(
              leading: Icon(Icons.menu, color: Colors.purple),
              title: Text("Menu điều hướng"),
            ),

            Divider(height: 30),

            // NHÓM
            Text(
              "Nhóm phát triển",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),

            Text("• Nguyễn Thiện Nam"),
            Text("• Nguyễn Văn Hùng"),


            SizedBox(height: 20),

            Center(
              child: Text(
                "© 2026 Shop App",
                style: TextStyle(color: Colors.grey),
              ),
            )
          ],
        ),
      ),
    );
  }
}