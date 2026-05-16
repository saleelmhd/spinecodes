import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:spinecodes_store/screens/navigationbarscreen.dart';
import 'package:spinecodes_store/screens/vegetablelist_screen.dart';

class AddVegetableScreen extends StatefulWidget {
  const AddVegetableScreen({super.key});

  @override
  State<AddVegetableScreen> createState() => _AddVegetableScreenState();
}

class _AddVegetableScreenState extends State<AddVegetableScreen> {
  final TextEditingController sortController = TextEditingController();
  final TextEditingController vegNameController = TextEditingController();
File? selectedImage;

final ImagePicker picker = ImagePicker();
Future<void> pickImage() async {

  final XFile? image = await picker.pickImage(
    source: ImageSource.gallery,
  );

  if (image != null) {

    setState(() {
      selectedImage = File(image.path);
    });
  }
}
  String selectedUnit = "Kg";

  final List<String> units = ["Kg", "Box", "Bag", "Packet"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        leading: Icon(Icons.arrow_back_ios),
        automaticallyImplyActions: false,
        centerTitle: true,
        title: const Text("Add New Vegetable", style: TextStyle(fontSize: 18)),
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16,10,16,60),
        child: Row(
          children: [
            /// CANCEL BUTTON
            Expanded(
              child: SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),

                    side: const BorderSide(color: Colors.black12),
                  ),

                  child: const Text("Cancel"),
                ),
              ),
            ),

            const SizedBox(width: 12),

            /// SUBMIT BUTTON
            Expanded(
              child: SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: () {

                     Future.delayed(const Duration(seconds: 2), () {
      Navigator.push(context, MaterialPageRoute(builder: (context){return Navigationbar();}));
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
            "Added New Vegetable",
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,color: Colors.indigo
            ),
          ),

          const SizedBox(height: 10),

          /// SUBTITLE
          const Text(
            "The Vegetable has been successfully added.",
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

                  child: const Text("Submit"),
                ),
              ),
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
        Center(
  child: GestureDetector(

    onTap: pickImage,

    child: DottedBorder(

      options: RoundedRectDottedBorderOptions(
        radius: const Radius.circular(14),
        dashPattern: [6, 4],
        strokeWidth: 1.5,
        color: Colors.grey,
      ),

      child: Container(
        margin: const EdgeInsets.all(15),
        height: 140,
       

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),

        child: selectedImage != null

            ? ClipRRect(
                borderRadius: BorderRadius.circular(14),

                child: Image.file(
                  selectedImage!,
                  fit: BoxFit.cover,
                ),
              )

            : Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: const [

                  Icon(
                    Icons.cloud_upload_outlined,
                    size: 40,
                    color: Colors.grey,
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Click to upload image",
                    style: TextStyle(fontSize: 12),
                  ),
                ],
              ),
      ),
    ),
  ),
),            const SizedBox(height: 20),

            /// SORT NUMBER
            const Text(
              "Sort Number *",
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
            ),

            const SizedBox(height: 8),

            TextField(
              controller: sortController,
              keyboardType: TextInputType.number,

              decoration: InputDecoration(   isDense: true,
              contentPadding: const EdgeInsets.symmetric(
      horizontal: 10,
      vertical: 10,
    ),
                hintText: "Enter sort number",
                hintStyle: const TextStyle(fontSize: 12),

                filled: true,
                fillColor: Colors.white,

              

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(),
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// VEGETABLE NAME
            const Text(
              "Vegetable Name *",
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
            ),

            const SizedBox(height: 8),

            TextField(
              controller: vegNameController,

              decoration: InputDecoration(   isDense: true,
                hintText: "e.g., Tomato",
                hintStyle: const TextStyle(fontSize: 12),

                filled: true,
                fillColor: Colors.white,

                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 10,
                ),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(),
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// SELECT UNIT
            const Text(
              "Select Default Unit *",
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
            ),

            const SizedBox(height: 8),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),

              decoration: BoxDecoration(border: Border.all(),
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),

              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedUnit,
                  isExpanded: true,

                  items: units.map((String unit) {
                    return DropdownMenuItem<String>(
                      value: unit,
                      child: Text(unit),
                    );
                  }).toList(),

                  onChanged: (value) {
                    setState(() {
                      selectedUnit = value!;
                    });
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
