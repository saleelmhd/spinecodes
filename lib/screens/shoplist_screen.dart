import 'package:flutter/material.dart';
import 'package:spinecodes_store/screens/add_new_shop_screen.dart';
import 'package:spinecodes_store/screens/edit_store_screen.dart';

class Shop {
  final String name;
  final String contactPerson;
  final String mobile;
  final String location;
  final String addedDate;
  bool isActive;

  Shop({
    required this.name,
    required this.contactPerson,
    required this.mobile,
    required this.location,
    required this.addedDate,
    this.isActive = true,
  });
}

class ShopListScreen extends StatefulWidget {
  const ShopListScreen({super.key});

  @override
  State<ShopListScreen> createState() => _ShopListScreenState();
}

class _ShopListScreenState extends State<ShopListScreen> {
  List<Shop> shops = [
    Shop(
      name: "Green Valley Grocery",
      contactPerson: "Rajesh Kumar",
      mobile: "+91 98765 43210",
      location: "Mumbai Market, Zone A",
      addedDate: "24/11/2025, 02:30am",
      isActive: true,
    ),
    Shop(
      name: "Green Valley Grocery",
      contactPerson: "Rajesh Kumar",
      mobile: "+91 98765 43210",
      location: "Mumbai Market, Zone A",
      addedDate: "24/11/2025, 02:30am",
      isActive: true,
    ),
    Shop(
      name: "Demo Shop Name",
      contactPerson: "Rajesh Kumar",
      mobile: "+91 98765 43210",
      location: "Mumbai Market, Zone A",
      addedDate: "24/11/2025, 02:30am",
      isActive: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: SizedBox(
            height: 45,
            width: double.infinity,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AddShopScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.add),
                label: const Text("Add New Shop"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        leading: InkWell(onTap: () {
          Navigator.pop(context);
        },
          child: Icon(Icons.arrow_back_ios)),
        title: const Text("Shops", style: TextStyle(fontSize: 17)),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),

      body: ListView.builder(
        controller: ScrollController(),
        padding: const EdgeInsets.all(12),
        itemCount: shops.length,
        itemBuilder: (context, index) {
          final shop = shops[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Shop Name + Status
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "${index + 1}. ${shop.name}",
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  infoRow("Contact Person", shop.contactPerson),
                  infoRow("Mobile Number", shop.mobile),
                  infoRow("Location", shop.location),
                  infoRow("Added Date", shop.addedDate),

                  const SizedBox(height: 5),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 225, 232, 236),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.blueGrey.shade100),
                        ),
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const EditStoreScreen(),
                              ),
                            );
                          },
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Icon(
                                Icons.edit_square,
                                size: 16,
                                color: Color.fromARGB(167, 12, 0, 0),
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
                          color: shop.isActive
                              ? const Color.fromARGB(255, 203, 233, 204)
                              : const Color.fromARGB(255, 248, 223, 221),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              shop.isActive ? "Active" : "Inactive",
                              style: TextStyle(
                                color: shop.isActive
                                    ? Colors.green
                                    : Colors.red,
                                fontSize: 10,
                              ),
                            ),

                         Transform.scale(
  scale: 0.6,
  child: Switch(
    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    value: shop.isActive,

    onChanged: (value) async {
      bool? confirm = await showDialog<bool>(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text(
              value ? "Activate Shop" : "Deactivate Shop",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            content: Text(
              value
                  ? "Are you sure you want to activate this shop?"
                  : "Are you sure you want to deactivate this shop?",
              style: TextStyle(fontSize: 13),
            ),
            actions: [
            ElevatedButton(
                onPressed: () => Navigator.pop(context, true),
                style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10)),
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                ),
                child: const Text("Cancel"),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context, true),
                style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10)),
                  backgroundColor: value ? Colors.green : Colors.red,
                  foregroundColor: Colors.white,
                ),
                child: const Text("Confirm"),
              ),
            ],
          );
        },
      );

      if (confirm == true) {
        setState(() {
          shop.isActive = value;
        });
      }
    },

    activeColor: Colors.green,
    inactiveTrackColor: Colors.red,
    inactiveThumbColor: Colors.white,
  ),
)
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "$title: ",
            style: const TextStyle(fontWeight: .w300, fontSize: 11),
          ),
          Text((value), style: TextStyle(color: Colors.black, fontSize: 11)),
        ],
      ),
    );
  }
}
