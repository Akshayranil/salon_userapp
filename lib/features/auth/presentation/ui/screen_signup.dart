
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:salon_app/core/constant_colors.dart';
import 'package:salon_app/features/auth/presentation/bloc/auth_bloc.dart';

class SignUpScreen extends StatelessWidget {
  final TextEditingController emailcontroller = TextEditingController();
  final TextEditingController passwordcontroller = TextEditingController();
  final TextEditingController namecontroller = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Create Account",style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold,color: AppColor.secondary,),),centerTitle: true,backgroundColor: AppColor.primary,iconTheme: IconThemeData(color: AppColor.secondary),),
      body: BlocConsumer<AuthBloc, AuthState>(
        builder: (context, state) {
          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.disabled,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 130),
                      child: Text('Create Your Style Journey',style: TextStyle(fontSize: 28,fontWeight: FontWeight.bold,color: AppColor.primary ), )),
                    Padding(
                      padding: EdgeInsets.all(20),
                      child: Text('Sign up now!',style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold,color: AppColor.primary),)),
                    // Padding(
                    //   padding: EdgeInsets.all(20),
                    //   child: TextField(
                    //     controller: namecontroller,
                    //     decoration:  InputDecoration(labelText: "Username",border: OutlineInputBorder(
                    //       borderRadius: BorderRadius.circular(10)
                    //     ),
                    //      focusedBorder: OutlineInputBorder(
                    //       borderRadius: BorderRadius.circular(10),
                    //       borderSide: BorderSide(
                    //         color: AppColor.primary,
                    //         width: 1.5
                    //       )
                    //     ),
                    //     enabledBorder: OutlineInputBorder(
                    //       borderRadius: BorderRadius.circular(10),
                    //       borderSide: BorderSide(
                    //         color: Colors.grey
                    //       )
                    //     )
                    //     ),
                    //   ),
                    // ),
                            
                    Padding(
                      padding: EdgeInsets.only(left: 20,right: 20,top: 40),
                      child: TextFormField(
                        controller: emailcontroller,
                        decoration:  InputDecoration(labelText: "Email",border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)
                        ),
                        
                         focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: AppColor.primary,
                            width: 1.5
                          )
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: Colors.grey
                          )
                        )
                        ),
                        validator: (value){
                           if (value == null || value.isEmpty) {
                            return "Email is required";
                          }
                          if (!RegExp(r'^[^@]+@[^@]+\.[^@]+')
                              .hasMatch(value)) {
                            return "Enter a valid email";
                          }
                          return null;
                        },
                      ),
                    ),
                    
                    Padding(
                      padding: EdgeInsets.all(20),
                      child: TextFormField(
                        controller: passwordcontroller,
                        decoration:  InputDecoration(labelText: "Password",border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)
                        ),
                         focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: AppColor.primary,
                            width: 1.5
                          )
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: Colors.grey
                          )
                        )
                        ),
                        validator: (value) {
                           if (value == null || value.isEmpty) {
                            return "Password is required";
                          }
                          if (value.length < 6) {
                            return "Password must be at least 6 characters";
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(height: 20),
                    if (state is AuthLoading)
                      const CircularProgressIndicator()
                    else
                      ElevatedButton(
                        onPressed: () {
                          if(_formKey.currentState!.validate()){
                             final email = emailcontroller.text.trim();
                          final password = passwordcontroller.text.trim();
                          context.read<AuthBloc>().add(AuthSignUp(email, password));
                          }
                          
                        },
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(250, 40),
                          backgroundColor: AppColor.primary,
                          foregroundColor: AppColor.secondary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)
                          )
                        ),
                        child: Text('CREATE ACCOUNT',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),),
                      ),
                  ],
                ),
              ),
            ),
          );
        },
        listener: (context, state) {
          if (state is AuthSignedUp) {
            Navigator.pop(context);
          } else if (state is AuthFailure) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.error)));
          }
        },
      ),
    );
  }
}
