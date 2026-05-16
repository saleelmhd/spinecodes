import 'package:flutter/material.dart';

class AddShopScreen extends StatefulWidget {
  const AddShopScreen({super.key});

  @override
  State<AddShopScreen> createState() => _AddShopScreenState();
}

class _AddShopScreenState extends State<AddShopScreen> {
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

                     Future.delayed(const Duration(seconds: 2), () {
     Navigator.pop(context);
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
            "Added New Store",
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,color: Colors.indigo
            ),
          ),

          const SizedBox(height: 10),

          /// SUBTITLE
          const Text(
            "The Store has been successfuly Added",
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
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text("Submit"),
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
        title: const Text("Add New Shop", style: TextStyle(fontSize: 15)),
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
                hint: "Enter shop name",
              ),

              const SizedBox(height: 15),

              /// Contact Person
              textField(
                controller: contactController,
                label: "Contact Person Name *",
                hint: "Enter contact person name",
              ),

              const SizedBox(height: 15),

              /// Mobile
              textField(
                controller: mobileController,
                label: "Mobile Number",
                hint: "Enter 15-digit mobile number",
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
              TextField(
  controller: locationController,
  maxLines: 3, // 🔥 increases height
  decoration: InputDecoration(
    hintText: "Enter Location",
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
        TextField(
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
