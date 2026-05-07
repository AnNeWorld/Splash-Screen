import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController nameController = TextEditingController();

  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  bool isHidden = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(25),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                SizedBox(height: 40),

                Text(
                  "Create Account",
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                ),

                SizedBox(height: 10),

                Text(
                  "Sign up to continue",
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),

                SizedBox(height: 40),

                // NAME
                TextField(
                  controller: nameController,

                  decoration: InputDecoration(
                    hintText: "Full Name",

                    prefixIcon: Icon(Icons.person),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),

                SizedBox(height: 20),

                // EMAIL
                TextField(
                  controller: emailController,

                  decoration: InputDecoration(
                    hintText: "Email",

                    prefixIcon: Icon(Icons.email),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),

                SizedBox(height: 20),

                // PASSWORD
                TextField(
                  controller: passwordController,

                  obscureText: isHidden,

                  decoration: InputDecoration(
                    hintText: "Password",

                    prefixIcon: Icon(Icons.lock),

                    suffixIcon: IconButton(
                      icon: Icon(
                        isHidden ? Icons.visibility_off : Icons.visibility,
                      ),

                      onPressed: () {
                        setState(() {
                          isHidden = !isHidden;
                        });
                      },
                    ),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),

                SizedBox(height: 35),

                // BUTTON
                SizedBox(
                  width: double.infinity,
                  height: 55,

                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),

                    onPressed: () {
                      String name = nameController.text;

                      String email = emailController.text;

                      String password = passwordController.text;

                      print(name);
                      print(email);
                      print(password);
                    },

                    child: Text("Sign Up", style: TextStyle(fontSize: 18)),
                  ),
                ),

                SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Text("Already have account?"),

                    TextButton(onPressed: () {}, child: Text("Login")),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
