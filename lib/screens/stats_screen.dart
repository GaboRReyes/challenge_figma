import 'package:flutter/material.dart';

class StatsScreen extends StatefulWidget {
  const StatsScreen({super.key});

  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> {
  int _selectedIndex = 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ACTIVITY + DATE
              const Text(
                "Activity",
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 10),

              const Text(
                "February 2026",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 15),

              // DAYS ROW
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  _DayCard(day: "S", date: "10"),
                  _DayCard(day: "M", date: "11"),
                  _DayCard(day: "T", date: "18", selected: true),
                  _DayCard(day: "W", date: "13"),
                  _DayCard(day: "T", date: "14"),
                  _DayCard(day: "F", date: "15"),
                  _DayCard(day: "S", date: "17"),
                ],
              ),

              const SizedBox(height: 25),

              const Text(
                "Today Report",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 15),

              // CALORIES + CYCLING
              Row(
                children: [
                  Expanded(
                    child: Column(
                      children: const [
                        _CaloriesCard(),
                        SizedBox(height: 15),
                        _TrainingTimeCard(),
                      ],
                    ),
                  ),
                  const SizedBox(width: 15),
                  const Expanded(child: _CyclingCard()),
                ],
              ),

              const SizedBox(height: 20),

              //HEART RATE + STEPS
              Row(
                children: const [
                  Expanded(child: _HeartRateCard()),
                  SizedBox(width: 15),
                  Expanded(child: _StepsCard()),
                ],
              ),

              const SizedBox(height: 20),

              //SLEEP + WATER
              Row(
                children: const [
                  Expanded(child: _SleepCard()),
                  SizedBox(width: 15),
                  Expanded(child: _WaterCard()),
                ],
              ),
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
              if (index == _selectedIndex) return;

              if (index == 0) {
                Navigator.pushNamed(context, "/home");
              }

              if (index == 1) {
                Navigator.pushNamed(context, "/explore");
              }

              if (index == 2) {
                Navigator.pushNamed(context, "/stats");
              }

              setState(() {
                _selectedIndex = index;
              });
            },
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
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

class _DayCard extends StatelessWidget {
  final String day;
  final String date;
  final bool selected;

  const _DayCard({
    required this.day,
    required this.date,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: selected ? Colors.black87 : Colors.limeAccent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            day,
            style: TextStyle(color: selected ? Colors.white : Colors.black),
          ),
          Text(
            date,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: selected ? Colors.white : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}

class _CaloriesCard extends StatelessWidget {
  const _CaloriesCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Active calories", style: TextStyle(color: Colors.grey)),
          SizedBox(height: 8),
          Text(
            "645 Cal",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

class _TrainingTimeCard extends StatelessWidget {
  const _TrainingTimeCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 180, 132, 252),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: const [
          Text("Training time"),
          Spacer(),
          CircularProgressIndicator(value: 0.8, strokeWidth: 8),
          SizedBox(height: 10),
          Text("80%"),
        ],
      ),
    );
  }
}

class _CyclingCard extends StatelessWidget {
  const _CyclingCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 230,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.directions_bike, color: Colors.white),
              SizedBox(width: 8),
              Text(
                "Cycling",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ],
          ),
          SizedBox(height: 20),
          Expanded(
            child: SizedBox(
              height: 60,
              width: 200,
              child: Image.asset("assets/bike.jpg", fit: BoxFit.cover),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeartRateCard extends StatelessWidget {
  const _HeartRateCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 252, 132, 132),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Heart Rate"),
          SizedBox(height: 20),

          SizedBox(
            height: 60,
            width: 200,
            child: Image.asset("assets/heart_rate.jpg", fit: BoxFit.cover),
          ),
          SizedBox(height: 10),
          Text("79 Bpm"),
        ],
      ),
    );
  }
}

class _StepsCard extends StatelessWidget {
  const _StepsCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 250, 252, 132),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Steps"),
          SizedBox(height: 10),
          Text("999/2000"),
          SizedBox(height: 10),
          LinearProgressIndicator(value: 0.5),
        ],
      ),
    );
  }
}

class _SleepCard extends StatelessWidget {
  const _SleepCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 230, 137, 249),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Sleep"),
          Spacer(),
          SizedBox(
            height: 60,
            width: 200,
            child: Image.asset("assets/slept.jpg", fit: BoxFit.cover),
          ),
        ],
      ),
    );
  }
}

class _WaterCard extends StatelessWidget {
  const _WaterCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 132, 174, 252),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [Text("Water"), Spacer(), Text("6/8 Cups")],
      ),
    );
  }
}

BoxDecoration _cardDecoration() {
  return BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: Colors.grey.withOpacity(0.1),
        blurRadius: 10,
        offset: const Offset(0, 5),
      ),
    ],
  );
}
