import 'package:flutter/material.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true,leading: Icon(Icons.arrow_back_ios,color: Colors.white,),
        title: const Text("Orders")),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          _orderCard('1',"Green Valley Store", "24/11/2025, 04:30am"),
          _orderCard('2',"Fresh Harvest Market", "24/11/2025, 04:30am"),
          _orderCard('3',"The Veggie Patch", "24/11/2025, 04:30am"),
        ],
      ),
    );
  }

  Widget _orderCard(String index,String store, String date) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // STORE NAME
         Text(
  "$index. $store",
  style: const TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.bold,
  ),
),

          const SizedBox(height: 10),

          // ITEMS
          _item("Ridge gourd", "20"),
          _item("Carrot", "15"),
          _item("Cauliflower", "10"),
          _item("Tomato", "20 Box"),
          _item("Green chili", "15"),

          const SizedBox(height: 10),

          // RIGHT ALIGNED DATE
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                date,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _item(String name, String qty) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name,style: const TextStyle(fontSize: 12),),
          Text(
            qty.contains("Box") ? qty : "$qty Kg",
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}
