import 'package:flutter/material.dart';

class Staff {
  final String name;
  final String phone;
  final String role;

  Staff({required this.name, required this.phone, required this.role});
}

class StaffScreen extends StatelessWidget {
  StaffScreen({super.key});

  final List<Staff> staffs = [
    Staff(name: "John Mathew", phone: "+91 98765 43210", role: "Demo role"),
    Staff(name: "Sreerag", phone: "+91 98765 43210", role: "Demo role"),
    Staff(name: "Sadiq Ali", phone: "+91 98765 43210", role: "Demo role"),
    Staff(name: "Saleeq", phone: "+91 98765 43210", role: "Demo role"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      appBar: AppBar(
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back_ios)),
        title: const Text("Staffs", style: TextStyle(fontSize: 18)),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: staffs.length,
        itemBuilder: (context, index) {
          final staff = staffs[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),

            child: Row(
              children: [
                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        staff.name,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        staff.phone,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        staff.role,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),

                // menu icon
                Row(
                  children: [
                    const Icon(Icons.edit_document, color: Colors.black),
                    SizedBox(width: 10),
                    const Icon(
                      Icons.delete_outline_outlined,
                      color: Colors.red,
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
