import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isLoading = false;

  ElevatedButton get startButton => ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 43, 42, 44),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  )
                ),
                onPressed: (){
                  Navigator.pushNamed(context, "/home");
                },
                child: const Text(
                  "Get Started",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              );
              
  Widget _imagenTop() {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.7,
      width: double.infinity,
      child: Image.asset(
        "assets/onBoard.png", 
        fit: BoxFit.cover),
    );
  }
  
  Widget _gradianteFondo() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        height: MediaQuery.of(context).size.height * 0.4,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.transparent,
              Colors.white,
              Colors.white,
            ],
          )
        ),
      ),
    );
  }

  Widget _contenidoFondo(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
              style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.black,
      ),
            children: [
            TextSpan(text: "Wherever You Are\n"),
            TextSpan(
            text: "Health",
            style: TextStyle(color: Color(0xFF8BC34A)),
        ),
            TextSpan(text: " Is Number One"),
      ],
    ),
            ),
            const Text(
              "There is no instant way to a healthy life",
              textAlign: TextAlign.center,
              style: TextStyle(
              color: Colors.grey,
              fontSize: 14,),
            ),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: startButton,
            ),
          ],
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {

      return Scaffold(
      body: Stack(
        children: [
          _imagenTop(),
          _gradianteFondo(),
          _contenidoFondo(context),
        ],
      ),
    );
  }
}
