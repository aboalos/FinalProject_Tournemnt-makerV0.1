import 'package:flutter/material.dart';

class ProfileMatchesScreen extends StatefulWidget {
  const ProfileMatchesScreen({super.key});

  @override
  State<ProfileMatchesScreen> createState() => _ProfileMatchesScreenState();
}

class _ProfileMatchesScreenState extends State<ProfileMatchesScreen> {
  int selectedTabIndex = 0;

  final List<String> tabs = ["Informations", "Team", "Matches"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F7F7),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile Header
            Stack(
              children: [
                Container(
                  height: 160,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage("assets/LogoImg.jpg"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
               
                Positioned(
                  top: 100,
                  left: 0,
                  right: 0,
                  child: Column(
                    children: [
                      const CircleAvatar(
                        radius: 36,
                        backgroundImage: AssetImage("assets/LogoImg.jpg"),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "Mapple",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "Player",
                        style: TextStyle(color: Colors.grey[700], fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Tab buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(
                  tabs.length,
                  (index) => GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedTabIndex = index;
                      });
                    },
                    child: _buildTabButton(tabs[index], selectedTabIndex == index),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Tab content
            if (selectedTabIndex == 0) _informationContent(),
            if (selectedTabIndex == 1) _teamContent(),
            if (selectedTabIndex == 2) _matchesContent(),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildTabButton(String text, bool selected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: selected ? const Color(0xFFCAA708) : Colors.grey[300],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: selected ? Colors.white : Colors.grey[800],
          fontSize: 14,
        ),
      ),
    );
  }

  Widget _informationContent() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "Player Information",
            style: TextStyle(
                fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
          ),
          SizedBox(height: 10),
          Text("Name: Mapple", style: TextStyle(color: Colors.black87)),
          Text("Role: Player", style: TextStyle(color: Colors.black87)),
          Text("Country: Jordan", style: TextStyle(color: Colors.black87)),
          Text("Age: 24", style: TextStyle(color: Colors.black87)),
          // Add more info as needed
        ],
      ),
    );
  }

  Widget _teamContent() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Team Information",
            style: TextStyle(
                fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
          ),
          const SizedBox(height: 10),
          _teamCard("Team Alpha", "Captain: John Doe"),
          _teamCard("Team Beta", "Captain: Jane Smith"),
          // Add more teams if needed
        ],
      ),
    );
  }

  Widget _teamCard(String teamName, String teamCaptain) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: const CircleAvatar(
          backgroundImage: AssetImage("assets/LogoImg.jpg"),
        ),
        title: Text(teamName),
        subtitle: Text(teamCaptain),
      ),
    );
  }

  Widget _matchesContent() {
    return Column(
      children: [
        _sectionTitle("Live"),
        _matchCard(
          title: "1001 Claws • Waven",
          date: "04.04.2023",
          score1: 0,
          score2: 0,
          status: "Live",
          statusColor: const Color.fromARGB(255, 176, 39, 39),
        ),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text("Recent matches",
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.bold)),
              Text("3 matches",
                  style: TextStyle(color: Colors.white54, fontSize: 14)),
            ],
          ),
        ),
        _matchCard(
          title: "Open Winter Cup • Dofus",
          date: "07.03.2023",
          score1: 2,
          score2: 1,
          status: "Victory",
          statusColor: Colors.green,
        ),
        _matchCard(
          title: "Open Winter Cup • Dofus",
          date: "06.03.2023",
          score1: 1,
          score2: 2,
          status: "Defeat",
          statusColor: Colors.red,
        ),
        _matchCard(
          title: "Open Winter Cup • Dofus",
          date: "07.03.2023",
          score1: 2,
          score2: 1,
          status: "Victory",
          statusColor: Colors.green,
        ),
      ],
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          const Icon(Icons.circle, size: 8, color: Colors.red),
          const SizedBox(width: 6),
          Text(title,
              style: const TextStyle(
                  color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _matchCard({
    required String title,
    required String date,
    required int score1,
    required int score2,
    required String status,
    required Color statusColor,
  }) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A1E),
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title + status badge
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontSize: 14)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(color: statusColor, fontSize: 12),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Scores
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _teamLogo(),
                const SizedBox(width: 8),
                Text("$score1",
                    style: const TextStyle(
                        color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(width: 4),
                const Text("vs", style: TextStyle(color: Colors.white54)),
                const SizedBox(width: 4),
                Text("$score2",
                    style: const TextStyle(
                        color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(width: 8),
                _teamLogo(),
              ],
            ),
            const SizedBox(height: 8),
            Center(
              child: Text(date, style: const TextStyle(color: Colors.white54, fontSize: 12)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _teamLogo() {
    return Container(
      width: 28,
      height: 28,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/LogoImg.jpg"),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
