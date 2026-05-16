import 'package:flutter/material.dart';
import 'package:spinecodes_store/screens/editorder.dart';
import 'package:spinecodes_store/screens/orders_screen.dart';

class Orderdetails extends StatelessWidget {
  const Orderdetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: AppBar(
        centerTitle: true,
        title: const Text("order Details", style: TextStyle(fontSize: 15)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },

          child: Icon(Icons.arrow_back_ios),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 206, 208, 223),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Column(
                children: const [
                  InfoRow(title: "Order ID", value: "ORD1763532470082"),

                  InfoRow(title: "Store", value: "Green Valley Wholesale"),

                  InfoRow(title: "Items", value: "5 Items"),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// ORDER ITEMS
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Ordered Items",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),

                    Column(
                      children: [
                        ItemRow(index: "1", name: "Ridge gourd", qty: "20 Kg"),
                        ItemRow(index: "2", name: "Carrot", qty: "15 Kg"),
                        ItemRow(index: "3", name: "Cauliflower", qty: "10 Kg"),
                        ItemRow(index: "4", name: "Tomato", qty: "20 Box"),
                        ItemRow(index: "5", name: "Green chili", qty: "15 Kg"),
                      ],
                    ),
                    SizedBox(height: 10),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text(
                            "Total Items",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,

                              fontSize: 13,
                              color: Colors.black87,
                            ),
                          ),
                          Text(
                            "05",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 200),

                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: () {
                                                  Navigator.push(context, MaterialPageRoute(builder: (context){return EditOrderScreen();}));

                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: Colors.black,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Text(
                                "Edit Order",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
SizedBox(width: 10,),
                        Expanded(
                          child: SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: () {
                                Future.delayed(const Duration(seconds: 2), () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) {
                                        return OrdersScreen();
                                      },
                                    ),
                                  );
                                });
                                showDialog(
                                  context: context,

                                  builder: (context) {
                                    return AlertDialog(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(18),
                                      ),

                                      contentPadding: const EdgeInsets.all(20),

                                      content: Column(
                                        mainAxisSize: MainAxisSize.min,

                                        children: [
                                          /// SUCCESS ICON
                                          Container(
                                            height: 70,
                                            width: 70,

                                            decoration: BoxDecoration(
                                              color: Colors.indigo.shade100,
                                              shape: BoxShape.circle,
                                            ),

                                            child: const Icon(
                                              Icons.check,
                                              color: Colors.indigo,
                                              size: 40,
                                            ),
                                          ),

                                          const SizedBox(height: 20),

                                          /// TITLE
                                          const Text(
                                            "Order Completed",
                                            style: TextStyle(
                                              fontSize: 17,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.indigo,
                                            ),
                                          ),

                                          const SizedBox(height: 10),

                                          /// SUBTITLE
                                          const Text(
                                            "Your Order has been Successfully completed.",
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.grey,
                                            ),
                                          ),

                                          const SizedBox(height: 25),
                                        ],
                                      ),
                                    );
                                  },
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.black,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Text(
                                "Confirm Order",
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class InfoRow extends StatelessWidget {
  final String title;
  final String value;

  const InfoRow({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 13)),
        Text(value, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

class ItemRow extends StatelessWidget {
  final String index;
  final String name;
  final String qty;

  const ItemRow({
    super.key,
    required this.index,
    required this.name,
    required this.qty,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        children: [
          Row(
            children: [
              Text(index),
              const SizedBox(width: 10),
              Expanded(child: Text(name, style: const TextStyle(fontSize: 12))),
              Text(qty, style: const TextStyle(fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}
