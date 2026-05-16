import 'package:flutter/material.dart';
import 'package:spinecodess_shop/screens/ordersummeryscreen.dart';
import 'package:spinecodess_shop/screens/profile.dart';

class Vegetable {
  String img;
  String name;
  bool isAvailable;
  List<String> units;

  Vegetable({
    required this.img,
    required this.name,
    required this.units,
    this.isAvailable = true,
  });
}

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  List<Vegetable> vegs = [
    Vegetable(img: "assets/carrot.png", name: "Carrot", units: ["Kg", "Bag"]),

    Vegetable(
      img: "assets/tomato.png",
      name: "Tomato",
      units: ["Kg", "Box", "Bag"],
    ),

    Vegetable(
      img: "assets/greenchilli.png",
      name: "Green chili",
      units: ["Kg", "Bag"],
    ),

    Vegetable(
      img: "assets/onion.png",
      name: "Onion",
      units: [],
      isAvailable: false,
    ),

    Vegetable(img: "assets/okra.png", name: "Okra", units: ["Kg", "Bag"]),

    Vegetable(img: "assets/beans.png", name: "Beans", units: ["Kg", "Bag"]),

    Vegetable(
      img: "assets/ginger.jpg",
      name: "Ginger",
      units: [],
      isAvailable: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: Icon(Icons.arrow_back_ios,color: Colors.indigo,),
        automaticallyImplyActions: false,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        title: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(''),
                      const Text(
                        "Green Valley Grocery",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        "Fresh Vegetables Store",
                        style: TextStyle(color: Colors.white, fontSize: 14),
                      ),
                      Text(''),
                    ],
                  ),
                ),
                Row(
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Icon(Icons.card_travel_outlined, size: 24),

                        Positioned(
                          right: -6,
                          top: -6,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child: const Text(
                              "3",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 20),
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ProfilePage(),
                          ),
                        );
                      },

                      child: Icon(Icons.person_2_outlined),
                    ),
                    SizedBox(width: 10),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
      backgroundColor: const Color(0xffF5F5F5),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            children: [
              /// TOP STORE CARD
              Container(
                padding: const EdgeInsets.all(15),

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                ),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          "Veg Graam",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 3),

                        Text(
                          "12, Vegetable Market...",
                          style: TextStyle(color: Colors.black, fontSize: 11),
                        ),
                      ],
                    ),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),

                      decoration: BoxDecoration(
                        color: Colors.indigo.shade50,
                        borderRadius: BorderRadius.circular(10),
                      ),

                      child: const Text(
                        "Change store",
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: Colors.indigo,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              /// CHANGE STORE
              const SizedBox(height: 15),

              /// ORDER BOX
              Container(
                padding: const EdgeInsets.all(10),

                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(15),
                ),

                child: Row(
                  children: [
                    Icon(Icons.access_time, color: Colors.orange),

                    const SizedBox(width: 10),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Order in advance.",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.orange,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(10),

                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(15),
                ),

                child: Row(
                  children: [
                    Icon(Icons.replay_rounded, color: Colors.green),

                    const SizedBox(width: 10),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Repeat the last order.",
                          style: TextStyle(fontSize: 12, color: Colors.green),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              /// SEARCH
              TextField(
                decoration: InputDecoration(
                  hintText: "Search...",

                  prefixIcon: const Icon(Icons.search),

                  filled: true,
                  fillColor: Colors.white,

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              /// LIST
              Expanded(
                child: ListView.builder(
                  controller: ScrollController(),
                  itemCount: vegs.length,

                  itemBuilder: (context, index) {
                    final veg = vegs[index];

                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(12),

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                      ),

                      child: Row(
                        children: [
                          /// IMAGE
                          Container(
                            height: 45,
                            width: 45,

                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                            ),

                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),

                              child: Image.asset(veg.img, fit: BoxFit.cover),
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
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(height: 8),

                                /// AVAILABLE
                                veg.isAvailable
                                    ? Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,

                                        children: [
                                          /// UNITS
                                          Expanded(
                                            child: Wrap(
                                              spacing: 8,
                                              runSpacing: 8,

                                              children: veg.units.map((unit) {
                                                return Container(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 10,
                                                        vertical: 5,
                                                      ),

                                                  decoration: BoxDecoration(
                                                    color: Colors.grey.shade200,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          8,
                                                        ),
                                                  ),

                                                  child: Text(
                                                    unit,
                                                    style: const TextStyle(
                                                      fontSize: 11,
                                                    ),
                                                  ),
                                                );
                                              }).toList(),
                                            ),
                                          ),

                                          const SizedBox(width: 10),

                                          /// ADD BUTTON
                                          ElevatedButton(
                                            onPressed: () {},

                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.white,
                                              foregroundColor: Colors.indigo,

                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                            ),

                                            child: const Text("Add"),
                                          ),
                                        ],
                                      )
                                    : Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          ElevatedButton(
                                            onPressed: () {},

                                            style: ElevatedButton.styleFrom(
                                              backgroundColor:
                                                  const Color.fromARGB(
                                                    255,
                                                    136,
                                                    130,
                                                    130,
                                                  ),
                                              foregroundColor: Colors.white,

                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                            ),

                                            child: const Text("Out of Stock"),
                                          ),
                                        ],
                                      ),
                              ],
                            ),
                          ),

                          /// ADD BUTTON
                        ],
                      ),
                    );
                  },
                ),
              ),

              /// ORDER BUTTON
              SizedBox(
                width: double.infinity,
                height: 52,

                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => const OrderSummaryPage(),
  ),
);
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.shopping_cart_outlined),
                      const Text(
                        "    ഓർഡർ ചെയ്യുക",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
