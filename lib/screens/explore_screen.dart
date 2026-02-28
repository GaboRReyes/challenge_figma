import 'package:flutter/material.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  int _selectedIndex = 1;

  Widget _heroCard() {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        image: const DecorationImage(
          image: AssetImage("assets/workout1.jpeg"),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          color: Colors.black.withOpacity(0.4),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "Best Quarantine\nWorkout",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            Spacer(),
            Text(
              "See more >",
              style: TextStyle(
                color: Color(0xFFB4F000),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bestForYou() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Best for you",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 15),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
          childAspectRatio: 1.8,
          children: const [
            _MiniCard(
              title: "Belly fat burner",
              image: "assets/pushup.jpg",
              ),
            _MiniCard(
              title: "Lose Fat",
              image: "assets/situp.jpg",
              ),
            _MiniCard(
              title: "Plank",
              image: "assets/plank.webp",
              ),
            _MiniCard(
              title: "Build Wider",
              image: "assets/build.png",
              ),
          ],
        ),
      ],
    );
  }

  Widget _challengeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Challenge",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 15),
        Row(
          children: const [
            Expanded(
              child: _ChallengeCard(
                title: "Plank\nChallenge",
                color: Color(0xFFB4F000),
              ),
            ),
            SizedBox(width: 15),
            Expanded(
              child: _ChallengeCard(
                title: "Sprint\nChallenge",
                textColor: Colors.white,
                color: Color(0xFF1C2A30),
              ),
            ),
            SizedBox(width: 15),
            Expanded(
              child: _ChallengeCard(
                title: "Squat\nChallenge",
                color: Color(0xFFEAEAEA),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _fastWarmup() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Fast Warmup",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 15),
        _warmupCard(
          image: "assets/workout1.jpeg",
          title: "Leg exercises",
          time: "10 min",
          level: "Beginner",
        ),
        const SizedBox(height: 15),
        _warmupCard(
          image: "assets/workout2.jpeg",
          title: "Backward lunge",
          time: "5 min",
          level: "Beginner",
        ),
      ],
    );
  }

  Widget _warmupCard({
    required String image,
    required String title,
    required String time,
    required String level,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.asset(image, width: 70, height: 70, fit: BoxFit.cover),
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                "$time  •  $level",
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
  backgroundColor: const Color(0xFFF1F1F1),

  body: SafeArea(
    child: SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _heroCard(),
          const SizedBox(height: 25),
          _bestForYou(),
          const SizedBox(height: 25),
          _challengeSection(),
          const SizedBox(height: 25),
          _fastWarmup(),
          const SizedBox(height: 100),
        ],
      ),
    ),
  ),

  bottomNavigationBar: Padding(
    padding: const EdgeInsets.all(20),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: BottomNavigationBar(
        backgroundColor: const Color(0xFF0F1C22),
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFFB4F000),
        unselectedItemColor: Colors.white,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushNamed(context, "/home");
          }

          if (index == 1) {
            // Ya estás en Explore
          }

          if (index == 2) {
            Navigator.pushNamed(context, "/stats");
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: "",
          ),
        ],
      ),
    ),
  ),
);
  }
}

class _MiniCard extends StatelessWidget {
  final String title;
  final String image;

  const _MiniCard({
    required this.title,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                image,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const Text(
            "10 min  •  Beginner",
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

class _ChallengeCard extends StatelessWidget {
  final String title;
  final Color color;
  final Color textColor;

  const _ChallengeCard({
    required this.title,
    required this.color,
    this.textColor = Colors.black,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 110,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Align(
        alignment: Alignment.bottomLeft,
        child: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
      ),
    );
  }
}
