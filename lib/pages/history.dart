import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';  // For formatting dates

class HistoryScreen extends StatelessWidget {
  final List tasks;

  const HistoryScreen({super.key, required this.tasks});

  // Method to get yesterday's date as a formatted string
  String getYesterdayDate() {
    final DateTime now = DateTime.now();
    final DateTime yesterday = now.subtract(Duration(days: 1));
    return DateFormat('MMMM dd, yyyy').format(yesterday);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: SafeArea(
          child: Column(
            children: [
              Container(
                color: Colors.black,
                height: 100,
                width: MediaQuery.of(context).size.width,
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          Center(
                            child: CircleAvatar(
                              radius: 25,
                              backgroundColor: Colors.lightGreenAccent,
                            ),
                          ),
                          Center(
                            child: IconButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              icon: Icon(
                                Icons.arrow_back_ios_new_rounded,
                                size: 30,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        width: 70,
                      ),
                      Center(
                        child: Text(
                          "History",
                          style: GoogleFonts.poppins(
                              color: Colors.lightGreenAccent,
                              fontSize: 30,
                              fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: GestureDetector(
                  onTap: () {
                    // When the card is tapped, show the tasks in an alert box
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: Text("ToDo list of ${getYesterdayDate()}",style: TextStyle(fontSize: 14),),
                          content: Container(
                            width: double.maxFinite,
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: tasks.length,
                              itemBuilder: (context, index) {
                                return ListTile(
                                  title: Text(
                                    tasks[index][0],
                                    style: GoogleFonts.poppins(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                      color: tasks[index][1]
                                          ? Colors.green
                                          : Colors.red,
                                    ),
                                  ),
                                  trailing: Icon(
                                    tasks[index][1]
                                        ? Icons.check
                                        : Icons.close,
                                    color: tasks[index][1]
                                        ? Colors.green
                                        : Colors.red,
                                  ),
                                );
                              },
                            ),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: Text("Close"),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: Card(
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "ToDo list of ${getYesterdayDate()}",
                            style: GoogleFonts.poppins(
                                color: Colors.black,
                                fontSize: 18,
                                fontWeight: FontWeight.w600),
                          ),
                          Icon(
                            Icons.expand_circle_down_rounded,
                            color: Colors.black,
                            size: 40,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
