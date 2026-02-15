import 'package:flutter/material.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  final List<Map<String, String>> orders = const [
    {
      "item": "Hyderabadi Biryani",
      "date": "12 Feb 2026",
      "price": "₹249",
      "status": "Delivered",
      "image": "assets/images/img_5.png"
    },
    {
      "item": "Cheese Pizza",
      "date": "10 Feb 2026",
      "price": "₹199",
      "status": "On the way",
      "image": "assets/images/img_2.png"
    },
    {
      "item": "Chicken Burger",
      "date": "09 Feb 2026",
      "price": "₹149",
      "status": "Cancelled",
      "image": "assets/images/img_3.png"
    },
    {
      "item": "Paneer Roll",
      "date": "08 Feb 2026",
      "price": "₹129",
      "status": "Delivered",
      "image": "assets/images/img_7.png"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("My Orders"),
        centerTitle: true,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFFF7A18), Color(0xFFFF3B30)],
            ),
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          Color statusColor;
          switch (order["status"]) {
            case "Delivered":
              statusColor = Colors.green;
              break;
            case "On the way":
              statusColor = Colors.orange;
              break;
            case "Cancelled":
              statusColor = Colors.red;
              break;
            default:
              statusColor = Colors.grey;
          }

          return Card(
            margin: const EdgeInsets.only(bottom: 20),
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  // Item Image
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      order["image"]!,
                      height: 80,
                      width: 80,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 15),
                  // Item Details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          order["item"]!,
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          order["date"]!,
                          style: const TextStyle(color: Colors.grey),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          order["price"]!,
                          style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.red),
                        ),
                      ],
                    ),
                  ),
                  // Status
                  Container(
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(
                        vertical: 6, horizontal: 12),
                    child: Text(
                      order["status"]!,
                      style: TextStyle(
                          color: statusColor, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
