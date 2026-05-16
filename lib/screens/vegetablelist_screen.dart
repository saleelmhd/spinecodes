import 'package:flutter/material.dart';
import 'package:spinecodes_store/screens/addnewvegetables.dart';

class Vegetable {
  String img;
  final String name;

  bool isAvailable;

  Vegetable({required this.img, required this.name, this.isAvailable = true});
}

class VegetablesScreen extends StatefulWidget {
  VegetablesScreen({super.key});

  @override
  State<VegetablesScreen> createState() => _VegetablesScreenState();
}

class _VegetablesScreenState extends State<VegetablesScreen> {
  final TextEditingController controller = TextEditingController();
  List<Vegetable> vegs = [
    Vegetable(img: 'assets/tomato.png', name: "Tomato", isAvailable: true),
    Vegetable(img: 'assets/carrot.png', name: "Carrot", isAvailable: true),
    Vegetable(
      img: 'assets/greenchilli.png',
      name: "Green chilli",
      isAvailable: false,
    ),
    Vegetable(img: 'assets/ginger.jpg', name: "Ginger", isAvailable: false),
  ];
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: SafeArea(
        child: Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // ---------------- TAB BAR ----------------
                Container(
                  height: 45, // 👈 reduces tab height
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: TabBar(
                    dividerColor: Colors.transparent,
                    indicatorSize: TabBarIndicatorSize.tab,
                    indicator: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(
                        8,
                      ), // smaller curve = thinner feel
                    ),
                    labelColor: Colors.black,
                    unselectedLabelColor: Colors.white,
                    tabs: const [
                      Tab(text: "Available"),
                      Tab(text: "Unavailable"),
                    ],
                  ),
                ),

                const SizedBox(height: 15),

