import 'package:flutter/material.dart';
import 'package:spinecodess_shop/screens/homepage.dart';
import 'package:spinecodess_shop/screens/loginpage.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        leading: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const Homepage()),
            );
          },

          child: const Icon(Icons.arrow_back_ios),
        ),

        backgroundColor: const Color(0xFF5373FE),

        foregroundColor: Colors.white,

        elevation: 0,

        centerTitle: true,

        title: const Text(
          "Profile",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              /// Profile Card
              Container(
                padding: const EdgeInsets.all(16),

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),

                  gradient: const LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,

                    colors: [Color(0xFF5373FE), Color(0xFF324598)],
                  ),
                ),

                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    /// Avatar
                    CircleAvatar(
                      radius: 25,
                      backgroundColor: Colors.white,

                      child: CircleAvatar(
                        radius: 23,
                        backgroundColor: Colors.indigo,

                        child: const Text(
                          "GV",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 15),

                    /// Shop Details
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              const Text(
                                "Veg Graam",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const Text(
                                "12, Vegetable Market Street,\nChennai - 600002",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.all(0.5),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),

                              decoration: BoxDecoration(
                                color: Colors.indigo.shade300,
                                borderRadius: BorderRadius.circular(10),
                              ),

                              child: const Text(
                                "Active",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 10,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              /// Account Information
              Row(
                children: [
                  Icon(Icons.verified_user_outlined, color: Colors.indigo),
                  const Text(
                    "  Account Information",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              buildTile(
                avatarColor: Color.fromARGB(255, 243, 231, 252),
                color: Color(0xFF9810FA),
                icon: Icons.store_outlined,
                title: "Shop Name",
                subtitle: "Green Valley Grocery",
              ),

              buildTile(
                avatarColor: const Color.fromARGB(255, 203, 236, 204),
                color: Colors.green,
                icon: Icons.person_outline,
                title: "Shop Owner Name",
                subtitle: "John Smith",
              ),

              buildTile(
                avatarColor: const Color.fromARGB(255, 209, 215, 243),
                icon: Icons.phone_outlined,
                color: Colors.indigo,
                title: "Registered Mobile",
                subtitle: "+91 98765 43234",
              ),

              const SizedBox(height: 25),

              /// Staff Management
              const Text(
                "Staff Management",
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 15),

              Container(
                padding: const EdgeInsets.all(16),

                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 252, 251, 251),
                  borderRadius: BorderRadius.circular(16),
                ),

                child: Row(
                  children: [
                    Icon(Icons.people_outline),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: const [
                        Text(
                          "Give access to another person?",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),

                        Text(
                          "Add, view, and manage staffs",
                          style: TextStyle(fontSize: 11),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              /// Logout Button
              Center(
                child: InkWell(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          title: const Text(
                            "Confirm Logout",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.red,
                            ),
                          ),
                          content: const Text(
                            "Are you sure you want to logout from your account?",
                            style: TextStyle(fontSize: 12),
                          ),
                          actions: [
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                backgroundColor: Colors.white,
                                foregroundColor: Colors.black,
                              ),
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: const Text("Cancel"),
                            ),

                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                backgroundColor: Colors.red,
                                foregroundColor: Colors.white,
                              ),
                              onPressed: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const Loginpage(),
                                  ),
                                );
                              },
                              child: const Text("Yes, Logout"),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(15),
                    decoration: const BoxDecoration(
                      color: Color.fromARGB(255, 238, 195, 195),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.logout, color: Colors.red),
                  ),
                ),
              ),
              SizedBox(height: 8),
              Center(child: Text("Logout", style: TextStyle(fontSize: 12))),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTile({
    required Color avatarColor,
    required Color color,
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),

      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(16),
      ),

      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: avatarColor,
            child: Icon(icon, color: color, size: 20),
          ),
          SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Text(
                title,
                style: TextStyle(color: Colors.grey.shade600, fontSize: 11),
              ),

              const SizedBox(height: 1),

              Text(
                subtitle,
                style: const TextStyle(
                  // fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
