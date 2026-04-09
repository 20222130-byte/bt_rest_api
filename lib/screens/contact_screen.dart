import 'package:flutter/material.dart';

class ContactScreen extends StatelessWidget {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController messageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Contact"),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // HEADER
            Icon(Icons.support_agent, size: 80, color: Colors.indigo),
            SizedBox(height: 10),

            Text(
              "Liên hệ với chúng tôi",
              style: TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 20),

            // THÔNG TIN
            Card(
              child: ListTile(
                leading: Icon(Icons.email),
                title: Text("Email"),
                subtitle: Text("support@gmail.com"),
              ),
            ),

            Card(
              child: ListTile(
                leading: Icon(Icons.phone),
                title: Text("Hotline"),
                subtitle: Text("0123 456 789"),
              ),
            ),

            Card(
              child: ListTile(
                leading: Icon(Icons.location_on),
                title: Text("Địa chỉ"),
                subtitle: Text("Hà Nội, Việt Nam"),
              ),
            ),

            SizedBox(height: 20),

            // FORM LIÊN HỆ
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: "Tên của bạn",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 10),

            TextField(
              controller: messageController,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: "Nội dung",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Đã gửi liên hệ!")),
                );
              },
              child: Text("Gửi"),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
              ),
            )
          ],
        ),
      ),
    );
  }
}