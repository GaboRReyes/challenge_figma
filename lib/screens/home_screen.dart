import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    Center(child: Text("Home")),
    Center(child: Text("Explore")),
    Center(child: Text("Stats")),
  ];

  Widget _topContent() {
    return Align(
      alignment: Alignment.topLeft,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "Good Morning\n",
                    style: TextStyle(fontSize: 18, color: Colors.black),
                  ),
                  TextSpan(
                    text: "Gabriel Reyes",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _searchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 255, 255, 255),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          Icon(Icons.search, color: const Color.fromARGB(255, 193, 193, 193)),
          SizedBox(width: 10),
          Text(
            "Search",
            style: TextStyle(
              color: const Color.fromARGB(255, 193, 193, 193),
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _workoutCard({
    required String image,
    required String title,
    required String kcal,
    required String time,
  }) {
    return Container(
      width: 260,
      margin: const EdgeInsets.only(right: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
      ),
      child: Stack(
        children: [
          /// Oscurecer imagen
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.black.withOpacity(0.3),
            ),
          ),

          /// Contenido
          Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Título
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Spacer(),

                /// Chips
                Row(
                  children: [
                    _infoChip(Icons.local_fire_department, kcal),
                    const SizedBox(width: 10),
                    _infoChip(Icons.access_time, time),
                  ],
                ),
              ],
            ),
          ),

          /// Botón play
          Positioned(
            right: 15,
            bottom: 20,
            child: Container(
              width: 45,
              height: 45,
              decoration: const BoxDecoration(
                color: Color(0xFFB4F000),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.play_arrow, color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        // ignore: deprecated_member_use
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, size: 14, color: Colors.black),
          const SizedBox(width: 5),
          Text(text, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _popularWorkouts() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Popular Workouts\n",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        SizedBox(
          height: 180,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _workoutCard(
                image: "assets/workout1.jpeg",
                title: "Lower Body\nTraining",
                kcal: "500 Kcal",
                time: "50 Min",
              ),
              _workoutCard(
                image: "assets/workout2.jpeg",
                title: "Hand\nTraining",
                kcal: "600 Kcal",
                time: "40 Min",
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _todayPlanCard({
    required String image,
    required String title,
    required String subtitle,
    required String level,
    required double progress,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          /// Contenido principal
          Row(
            children: [
              /// Imagen
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.asset(
                  image,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(width: 15),

              /// Texto y barra
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 5),

                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      subtitle,
                      style: const TextStyle(color: Colors.grey, fontSize: 13),
                    ),

                    const SizedBox(height: 10),

                    /// Barra de progreso
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 8,
                        backgroundColor: Colors.grey.shade200,
                        valueColor: const AlwaysStoppedAnimation(
                          Color(0xFFB4F000),
                        ),
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      "${(progress * 100).toInt()}%",
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          /// Nivel (Beginner / Intermediate)
          Positioned(
            top: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.black87,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                level,
                style: const TextStyle(color: Colors.white, fontSize: 11),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _todayPlan() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Today's Plan\n",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        _todayPlanCard(
          image: "assets/pushup.jpg",
          title: "Push Up",
          subtitle: "100 Push up a day",
          level: "Intermediate",
          progress: 0.45,
        ),

        _todayPlanCard(
          image: "assets/situp.jpg",
          title: "Sit Up",
          subtitle: "20 Sit up a day",
          level: "Beginner",
          progress: 0.75,
        ),

        _todayPlanCard(
          image: "assets/knee.webp",
          title: "Knee Push Up",
          subtitle: "15 Reps",
          level: "Beginner",
          progress: 0.30,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F1F1),

      body: _selectedIndex == 0
          ? SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _topContent(),
                    _searchBar(),
                    _popularWorkouts(),
                    const SizedBox(height: 20),
                    _todayPlan(),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            )
          : _pages[_selectedIndex],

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
              if (index == 0) return;

              if (index == 1) {
                Navigator.pushNamed(context, "/explore");
              }

              if (index == 2) {
                Navigator.pushNamed(context, "/stats");
              }
            },
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
              BottomNavigationBarItem(icon: Icon(Icons.explore), label: ""),
              BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: ""),
            ],
          ),
        ),
      ),
    );
  }
}
