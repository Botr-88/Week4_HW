import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.grey[600],
        // body: Center(
        //   child: Padding(
        //     padding: EdgeInsets.all(16),
        //     child: Container(
        //       height: 80,
        //       decoration: BoxDecoration(
        //         color: const Color(0xFF4CAF50),
        //         borderRadius: BorderRadius.circular(20),
        //       ),

        //       child: Row(
        //         children: const [
        //           SizedBox(width: 30),
        //           Icon(Icons.public, color: Colors.white, size: 28),

        //           SizedBox(width: 20),
        //           Text(
        //             'travelling',
        //             style: TextStyle(
        //               color: Colors.white,
        //               fontSize: 24,
        //               fontWeight: FontWeight.bold,
        //             ),
        //           ),
        //         ],
        //       ),
        //     ),
        //   ),
        // ),

      body: Center(
        child: Padding(
          padding: const EdgeInsetsGeometry.symmetric(horizontal: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // reuse block
              
              HobbyCard(
                title: 'Travelling', 
                icon: Icons.public, 
                backgroundColor: const Color(0xFF4CAF50)),
                const SizedBox(height: 10),

              HobbyCard(
                title: 'Skating', 
                icon: Icons.directions_run, 
                backgroundColor: Color(0xFF546E7A),),  
            ],
          )
        ),
      )




      ),
    ),
  );
}

class HobbyCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color backgroundColor;

  const HobbyCard({
    super.key,
    required this.title,
    required this.icon,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),

      child: Row(
        children: [
          const SizedBox(width: 30),
          Icon(icon, color: Colors.white, size: 28),

          SizedBox(width: 20),
          Text(
            title,
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
