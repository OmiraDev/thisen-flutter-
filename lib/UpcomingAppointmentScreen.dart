import 'package:flutter/material.dart';
import 'completed_appointment.dart'; // Import to navigate to completed

// Constants
const Color kPrimaryGreen = Color(0xFF4CAF50);
const Color kButtonBlue = Color(0xFF5FABE7);
const Color kCardBgColor = Color(0xFFF5F5F5);

class UpcomingAppointmentScreen extends StatelessWidget {
  const UpcomingAppointmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Appointments"),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        titleTextStyle: const TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
      ),
      body: Column(
        children: [
          // --- Green Tab Section ---
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 12),
            color: kPrimaryGreen,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // "Today" Button (Clickable - Goes Back)
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text("Today", style: TextStyle(color: Colors.black54, fontWeight: FontWeight.w500)),
                  ),
                ),

                // "Upcoming" Button (Selected)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    "Upcoming",
                    style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
                  ),
                ),

                // "Completed" Button (Clickable)
                GestureDetector(
                  onTap: () {
                    // We use pushReplacement so we don't stack multiple "tabs" on top of each other
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const CompletedAppointmentScreen()),
                    );
                  },
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text("Completed", style: TextStyle(color: Colors.black54, fontWeight: FontWeight.w500)),
                  ),
                ),
              ],
            ),
          ),

          // --- List of Upcoming Appointments ---
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: const [
                Text("MAR26:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                SizedBox(height: 10),
                UpcomingCard(
                  name: "Sadaruwan Perera",
                  time: "10.30",
                  imageUrl: "https://img.freepik.com/free-photo/portrait-smiling-handsome-male-doctor-man_171337-5055.jpg?w=100",
                ),
                SizedBox(height: 20),
                Text("MAR27:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                SizedBox(height: 10),
                UpcomingCard(
                  name: "Hirun Silva",
                  time: "10.30",
                  imageUrl: "https://img.freepik.com/free-photo/doctor-with-his-arms-crossed-white-background_1368-5790.jpg?w=100",
                ),
                UpcomingCard(
                  name: "Nadun",
                  time: "11.00",
                  imageUrl: "https://img.freepik.com/free-photo/medium-shot-man-wearing-white-coat_23-2148816132.jpg?w=100",
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: kPrimaryGreen,
        unselectedItemColor: Colors.black87,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: "Dashboard"),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: "Chat"),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today_outlined), label: "Appointments"),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: "Profile"),
        ],
      ),
    );
  }
}

class UpcomingCard extends StatelessWidget {
  final String time;
  final String name;
  final String imageUrl;

  const UpcomingCard({
    super.key,
    required this.time,
    required this.name,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: kCardBgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade400, width: 1),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: Colors.grey[300],
            backgroundImage: NetworkImage(imageUrl),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  name,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black87),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text(time, style: const TextStyle(fontSize: 15, color: Colors.black87)),
                    const SizedBox(width: 16),
                    const Icon(Icons.chat_bubble, color: kButtonBlue, size: 18),
                    const SizedBox(width: 4),
                    const Text("Chat", style: TextStyle(fontSize: 14, color: Colors.black87)),
                  ],
                )
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: kButtonBlue,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
            ),
            child: const Text("View", style: TextStyle(fontSize: 14)),
          ),
        ],
      ),
    );
  }
}