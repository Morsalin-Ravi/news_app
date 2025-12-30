import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_app/view/home_screen.dart';



class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Timer(Duration(seconds: 3),(){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen()));
    }); //Timer
  }

  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height * 1;
    final width = MediaQuery.sizeOf(context).width * 1;
    return Scaffold(
      body: Container(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("images/bdeshi_news.png",
            fit: BoxFit.cover,
            height: height * 0.5,
            width: width * 0.9,
            ),
            SizedBox(height: height * 0.05,),
            Text(
              "TOP HEADLINES" ,
              style: GoogleFonts.poppins(
                letterSpacing: .6,
                color: Colors.grey.shade700),),
            SizedBox(height: height * 0.04),
            SpinKitChasingDots(
              color: Colors.redAccent,
              size: 90.0,
            )




          ],
        ),
      ),
    );
  }
}
