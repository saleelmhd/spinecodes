import 'package:flutter/material.dart';
import 'package:spinecodes_store/screens/shoplist_screen.dart';

class EditStoreScreen extends StatefulWidget {
  const EditStoreScreen({super.key});

  @override
  State<EditStoreScreen> createState() => _EditStoreScreenState();
}

class _EditStoreScreenState extends State<EditStoreScreen> {
  final nameController = TextEditingController();
  final contactController = TextEditingController();
  final mobileController = TextEditingController();
  final locationController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(bottomNavigationBar: SafeArea(
  child: Padding(
    padding: const EdgeInsets.all(12),
    child: Row(
      children: [
        /// Cancel Button
        Expanded(
          child: SizedBox(
            height: 45,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 245, 240, 240),
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text("Cancel"),
            ),
          ),
        ),

        const SizedBox(width: 10),

        /// Submit Button
        Expanded(
          child: SizedBox(
            height: 45,
            child: ElevatedButton(
              onPressed: () {
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => ShopListScreen(),
  ),
);              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text("Save Store"),
            ),
          ),
        ),
      ],
    ),
  ),
),
      backgroundColor: Colors.white,

      appBar: AppBar(
        leading: InkWell(onTap: (){
            
                Navigator.pop(context);
            
        },
          
          child: Icon(Icons.arrow_back_ios)),
        title: const Text("Edit Store", style: TextStyle(fontSize: 15)),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),

      body: Padding(
        padding: const EdgeInsets.all(12),
        child: SingleChildScrollView(
          child: Column(
            children: [
              textField(
                controller: nameController,
                label: "Store Name *",
                hint: "Green vally grocery",
              ),

              const SizedBox(height: 15),

              /// Contact Person
              textField(
                controller: contactController,
                label: "Contact Person Name *",
                hint: "Rejith kumar",
              ),

              const SizedBox(height: 15),

              /// Mobile
              textField(
                controller: mobileController,
                label: "Mobile Number",
                hint: "+919876543210",
                keyboardType: TextInputType.phone,
              ),

              const SizedBox(height: 15),

              /// Location
              // textField(
              //   controller: locationController,
              //   label: "Location / Address",
              //   hint: "Enter Location",
              // ),
              Row(
                children: [
                  Text("Location / Address",style: TextStyle(fontSize: 11),),
                ],
              ),
              TextField(readOnly: true,
  controller: locationController,
  maxLines: 3, // 🔥 increases height
  decoration: InputDecoration(
    hintText: "palakkad",
    hintStyle: const TextStyle(fontSize: 13, color: Colors.grey),
    filled: true,
    fillColor: Colors.white,
    contentPadding: const EdgeInsets.all(12),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
    ),
  ),
)
,
              const SizedBox(height: 20),

            
                     ],
          ),
        ),
      ),
    );
  }

  Widget textField({
    required TextEditingController controller,
    required String label,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle( fontSize: 11),
        ),
        const SizedBox(height: 5),
        TextField(readOnly: true,
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(fontSize: 13, color: Colors.grey),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 10,
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
      ],
    );
  }
}
