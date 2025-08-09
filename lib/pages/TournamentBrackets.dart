import 'package:flutter/material.dart';
import 'dart:math';

class BracketPage extends StatefulWidget {
  const BracketPage({super.key});

  @override
  State<BracketPage> createState() => _BracketPageState();
}

class Match {
  String? team1;
  String? team2;
  String? winner;

  Match({this.team1, this.team2, this.winner});
}

class _BracketPageState extends State<BracketPage> {
  final _formKey = GlobalKey<FormState>();
  final List<TextEditingController> teamControllers = [];
  List<List<Match>> rounds = [];

  int teamCount = 8;

  void initTeamControllers() {
    for (var c in teamControllers) {
      c.dispose();
    }
    teamControllers.clear();

    for (int i = 0; i < teamCount; i++) {
      teamControllers.add(TextEditingController());
    }
  }

  @override
  void initState() {
    super.initState();
    initTeamControllers();
  }

  @override
  void dispose() {
    for (var c in teamControllers) {
      c.dispose();
    }
    super.dispose();
  }

  void generateInitialMatches() {
    final teams = teamControllers
        .map((c) => c.text.trim())
        .where((t) => t.isNotEmpty)
        .toList();

    if (teams.length != teamCount) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please enter exactly $teamCount teams')),
      );
      return;
    }

    final uniqueTeams = teams.toSet();
    if (uniqueTeams.length != teams.length) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Team names must be unique')),
      );
      return;
    }

    teams.shuffle(Random());

    List<Match> firstRound = [];
    for (int i = 0; i < teams.length; i += 2) {
      firstRound.add(Match(team1: teams[i], team2: teams[i + 1]));
    }

    setState(() {
      rounds = [firstRound];
    });
  }

  void selectWinner(int roundIndex, int matchIndex, String winner) {
    if (roundIndex == rounds.length - 1 &&
        rounds[roundIndex].length == 1 &&
        rounds[roundIndex][0].winner != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Final winner is already declared.')),
      );
      return;
    }

    setState(() {
      rounds[roundIndex][matchIndex].winner = winner;

      if (rounds.length > roundIndex + 1) {
        rounds.removeRange(roundIndex + 1, rounds.length);
      }

      bool roundComplete =
          rounds[roundIndex].every((match) => match.winner != null);

      if (roundComplete) {
        if (rounds[roundIndex].length == 1) {
          final finalWinner = rounds[roundIndex][0].winner;
          if (finalWinner != null) {
            showDialog(
              context: context,
              builder: (_) => AlertDialog(
                backgroundColor: const Color(0xFF1B1E2F),
                title: const Text("🏆 Tournament Winner",
                    style: TextStyle(color: Colors.white)),
                content: Text(
                  '$finalWinner is the champion!',
                  style: const TextStyle(color: Colors.white70),
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      setState(() {
                        rounds.clear();
                        initTeamControllers();
                      });
                    },
                    child: const Text("Start New Tournament",
                        style: TextStyle(color: Colors.cyan)),
                  ),
                ],
              ),
            );
          }
          return;
        }

        List<Match> nextRound = [];
        for (int i = 0; i < rounds[roundIndex].length; i += 2) {
          if (i + 1 < rounds[roundIndex].length) {
            String? t1 = rounds[roundIndex][i].winner;
            String? t2 = rounds[roundIndex][i + 1].winner;
            nextRound.add(Match(team1: t1, team2: t2));
          } else {
            nextRound.add(
                Match(team1: rounds[roundIndex][i].winner, team2: null));
          }
        }
        rounds.add(nextRound);
      }
    });
  }

  Widget buildMatchCard(Match match, int roundIndex, int matchIndex) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white24),
      ),
      child: Column(
        children: [
          buildTeamButton(match.team1, match, roundIndex, matchIndex),
          const SizedBox(height: 8),
          if (match.team2 != null)
            buildTeamButton(match.team2, match, roundIndex, matchIndex),
        ],
      ),
    );
  }

  Widget buildTeamButton(
      String? team, Match match, int roundIndex, int matchIndex) {
    final isWinner = team != null && match.winner == team;
    double width = MediaQuery.of(context).size.width * 0.7;
    return Container(
      width: width,
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ElevatedButton(
        onPressed:
            team == null ? null : () => selectWinner(roundIndex, matchIndex, team),
        style: ElevatedButton.styleFrom(
          backgroundColor: isWinner ? Colors.cyan : const Color(0xFF232B3A),
          foregroundColor: Colors.white,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Row(
          children: [
            const Icon(Icons.shield, size: 18),
            const SizedBox(width: 8),
            Expanded(child: Text(team ?? '')),
            if (isWinner) const Icon(Icons.check_circle, color: Colors.white),
          ],
        ),
      ),
    );
  }

  Widget buildRounds() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(rounds.length, (roundIndex) {
          final matches = rounds[roundIndex];
          return Padding(
            padding: const EdgeInsets.all(12),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Text(
                    'Round ${roundIndex + 1}',
                    style: const TextStyle(
                        color: Colors.cyan,
                        fontWeight: FontWeight.bold,
                        fontSize: 18),
                  ),
                  const SizedBox(height: 12),
                  ...matches.asMap().entries.map((entry) {
                    final match = entry.value;
                    final matchIndex = entry.key;
                    return buildMatchCard(match, roundIndex, matchIndex);
                  }).toList()
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget buildTeamInputForm() {
    return SingleChildScrollView(
      child: Column(
        children: [
          Row(
            children: [
              const Text('Number of Teams:',
                  style: TextStyle(color: Colors.white)),
              const SizedBox(width: 12),
              DropdownButton<int>(
                dropdownColor: const Color(0xFF232B3A),
                value: teamCount,
                items: [4, 8, 16]
                    .map((n) => DropdownMenuItem(
                        value: n,
                        child: Text(n.toString(),
                            style: const TextStyle(color: Colors.white))))
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      teamCount = value;
                      initTeamControllers();
                      rounds.clear();
                    });
                  }
                },
              ),
            ],
          ),
          const SizedBox(height: 12),
          Form(
            key: _formKey,
            child: Column(
              children: List.generate(teamCount, (index) {
                if (index >= teamControllers.length) {
                  return const SizedBox.shrink();
                }
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: TextFormField(
                    controller: teamControllers[index],
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: 'Team ${index + 1}',
                      labelStyle: const TextStyle(color: Colors.white70),
                      filled: true,
                      fillColor: const Color(0xFF232B3A),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.cyan,
              ),
              onPressed: generateInitialMatches,
              icon: const Icon(Icons.sports_esports),
              label: const Text('Start Tournament'),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0E1A2B), Color(0xFF1B1E2F)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          children: [
            AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              title: const Text('Tournament Bracket',
                  style: TextStyle(color: Colors.white)),
              centerTitle: true,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: rounds.isEmpty ? buildTeamInputForm() : buildRounds(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
