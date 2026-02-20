import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // For cursive font

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  int _selectedMood = -1;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    Color color;
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),

      // Normal AppBar
      appBar: AppBar(
        backgroundColor: const Color(0xFFB3EBF2),
        elevation: 0,
        centerTitle: true,
        title: Text(
          "SereMind",
          style: GoogleFonts.allura(
            fontSize: 28,
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // Scrollable body
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              // Empty container on top
              Container(
                height: 220,
                width: double.infinity,
                color: Colors.transparent,
              ),

              // Mood Tracker Card
              buildCard(
                child: buildMoodTracker(),
                height: 170,
                color: Colors.transparent,
                borderRadius: 25,
              ),

              // Focus Session Card
              buildCard(
                child: const Text(" "),
                borderRadius: 25,
              ),

              // Today's Habits Card
              buildCard(
                child: const Text(" "),
                borderRadius: 25,
              ),

              // Suggested For You Card
              buildCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Suggested for You",
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("• ", style: TextStyle(fontSize: 16)),
                        Expanded(
                          child: Text(
                            "Try a 10-minute mindfulness meditation to boost focus.",
                            style: TextStyle(fontSize: 14),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("• ", style: TextStyle(fontSize: 14)),
                        Expanded(
                          child: Text(
                            "Drink a glass of water to stay hydrated and energized.",
                            style: TextStyle(fontSize: 14),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                height: 140,
                borderRadius: 25,
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor:  const Color(0xFF85D1DB),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart_outlined), label: 'Focus'),
          BottomNavigationBarItem(icon: Icon(Icons.stacked_line_chart_outlined), label: 'Analysis'),
          BottomNavigationBarItem(icon: Icon(Icons.timer_outlined), label: 'Habits'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Community'),
        ],
      ),
    );
  }

  // Mood Tracker with hover glow
  Widget buildMoodTracker() {
    List<String> moods = ["😄", "🙂", "😐", "😔", "😢"];
    List<String> moodNames = ["Happy", "Good", "Okay", "Sad", "Awful"];
    int _hoveredMood = -1;

    return StatefulBuilder(
      builder: (context, setInnerState) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "How are you feeling today?",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(moods.length, (index) {
                bool isSelected = _selectedMood == index;
                bool isHovered = _hoveredMood == index;

                return MouseRegion(
                  onEnter: (_) => setInnerState(() => _hoveredMood = index),
                  onExit: (_) => setInnerState(() => _hoveredMood = -1),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedMood = index;
                      });
                    },
                    child: Column(
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isSelected ? Colors.green[100] : Colors.transparent,
                            boxShadow: isHovered
                                ? [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.6),
                                spreadRadius: 6,
                                blurRadius: 12,
                              ),
                            ]
                                : [],
                          ),
                          child: Text(
                            moods[index],
                            style: TextStyle(
                              fontSize: isSelected
                                  ? (isHovered ? 42 : 36)
                                  : (isHovered ? 36 : 26),
                            ),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          moodNames[index],
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ],
        );
      },
    );
  }

  // Reusable card
  Widget buildCard({
    required Widget child,
    double height = 130,
    Color color = const Color(0xFFB6F2D1),
    double borderRadius = 15,
  }) {
    return Container(
      height: height,
      margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 10), // vertical margin added
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: Colors.black54),
      ),
      child: Center(child: child),
    );
  }
}
