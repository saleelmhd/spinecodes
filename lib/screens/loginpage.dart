import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:spinecodess_shop/screens/homepage.dart';
import 'package:spinecodess_shop/screens/profile.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(30,10,20,30),
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 40),

                Image.asset('assets/plantlets.png', width: 170, height: 170),

                // SizedBox(height: 10),
                Image.asset('assets/vegitables.png', width: 300),
                SizedBox(height: 80),

                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Enter your registered",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),

                      SizedBox(height: 5),

                      Row(
                        children: [
                          Text(
                            "mobile number",
                            style: TextStyle(
                              color: Colors.indigo,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),

                          Text(
                            " to continue",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),

                Row(
                  children: [
                    Text("  Mobile Number", style: TextStyle(fontSize: 13)),
                  ],
                ),
                TextFormField(
               
                    keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(10),
                                ],
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey.shade200,
                    prefixIcon: Icon(Icons.phone_outlined),
                    hintText: "Mobile Number",
                    hintStyle: TextStyle(fontSize: 12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),

                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),

                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                SizedBox(height: 10),

                SizedBox(
                  width: double.infinity,
                  height: 45,
                  child: ElevatedButton(
                    onPressed: () {  showModalBottomSheet(
                                      context: context,
                                      isScrollControlled: true,
                                      shape: const RoundedRectangleBorder(
                                        borderRadius: BorderRadius.vertical(
                                          top: Radius.circular(25),
                                        ),
                                      ),
                                      builder: (context) {
                                        return Padding(
                                          padding: EdgeInsets.only(
                                            left: 20,
                                            right: 20,
                                            top: 20,
                                            bottom:
                                                MediaQuery.of(
                                                  context,
                                                ).viewInsets.bottom +
                                                20,
                                          ),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Container(
                                                width: 50,
                                                height: 5,
                                                decoration: BoxDecoration(
                                                  color: Colors.grey.shade400,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                ),
                                              ),

                                              const SizedBox(height: 20),

                                              const Text(
                                                "OTP Verification",
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),

                                              const SizedBox(height: 10),

                                              const Text(
                                                "Enter 6 digit verification\ncode sent to your mobile number",
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                  fontSize: 10,
                                                  color: Colors.black,
                                                ),
                                              ),

                                              const SizedBox(height: 17),

                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceEvenly,
                                                children: List.generate(
                                                  6,
                                                  (index) => SizedBox(
                                                    width: 50,
                                                    height: 50,

                                                    child: TextField(
                                                      focusNode:
                                                          focusNodes[index],
                                                      textAlign:
                                                          TextAlign.center,
                                                      keyboardType:
                                                          TextInputType.number,
                                                      maxLength: 1,

                                                      onChanged: (value) {
                                                        if (value.isNotEmpty &&
                                                            index < 5) {
                                                          FocusScope.of(
                                                            context,
                                                          ).requestFocus(
                                                            focusNodes[index +
                                                                1],
                                                          );
                                                        }

                                                        if (value.isEmpty &&
                                                            index > 0) {
                                                          FocusScope.of(
                                                            context,
                                                          ).requestFocus(
                                                            focusNodes[index -
                                                                1],
                                                          );
                                                        }
                                                      },

                                                      decoration: InputDecoration(
                                                        counterText: "",
                                                        filled: true,
                                                        fillColor: Colors.white,

                                                        border: OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                100,
                                                              ),
                                                          borderSide:
                                                              const BorderSide(
                                                                color:
                                                                    Colors.grey,
                                                              ),
                                                        ),

                                                        enabledBorder:
                                                            OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius.circular(
                                                                    100,
                                                                  ),
                                                              borderSide:
                                                                  const BorderSide(
                                                                    color: Colors
                                                                        .grey,
                                                                  ),
                                                            ),

                                                        focusedBorder:
                                                            OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius.circular(
                                                                    100,
                                                                  ),
                                                              borderSide:
                                                                  const BorderSide(
                                                                    color: Colors
                                                                        .black,
                                                                    width: 2,
                                                                  ),
                                                            ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),

                                              const SizedBox(height: 25),

                                              SizedBox(
                                                width: double.infinity,
                                                height: 50,
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          12,
                                                        ),
                                                    gradient:
                                                        const LinearGradient(
                                                          colors: [
                                                            Color(0xFF2F2929),
                                                            Color(0xFF625F5F),
                                                          ],
                                                        ),
                                                  ),
                                                  child: ElevatedButton(
                                                    onPressed: () {
                                                        Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => Homepage(),
    ),
  );


                                                    },
                                                    style:
                                                        ElevatedButton.styleFrom(
                                                          backgroundColor:
                                                              Colors.black,
                                                          shadowColor: Colors
                                                              .transparent,
                                                        ),
                                                    child: const Text(
                                                      "Verify",
                                                      style: TextStyle(
                                                        color: Colors.white,
                                                        fontSize: 13,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),

                                              const SizedBox(height: 5),

                                              RichText(
                                                text: const TextSpan(
                                                  text: "Didn’t receive? ",
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    color: Colors.black,
                                                  ),
                                                  children: [
                                                    TextSpan(
                                                      text: "Resend in 60 sec",
                                                      style: TextStyle(
                                                        fontSize: 10,
                                                        color: Colors.black,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              SizedBox(height: 15),
                                            ],
                                          ),
                                        );
                                      },
                                    );
},

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),

                    child: Text(
                      "Send OTP",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }  List<FocusNode> focusNodes = List.generate(6, (index) => FocusNode());

}
