import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("Blood Requests"),
          elevation: 1,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: .bold,
            color: Colors.black,
          ),
        ),
        body: Container(
          margin: EdgeInsets.all(16),
          child: Column(
            spacing: 10,
            children: [Card(), Card()]),
        ),
      ),
    );
  }
}

class Card extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      padding: EdgeInsets.all(16),
      height: 180,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        border: Border(
          left: BorderSide(color: Colors.red, width: 5),
          // top: BorderSide(color: Colors.white, width: 5),
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              // Urgent Tag
              Container(
                padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                decoration: BoxDecoration(
                  color: Colors.red.withAlpha(60),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  "URGENT",
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: .w800,
                    color: Colors.red,
                  ),
                ),
              ),
              // Unit with number
              Row(
                crossAxisAlignment: .center,
                mainAxisAlignment: .center,
                children: [
                  Icon(Icons.water_drop_rounded, color: Colors.red, size: 14),
                  SizedBox(width: 4),
                  Text(
                    "3 Units",

                    style: TextStyle(fontSize: 12, fontWeight: .bold),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 10),
          Text(
            "O- Blood Need",
            style: TextStyle(
              fontSize: 18,
              fontWeight: .w800,
              color: const Color(0xff0A2240),
            ),
          ),
          SizedBox(height: 6),
          Row(
            children: [
              const Icon(
                Icons.location_on_outlined,
                color: Colors.grey,
                size: 20,
              ),

              SizedBox(width: 6),

              Expanded(
                child: Text(
                  "Khulna City Medical College Hospital, KDA Avenue",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          Spacer(),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xff062A68),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(
                "View Details",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
