import 'package:flutter/material.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
appBar: AppBar(
  backgroundColor:Colors.amberAccent ,
  leading:Text("Hello", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),), 
  actions: [
    CircleAvatar(
      radius: 20,
      backgroundImage: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ9p_svIjwA810BURgFBTU0V6fNjiU9MRbUXQ&s"),)
  ],
),
body: Column(
  children: [
    Stack(
      children: [
        Container(
          height: 150,
          width: 500,
          color: Colors.pinkAccent,
          child: Text("Platinum member"),
          
        ),
      ],
    ),
    Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Phone", style: TextStyle(fontSize: 18)),
              Text("124854"),
            ],
          ),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Email", style: TextStyle(fontSize: 18)),
              Text("adfg@gmail.com", style: TextStyle(fontSize: 15)),
            ],
          ),
          SizedBox(height: 30),
          // Divider(height: 30),

          // Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //   children: [
          //     Text("Dark mode", style: TextStyle(fontSize: 18)),
          //     Switch(
          //       value: isSwitched,
          //       onChanged: (value) {
          //         setState(() {
          //           isSwitched = value;
          //           print(isSwitched);
          //         });
          //       },
          //       activeTrackColor: Colors.lightGreen,
          //       activeColor: Colors.green,
          //     ),
          //   ],
          // ),
          SizedBox(height: 30),
          Divider(height: 30),
          Row(
            
            children: [
              Icon(Icons.person),
              Text("Profile Details", style: TextStyle(fontSize: 18)),
            ],
          ),
          SizedBox(height: 30,),
          Divider(height: 30),
          Row(
            
            children: [
              Icon(Icons.settings),
              Text("Settings", style: TextStyle(fontSize: 18)),
            ],
          ),
          SizedBox(height: 30,),
          Divider(height: 30),
          Row(
            
            children: [
              Icon(Icons.logout),
              Text("Logout", style: TextStyle(fontSize: 18)),
            ],
          ),
           SizedBox(height: 30,),
          Divider(height: 30),
        ],
  
),
    );
  }
}