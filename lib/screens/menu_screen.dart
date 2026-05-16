import 'package:flutter/material.dart';
import 'package:spinecodes_store/screens/shoplist_screen.dart';
import 'package:spinecodes_store/screens/staffs.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        leading: InkWell(
          onTap: () => Navigator.pop(context),
          child: const Icon(Icons.arrow_back_ios),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Menu",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          _menuTile(
            icon: Icons.people_outline,
            title: "Staff Management",
            subtitle: "Add, view, and manage staffs",
              onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => StaffScreen(),
                ),
              );
            },
          ),

          _menuTile(
            icon: Icons.storefront,
            title: "Shops",
            subtitle: "Add, view, and manage shops",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ShopListScreen(),
                ),
              );
            },
          ),

          _menuTile(
            icon: Icons.calendar_today_outlined,
            title: "Sales Reports",
            subtitle: "View sales report",
          ),
        ],
      ),
    );
  }

  // ---------------- TILE WIDGET ----------------
  Widget _menuTile({
    required IconData icon,
    required String title,
    required String subtitle,
    VoidCallback? onTap, // ✅ FIXED
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF2F8),
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),

        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: Colors.black87),
        ),

        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
        ),

        subtitle: Text(subtitle, style: const TextStyle(fontSize: 11)),

        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}