import 'package:flutter/material.dart';
import 'package:spinecodes_store/screens/orderdetails.dart';

class Vegetable {
  String img;
  String name;
  bool isAvailable;
  List<String> units;
   int qty;

  Vegetable({
    required this.img,
    required this.name,
    required this.units,
    this.isAvailable = true,
    this.qty=0
  });
}

class EditOrderScreen extends StatefulWidget {
  const EditOrderScreen({super.key});

  @override
  State<EditOrderScreen> createState() => _EditOrderScreenState();
}

class _EditOrderScreenState extends State<EditOrderScreen> {
  List<Vegetable> vegs = [
    Vegetable(img: "assets/carrot.png", name: "Carrot", units: ["Kg", "Bag"]),
    Vegetable(img: "assets/tomato.png", name: "Tomato", units: ["Kg", "Box", "Bag"]),
    Vegetable(img: "assets/greenchilli.png", name: "Green chili", units: ["Kg", "Bag"]),
    Vegetable(img: "assets/onion.png", name: "Onion", units: ["Kg", "Bag"], ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),

      /// APPBAR
      appBar: AppBar(
        leading: InkWell
        (onTap: () {
          Navigator.pop(context);
        },
          child: Icon(Icons.arrow_back_ios)),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        title: Text('Edit Order')
        
      ),

      /// BODY
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
           

            const SizedBox(height: 12),

            /// LIST
            Expanded(
              child: ListView.builder(
                itemCount: vegs.length,
                itemBuilder: (context, index) {
                  final veg = vegs[index];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),

                    child: Row(
                      children: [
                        /// IMAGE
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            veg.img,
                            height: 50,
                            width: 50,
                            fit: BoxFit.cover,
                          ),
                        ),

                        const SizedBox(width: 12),

                        /// DETAILS
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /// NAME
                              Text(
                                veg.name,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 6),

                              Row(
                                      children: [
                                        Expanded(
                                          child: Wrap(
                                            spacing: 6,
                                            runSpacing: 6,
                                            children: veg.units.map((u) {
                                              return Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 8,
                                                        vertical: 4),
                                                decoration: BoxDecoration(
                                                  color: Colors.grey.shade200,
                                                  borderRadius:
                                                      BorderRadius.circular(6),
                                                ),
                                                child: Text(u,
                                                    style: const TextStyle(
                                                        fontSize: 11)),
                                              );
                                            }).toList(),
                                          ),
                                        ),

                                        const SizedBox(width: 10),

                                       Container(
  height: 32,
  decoration: BoxDecoration(
    color: Colors.indigo,
    borderRadius: BorderRadius.circular(8),
  ),
  child: Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      /// MINUS BUTTON
      InkWell(
        onTap: () {
          setState(() {
            if (veg.qty > 0) veg.qty--;
          });
        },
        child: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: Icon(Icons.remove, color: Colors.white, size: 16),
        ),
      ),

      /// QUANTITY TEXT
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Text(
          veg.qty.toString(),
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      /// PLUS BUTTON
      InkWell(
        onTap: () {
          setState(() {
            veg.qty++;
          });
        },
        child: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: Icon(Icons.add, color: Colors.white, size: 16),
        ),
      ),
    ],
  ),
)
                                      ],
                                    )
                                  
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            /// ORDER BUTTON
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  // Navigator.push(context, MaterialPageRoute(builder: (context){return Orderdetails();}));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  "Save",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),SizedBox(height: 60,)
          ],
        ),
      ),
    );
  }

  /// STORE CARD
}