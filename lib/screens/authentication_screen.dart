import 'package:carousel_slider/carousel_slider.dart';
import 'package:e_vidhya/screens/base_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthenticationScreen extends StatefulWidget {
  const AuthenticationScreen({super.key});

  @override
  State<AuthenticationScreen> createState() => _AuthenticationScreenState();
}

class _AuthenticationScreenState extends State<AuthenticationScreen> {
  
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  bool isHovering = false;

  final List<String> imageList = [
    "https://picsum.photos/400/200",
    "https://picsum.photos/400/201",
    "https://picsum.photos/400/202",
  ];
  @override
  void dispose(){
    email.dispose();
    password.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        body: ListView(
          children: [
            SizedBox(height: size.height*0.05,),
            CarouselSlider(
              items: imageList.map((imageUrl) {
                return Container(
                  height: size.height*0.3,
                  width: double.maxFinite,
                  margin: EdgeInsets.symmetric(horizontal: 5),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      image: NetworkImage(imageUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              }).toList(),
              options: CarouselOptions(
                height: 200,
                autoPlay: true,
                enlargeCenterPage: true,
                autoPlayInterval: Duration(seconds: 3),
              ),
            ),
            SizedBox(height: size.height*0.1,),
            SizedBox(
              width: size.width*0.9,
              child: Card(
                surfaceTintColor: Colors.red.shade200,
                elevation: 4,
                shadowColor: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(height: size.height*0.02,),
                      Text("Login Yourself",textAlign: TextAlign.start,style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
                      SizedBox(height: size.height*0.02,),
                      TextFormField(
                        keyboardType: TextInputType.text,
                        controller: email,
                        enabled: true,
                        decoration: InputDecoration(
                          labelText: "email",
                          hintText: "xyz@gmail.com",
                          prefixIcon: Icon(Icons.email),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide(
                              width: 2,
                              color: Colors.red,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide(
                              width: 2,
                              color: Colors.red,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: size.height*0.03,),
                      TextFormField(
                        keyboardType: TextInputType.text,
                        controller: password,
                        enabled: true,
                        decoration: InputDecoration(
                          labelText: "password",
                          hintText: "*********",
                          prefixIcon: Icon(Icons.email),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide(
                              width: 2,
                              color: Colors.red,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide(
                              width: 2,
                              color: Colors.red,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: size.height*0.03,),
                      Center(
                        child: ElevatedButton(onPressed: ()async{
                          try{
                            await Supabase.instance.client.auth.signInWithPassword(password: password.text.trim(), email: email.text.trim());
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("SignUp successfully")),
                            );
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>BaseScreen()));
                          }
                          catch(e){
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Error occured while signing!")),
                            );
                          }
                        },
                        onHover:(value) {
                          setState(() {
                            isHovering = value;
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isHovering ? Colors.red : Colors.blue.shade300,
                          elevation: isHovering ? 12 : 4,
                          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text("Submit",style: TextStyle(fontSize: 20),)
                        ),

                      ),
                      SizedBox(height: size.height*0.03,),
                      SignUp(),
                    ],
                  ),
                ),
              ),
            ),
          ],
        )
      ),
    );
  }
}

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  @override
  void dispose(){
    super.dispose();
    email.dispose();
    password.dispose();
  }
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text("Doesn't have any ID then create "),
        TextButton(onPressed: (){
          showDialog(context: context, builder: (context)=>AlertDialog(
            title: Text("Register yourself"),
            content: SizedBox(
              width: size.width*0.9,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    keyboardType: TextInputType.text,
                    controller: email,
                    enabled: true,
                    decoration: InputDecoration(
                      labelText: "email",
                      hintText: "xyz@gmail.com",
                      prefixIcon: Icon(Icons.email),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide(
                          width: 2,
                          color: Colors.red,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide(
                          width: 2,
                          color: Colors.red,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: size.height*0.03,),
                  TextFormField(
                    keyboardType: TextInputType.text,
                    controller: password,
                    enabled: true,
                    decoration: InputDecoration(
                      labelText: "password",
                      hintText: "********",
                      prefixIcon: Icon(Icons.key),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide(
                          width: 2,
                          color: Colors.red,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide(
                          width: 2,
                          color: Colors.red,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: size.height*0.03,),
                  Row(
                    children: [
                      ElevatedButton(onPressed: (){
                        Navigator.pop(context);
                      }, child: Text("close")
                      ),
                      Expanded(child: Container()),
                      FilledButton(onPressed: ()async{
                        try{
                          final response = await Supabase.instance.client.auth.signUp(password: password.text.trim(),email: email.text.trim());

                          final user = response.user;
                          if (user != null) {
                            await Supabase.instance.client.from('users').insert({
                              'id': user.id, // same as auth id
                              'full_name': "EV-${DateTime.now().millisecondsSinceEpoch}",
                              'email': email.text.trim(),
                              'created_at': DateTime.now().toIso8601String(),
                            });
                          }
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Register successful noe you can login")));
                        }
                        catch(e){
                          if (e is AuthApiException) {
                            if (e.statusCode == 429) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                      "Too many attempts. Please try again after some time."),
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(e.message)),
                              );
                            }
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Unexpected error occurred")),
                            );
                          }
                        }
                      },
                      child:Text("Register"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ));
        },
          child: Text("SignUp"),
        ),
      ],
    );
  }
}