                // ---------------- TAB VIEW ----------------
                Expanded(
                  child: TabBarView(
                    children: [
                      // ---------------- AVAILABLE ----------------
                      ListView.builder(
                        itemCount: vegs.where((e) => e.isAvailable).length,
                        itemBuilder: (context, index) {
                          final veg = vegs
                              .where((e) => e.isAvailable)
                              .toList()[index];
                          return Padding(
                            padding: const EdgeInsets.fromLTRB(5, 3, 5, 0),
                            child: Card(
                              elevation: 2,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(10),
                              ),
                              child: Container(
                                padding: EdgeInsets.all(20),

                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: Colors.white,
                                ),
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          height: 50,
                                          width: 50,

                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),

                                            child: Image.asset(
                                              veg.img,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Text(
                                          veg.name,
                                          style: const TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        SizedBox(height: 50),
                                      ],
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 10,
                                          ),
                                          decoration: BoxDecoration(
                                            color: const Color.fromARGB(
                                              255,
                                              225,
                                              232,
                                              236,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                            border: Border.all(
                                              color: Colors.blueGrey.shade100,
                                            ),
                                          ),
                                          child: InkWell(
                                            onTap: () {},
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: const [
                                                Icon(
                                                  Icons.edit_square,
                                                  size: 16,
                                                  color: Color.fromARGB(
                                                    167,
                                                    12,
                                                    0,
                                                    0,
                                                  ),
                                                ),
                                                SizedBox(width: 5),
                                                Text(
                                                  "Edit",
                                                  style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w300,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Container(
                                          padding: const EdgeInsets.fromLTRB(
                                            10,
                                            0,
                                            0,
                                            0,
                                          ), // 🔥 reduce height
                                          decoration: BoxDecoration(
                                            color: veg.isAvailable
                                                ? const Color.fromARGB(
                                                    255,
                                                    203,
                                                    233,
                                                    204,
                                                  )
                                                : const Color.fromARGB(
                                                    255,
                                                    248,
                                                    223,
                                                    221,
                                                  ),
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Text(
                                                veg.isAvailable
                                                    ? "Active"
                                                    : "Inactive",
                                                style: TextStyle(
                                                  color: veg.isAvailable
                                                      ? Colors.green
                                                      : Colors.red,
                                                  fontSize: 10,
                                                ),
                                              ),

                                              Transform.scale(
                                                scale: 0.6,
                                                child: Switch(
                                                  materialTapTargetSize:
                                                      MaterialTapTargetSize
                                                          .shrinkWrap,

                                                  value: veg.isAvailable,

                                                  onChanged: (value) {
                                                    showDialog(
                                                      context: context,

                                                      builder: (context) {
                                                        return AlertDialog(
                                                          shape: RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  15,
                                                                ),
                                                          ),

                                                          title: Text(
                                                            value
                                                                ? "Available"
                                                                : "Unavailable",
                                                            style: TextStyle(
                                                              fontSize: 16,
                                                              color: Colors.red,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                          ),

                                                          content: Text(
                                                            value
                                                                ? "Are you sure the vegetable is available?"
                                                                : "Are you sure the vegetable is unavailable?",
                                                            style: TextStyle(
                                                              fontSize: 11,
                                                            ),
                                                          ),

                                                          actions: [
                                                            Row(
                                                              children: [
                                                                Expanded(
                                                                  child: ElevatedButton(
                                                                    style: ElevatedButton.styleFrom(
                                                                      shape: RoundedRectangleBorder(
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                              10,
                                                                            ),
                                                                      ),
                                                                      foregroundColor:
                                                                          Colors
                                                                              .black,
                                                                      backgroundColor:
                                                                          Colors
                                                                              .white,
                                                                    ),
                                                                    onPressed: () {
                                                                      Navigator.pop(
                                                                        context,
                                                                      );
                                                                    },

                                                                    child: const Text(
                                                                      "Cancel",
                                                                    ),
                                                                  ),
                                                                ),
                                                                SizedBox(
                                                                  width: 10,
                                                                ),
                                                                Expanded(
                                                                  child: ElevatedButton(
                                                                    style: ElevatedButton.styleFrom(
                                                                      shape: RoundedRectangleBorder(
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                              10,
                                                                            ),
                                                                      ),
                                                                      backgroundColor:
                                                                          Colors
                                                                              .red,
                                                                      foregroundColor:
                                                                          Colors
                                                                              .white,
                                                                    ),
                                                                    onPressed: () {
                                                                      setState(() {
                                                                        veg.isAvailable =
                                                                            value;
                                                                      });

                                                                      Navigator.pop(
                                                                        context,
                                                                      );
                                                                    },

                                                                    child:
                                                                        const Text(
                                                                          "Yes",
                                                                        ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ],
                                                        );
                                                      },
                                                    );
                                                  },

                                                  activeColor: Colors.green,
                                                  inactiveTrackColor:
                                                      Colors.red,
                                                  inactiveThumbColor:
                                                      Colors.white,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),

                      //      ---------------- UNAVAILABLE ----------------
                      Expanded(
                        child: ListView.builder(
                          itemCount: vegs.where((e) => !e.isAvailable).length,
                          itemBuilder: (context, index) {
                            final veg = vegs
                                .where((e) => !e.isAvailable)
                                .toList()[index];
                            return Padding(
                              padding: const EdgeInsets.fromLTRB(5, 3, 5, 0),
                              child: Card(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadiusGeometry.circular(
                                    10,
                                  ),
                                ),
                                child: Container(
                                  padding: EdgeInsets.all(20),

                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: Colors.white,
                                  ),
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          SizedBox(
                                            height: 50,
                                            width: 50,

                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(8),

                                              child: Image.asset(
                                                veg.img,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 10),

                                          Text(
                                            veg.name,
                                            style: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          SizedBox(height: 50),
                                        ],
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                              vertical: 10,
                                            ),
                                            decoration: BoxDecoration(
                                              color: const Color.fromARGB(
                                                255,
                                                225,
                                                232,
                                                236,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              border: Border.all(
                                                color: Colors.blueGrey.shade100,
                                              ),
                                            ),
                                            child: InkWell(
                                              onTap: () {},
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: const [
                                                  Icon(
                                                    Icons.edit_square,
                                                    size: 16,
                                                    color: Color.fromARGB(
                                                      167,
                                                      12,
                                                      0,
                                                      0,
                                                    ),
                                                  ),
                                                  SizedBox(width: 5),
                                                  Text(
                                                    "Edit",
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.w300,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 10),
                                          Container(
                                            padding: const EdgeInsets.fromLTRB(
                                              10,
                                              0,
                                              0,
                                              0,
                                            ), // 🔥 reduce height
                                            decoration: BoxDecoration(
                                              color: veg.isAvailable
                                                  ? const Color.fromARGB(
                                                      255,
                                                      203,
                                                      233,
                                                      204,
                                                    )
                                                  : const Color.fromARGB(
                                                      255,
                                                      248,
                                                      223,
                                                      221,
                                                    ),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Text(
                                                  veg.isAvailable
                                                      ? "Active"
                                                      : "Inactive",
                                                  style: TextStyle(
                                                    color: veg.isAvailable
                                                        ? Colors.green
                                                        : Colors.red,
                                                    fontSize: 10,
                                                  ),
                                                ),

                                                Transform.scale(
                                                  scale: 0.6,
                                                  child: Switch(
                                                    materialTapTargetSize:
                                                        MaterialTapTargetSize
                                                            .shrinkWrap,
                                                    value: veg.isAvailable,
                                                    onChanged: (value) {
                                                      setState(() {
                                                        showDialog(
                                                          context: context,

                                                          builder: (context) {
                                                            return AlertDialog(
                                                              shape: RoundedRectangleBorder(
                                                                borderRadius:
                                                                    BorderRadius.circular(
                                                                      15,
                                                                    ),
                                                              ),

                                                              title: Text(
                                                                value
                                                                    ? "Available"
                                                                    : "Unavailable",
                                                                style: TextStyle(
                                                                  fontSize: 16,
                                                                  color: value
                                                                      ? Colors
                                                                            .green
                                                                      : Colors
                                                                            .red,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                ),
                                                              ),

                                                              content: Text(
                                                                value
                                                                    ? "Are you sure the vegetable is available?"
                                                                    : "Are you sure the vegetable is unavailable?",
                                                                style:
                                                                    TextStyle(
                                                                      fontSize:
                                                                          11,
                                                                    ),
                                                              ),

                                                              actions: [
                                                                Row(
                                                                  children: [
                                                                    Expanded(
                                                                      child: ElevatedButton(
                                                                        style: ElevatedButton.styleFrom(
                                                                          shape: RoundedRectangleBorder(
                                                                            borderRadius: BorderRadius.circular(
                                                                              10,
                                                                            ),
                                                                          ),
                                                                          foregroundColor:
                                                                              Colors.black,
                                                                          backgroundColor:
                                                                              Colors.white,
                                                                        ),
                                                                        onPressed: () {
                                                                          Navigator.pop(
                                                                            context,
                                                                          );
                                                                        },

                                                                        child: const Text(
                                                                          "Cancel",
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    SizedBox(
                                                                      width: 10,
                                                                    ),
                                                                    Expanded(
                                                                      child: ElevatedButton(
                                                                        style: ElevatedButton.styleFrom(
                                                                          shape: RoundedRectangleBorder(
                                                                            borderRadius: BorderRadius.circular(
                                                                              10,
                                                                            ),
                                                                          ),
                                                                          backgroundColor:
                                                                              value
                                                                              ? Colors.green
                                                                              : Colors.red,
                                                                          foregroundColor:
                                                                              Colors.white,
                                                                        ),
                                                                        onPressed: () {
                                                                          setState(
                                                                            () {
                                                                              veg.isAvailable = value;
                                                                            },
                                                                          );

                                                                          Navigator.pop(
                                                                            context,
                                                                          );
                                                                        },

                                                                        child: const Text(
                                                                          "Yes",
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ],
                                                            );
                                                          },
                                                        );
                                                      });
                                                    },
                                                    activeColor: Colors.green,
                                                    inactiveTrackColor:
                                                        Colors.red,
                                                    inactiveThumbColor:
                                                        Colors.white,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 15),
                // ---------------- ADD VEGETABLE ----------------
                Container(
                  width: double.infinity,

                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AddVegetableScreen(),
                        ),
                      );
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.all(10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add),
                        const Text(
                          " Add New Vegetable",
                          style: TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 15),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ---------------- CARD ----------------
  Widget _vegCard(item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: () {},
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: item.isAvailable
                        ? Colors.green.shade100
                        : Colors.red.shade100,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    item.isAvailable ? "Available" : "Unavailable",
                    style: TextStyle(
                      color: item.isAvailable ? Colors.green : Colors.red,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 10),

              const Text("Edit"),
            ],
          ),
        ],
      ),
    );
  }
}
