import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import '../../providers/user_provider.dart';
import '../../models/user_model.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  List<Map<String, dynamic>> _leaderboardData = [];
  bool _isLoading = true;
  String _selectedFilter = 'All Time';

  @override
  void initState() {
    super.initState();
    _loadLeaderboard();
  }

  Future<void> _loadLeaderboard() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final snapshot = await _firestore
          .collection('users')
          .orderBy('totalXP', descending: true)
          .limit(20)
          .get();

      final data = snapshot.docs.map((doc) {
        final userData = doc.data();
        return {
          'id': doc.id,
          'name': userData['fullName'] ?? 'Anonymous',
          'xp': userData['totalXP'] ?? 0,
          'level': userData['level'] ?? 'Beginner',
          'avatar': userData['avatar'] ?? '',
          'streak': userData['streak'] ?? 0,
        };
      }).toList();

      setState(() {
        _leaderboardData = data;
        _isLoading = false;
      });
    } catch (e) {
      print('Error loading leaderboard: $e');
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = context.watch<UserProvider>().user;
    final currentUserId = currentUser?.uid;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Leaderboard",
          style: TextStyle(
            color: Color(0xFFFF8C42),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              setState(() {
                _selectedFilter = value;
              });
              _loadLeaderboard();
            },
            itemBuilder: (BuildContext context) {
              return ['All Time', 'Weekly', 'Monthly', 'Friends'].map((
                String choice,
              ) {
                return PopupMenuItem<String>(
                  value: choice,
                  child: Text(choice),
                );
              }).toList();
            },
            icon: const Icon(Icons.filter_list, color: Color(0xFFFF8C42)),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFFFF8C42)),
            )
          : SingleChildScrollView(
              child: Column(
                children: [
                  // Top 3 Winners
                  Container(
                    padding: const EdgeInsets.all(20),
                    color: const Color(0xFFF8F9FA),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        // 2nd Place
                        _buildTopUser(
                          _leaderboardData.length > 1
                              ? _leaderboardData[1]
                              : null,
                          rank: 2,
                          isCurrentUser: _leaderboardData.length > 1
                              ? _leaderboardData[1]['id'] == currentUserId
                              : false,
                        ),
                        // 1st Place
                        _buildTopUser(
                          _leaderboardData.isNotEmpty
                              ? _leaderboardData[0]
                              : null,
                          rank: 1,
                          isCurrentUser: _leaderboardData.isNotEmpty
                              ? _leaderboardData[0]['id'] == currentUserId
                              : false,
                        ),
                        // 3rd Place
                        _buildTopUser(
                          _leaderboardData.length > 2
                              ? _leaderboardData[2]
                              : null,
                          rank: 3,
                          isCurrentUser: _leaderboardData.length > 2
                              ? _leaderboardData[2]['id'] == currentUserId
                              : false,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Current User Rank (if not in top 3)
                  if (currentUserId != null)
                    _buildCurrentUserCard(currentUserId, currentUser),

                  const SizedBox(height: 20),

                  // Leaderboard List
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        const Row(
                          children: [
                            Text(
                              "Rankings",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF2D2D2D),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 15),
                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: _leaderboardData.length,
                          itemBuilder: (context, index) {
                            final user = _leaderboardData[index];
                            final isCurrentUser = user['id'] == currentUserId;

                            // Skip top 3 in list (already shown above)
                            if (index < 3) return const SizedBox.shrink();

                            return _buildLeaderboardItem(
                              user,
                              index + 1,
                              isCurrentUser: isCurrentUser,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildTopUser(
    Map<String, dynamic>? user, {
    required int rank,
    bool isCurrentUser = false,
  }) {
    if (user == null) {
      return Column(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: Colors.grey[200],
            child: const Icon(Icons.person, size: 40, color: Colors.grey),
          ),
          const SizedBox(height: 10),
          const Text(
            "---",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
          ),
          const SizedBox(height: 5),
          const Text(
            "--- PTS",
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      );
    }

    Color crownColor;
    switch (rank) {
      case 1:
        crownColor = Colors.yellow;
        break;
      case 2:
        crownColor = Colors.grey;
        break;
      case 3:
        crownColor = Colors.orange;
        break;
      default:
        crownColor = Colors.grey;
    }

    return Column(
      children: [
        Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isCurrentUser
                      ? const Color(0xFFFF8C42)
                      : crownColor.withValues(alpha: 0.5),
                  width: 3,
                ),
              ),
              child: CircleAvatar(
                radius: 40,
                backgroundColor: isCurrentUser
                    ? const Color(0xFFFF8C42).withValues(alpha: 0.1)
                    : crownColor.withValues(alpha: 0.1),
                child:
                    user['avatar'] != null &&
                        user['avatar'].toString().isNotEmpty
                    ? CircleAvatar(
                        radius: 38,
                        backgroundImage: NetworkImage(user['avatar']),
                      )
                    : Text(
                        user['name'].toString().substring(0, 1).toUpperCase(),
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2D2D2D),
                        ),
                      ),
              ),
            ),
            if (rank == 1)
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(5),
                  decoration: const BoxDecoration(
                    color: Colors.yellow,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.emoji_events,
                    size: 20,
                    color: Colors.black,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          user['name'],
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isCurrentUser
                ? const Color(0xFFFF8C42)
                : const Color(0xFF2D2D2D),
          ),
        ),
        const SizedBox(height: 5),
        Text(
          "${user['xp']} PTS",
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
        if (rank == 1)
          Container(
            margin: const EdgeInsets.only(top: 5),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
              color: Colors.yellow.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Text(
              "TOP LEARNER",
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: Colors.orange,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildCurrentUserCard(String currentUserId, UserModel? currentUser) {
    final userIndex = _leaderboardData.indexWhere(
      (user) => user['id'] == currentUserId,
    );
    final rank = userIndex >= 0 ? userIndex + 1 : _leaderboardData.length + 1;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBF8),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: const Color(0xFFFF8C42).withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          // Rank
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFFF8C42),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(
                rank.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ),
          const SizedBox(width: 15),
          // Avatar
          CircleAvatar(
            radius: 20,
            backgroundColor: const Color(0xFFFF8C42).withValues(alpha: 0.1),
            child: Text(
              currentUser?.fullName.substring(0, 1).toUpperCase() ?? 'Y',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFFFF8C42),
              ),
            ),
          ),
          const SizedBox(width: 15),
          // User Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  currentUser?.fullName ?? 'You',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  currentUser?.level ?? 'Beginner',
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          // XP and Streak
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                "${currentUser?.totalXP ?? 0} PTS",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Color(0xFFFF8C42),
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(
                    Icons.local_fire_department,
                    size: 12,
                    color: Colors.orange,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    "${currentUser?.streak ?? 0} days",
                    style: const TextStyle(fontSize: 12, color: Colors.orange),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLeaderboardItem(
    Map<String, dynamic> user,
    int rank, {
    bool isCurrentUser = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: isCurrentUser ? const Color(0xFFFFFBF8) : Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isCurrentUser
              ? const Color(0xFFFF8C42).withValues(alpha: 0.3)
              : Colors.grey[200]!,
          width: isCurrentUser ? 2 : 1,
        ),
      ),
      child: Row(
        children: [
          // Rank
          Container(
            width: 30,
            alignment: Alignment.center,
            child: Text(
              rank.toString(),
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: rank <= 3 ? const Color(0xFFFF8C42) : Colors.grey[600],
              ),
            ),
          ),
          const SizedBox(width: 15),
          // Avatar
          CircleAvatar(
            radius: 20,
            backgroundColor: Colors.grey[200],
            child:
                user['avatar'] != null && user['avatar'].toString().isNotEmpty
                ? CircleAvatar(
                    radius: 18,
                    backgroundImage: NetworkImage(user['avatar']),
                  )
                : Text(
                    user['name'].toString().substring(0, 1).toUpperCase(),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D2D2D),
                    ),
                  ),
          ),
          const SizedBox(width: 15),
          // User Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user['name'],
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: isCurrentUser
                        ? const Color(0xFFFF8C42)
                        : const Color(0xFF2D2D2D),
                  ),
                ),
                Text(
                  user['level'],
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          // XP and Streak
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                "${user['xp']} PTS",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              if (user['streak'] > 0)
                Row(
                  children: [
                    const Icon(
                      Icons.local_fire_department,
                      size: 12,
                      color: Colors.orange,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      "${user['streak']}",
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.orange,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }
}
