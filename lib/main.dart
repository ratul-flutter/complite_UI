import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp ({super.key});

  Widget build(BuildContext content) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  HomePage({super.key});

  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.delete),
        title: Text("Application"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        centerTitle: true,
        actions: [
          Icon(Icons.settings),
          SizedBox(width: 10),
          Icon(Icons.school),
          SizedBox(width: 20),
        ],

        bottom: PreferredSize(
            preferredSize: Size.fromHeight(height * 0.07),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.02, vertical: height * 0.01),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: "Search Product",
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: height * 0.03,
                      vertical: width * 0.01,
                    ),
                  ),
                  onChanged: (value){
                    print(value);
                  },
                ),
              ),
            )
        ),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(width * 0.02),
        child: Column(
          children: [
            Form(
              key: formKey,
              child: Column(
                children: [
                  TextFormField(
                    keyboardType: TextInputType.phone,
                    controller: phoneController,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                    decoration: InputDecoration(
                      labelText: "Phone number",
                      hintText: "Enter your phone number",
                      helperText: "Enter 11 digit BD phone number",
                      labelStyle: TextStyle(color: Colors.pink),
                      hintStyle: TextStyle(
                        color: Colors.pink,
                        fontSize: 20,
                      ),
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      prefixIcon: Icon(Icons.phone),
                      suffixIcon: Icon(Icons.delete),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(width * 0.05),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(
                          color: Colors.green,
                          width: 4,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(
                          color: Colors.yellow,
                          width: width * 0.01,
                        ),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(
                          color: Colors.red,
                          width: width * 0.01,
                        ),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(
                          color: Colors.grey,
                          width: width * 0.01,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter phone number";
                      } else if (!value.startsWith("019") || value.length != 11) {
                        return "Please enter valid BD number";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: width * 0.04),

                  TextFormField(
                    controller: passwordController,
                    keyboardType: TextInputType.text,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: "Password",
                      hintText: "Enter your password",
                      helperText: "Minimum 6 characters",

                      suffixIcon: Icon(Icons.remove_red_eye),
                      prefixIcon: Icon(Icons.lock),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(width * 0.04),
                      ),

                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(width * 0.04),
                        borderSide: BorderSide(
                          color: Colors.green,
                          width: width * 0.01,
                        ),
                      ),

                      focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(width * 0.04),
                          borderSide: BorderSide(
                            color: Colors.yellow,
                            width: width * 0.01,
                          )
                      ),

                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(width * 0.04),
                        borderSide: BorderSide(
                          color: Colors.red,
                          width: width * 0.01,
                        ),
                      ),

                      focusedErrorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(width * 0.04),
                        borderSide: BorderSide(
                          color: Colors.grey,
                          width: width * 0.01,
                        ),
                      ),


                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter password";
                      } else if (value.length < 6) {
                        return "Password must be at least 6 characters";
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: width * 0.04),

            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  // ✅ এখানে SnackBar দেখাবে (form valid হলে)
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Phone: ${phoneController.text}\nPassword: ${passwordController.text}"),
                      backgroundColor: Colors.green,
                    ),
                  );
                  print("Phone: ${phoneController.text}");
                  print("Password: ${passwordController.text}");

                } else {
                  // ❌ এখানে invalid হলে SnackBar দেখাবে
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Form is invalid"),
                      backgroundColor: Colors.red,
                    ),
                  );
                  print("Form is invalid");
                }
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.08,
                  vertical: height * 0.015,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(width * 0.05),
                ),
              ),

              child: Text("submit", style: TextStyle(
                fontSize: width * 0.05,
                letterSpacing: 1,
              ),
              ),
            ),
            SizedBox(height: width * 0.04),


            Stack(
              children: [
                Container(
                  height: height * 0.45,
                  width: double.infinity,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(height * 0.03),
                  ),
                  child: Image.network(("https://images.unsplash.com/photo-1507525428034-b723cf961d3e"),
                    fit: BoxFit.cover,
                  ),
                ),

                Container(
                  height: height * 0.45,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.black26,
                    borderRadius: BorderRadius.circular(height * 0.03),
                  ),
                ),

                Positioned(
                  left: 10,
                  top: 10,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.03,
                      vertical: height * 0.01,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black26,
                      borderRadius: BorderRadius.circular(width * 0.05),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.location_on, color: Colors.yellow, size: width * 0.05),
                        SizedBox(width: width * 0.02),
                        Text("Cox's Bazar", style: TextStyle(
                          color: Colors.white,
                        ),
                        )
                      ],
                    ),
                  ),
                ),

                Positioned(
                    right: 10,
                    top: 5,
                    child: Row(
                      children: [
                        Container(
                          height: height * 0.10,
                          width: width * 0.10,
                          decoration: BoxDecoration(
                            color: Colors.black26,
                            shape: BoxShape.circle,
                          ),
                          child: Icon( Icons.facebook,
                            color: Colors.yellow,
                            size: width * 0.05,
                          ),
                        ),
                        SizedBox(width: width * 0.02),

                        Container(
                          height: height * 0.10,
                          width: width * 0.10,
                          decoration: BoxDecoration(
                            color: Colors.black26,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.message_rounded,
                            color: Colors.yellow,
                            size: width * 0.05,
                          ),
                        ),
                      ],
                    )
                ),

                Positioned(
                  left: 10,
                  bottom: 10,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 'Southeastern' (সাউথ-ইস্টার্ন)
                      Text("Cox's Bazar is a city in southeastern Bangladesh,\nlocated along the Bay of Bengal", style: TextStyle(
                        color: Colors.white,
                        fontSize: width * 0.035,
                      ),
                      ),
                      SizedBox(height: width * 0.03),

                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                        ),
                        child: Text("Go all Info. Cox's Bazar"),
                      ),
                    ],
                  ),
                ),

              ],
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.propane_rounded),
            label: "Profile",
          )
        ],
      ),
    );
  }
}