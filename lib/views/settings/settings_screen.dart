import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/auth_service.dart';
import '../../providers/user_provider.dart'; 
import '../auth/onboarding_screen.dart'; 

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Settings",
          style: TextStyle(
            color: Color(0xFFFF8C42),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFFFF8C42)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Account Section
            _buildSettingsSection("Account", [
              _buildSettingsItem(
                "Profile Information",
                Icons.person_outline,
                () {
                  // Navigate to profile edit screen
                },
              ),
              _buildSettingsItem("Change Password", Icons.lock_outline, () {
                // Navigate to change password screen
              }),
              _buildSettingsItem(
                "Learning Preferences",
                Icons.settings_outlined,
                () {
                  // Navigate to preferences screen
                },
              ),
              _buildSettingsItem("Connected Accounts", Icons.link_outlined, () {
                // Navigate to connected accounts
              }),
            ]),
            const SizedBox(height: 20),

            // Notifications Section
            _buildSettingsSection("Notifications", [
              _buildSettingsItemWithSwitch(
                "Lesson Reminders",
                Icons.notifications_outlined,
                true,
                (value) {
                  // Handle notification toggle
                },
              ),
              _buildSettingsItemWithSwitch(
                "Daily Goals",
                Icons.flag_outlined,
                true,
                (value) {
                  // Handle daily goals toggle
                },
              ),
              _buildSettingsItemWithSwitch(
                "Achievement Alerts",
                Icons.emoji_events_outlined,
                true,
                (value) {
                  // Handle achievement alerts toggle
                },
              ),
              _buildSettingsItemWithSwitch(
                "Study Tips",
                Icons.lightbulb_outline,
                false,
                (value) {
                  // Handle study tips toggle
                },
              ),
            ]),
            const SizedBox(height: 20),

            // Privacy & Security Section
            _buildSettingsSection("Privacy & Security", [
              _buildSettingsItem(
                "Privacy Policy",
                Icons.privacy_tip_outlined,
                () {
                  // Navigate to privacy policy
                },
              ),
              _buildSettingsItem("Data Usage", Icons.data_usage_outlined, () {
                // Navigate to data usage
              }),
              _buildSettingsItem(
                "Account Security",
                Icons.security_outlined,
                () {
                  // Navigate to security settings
                },
              ),
              _buildSettingsItem("Delete Account", Icons.delete_outline, () {
                // Show delete account dialog
                _showDeleteAccountDialog(context);
              }, isDestructive: true),
            ]),
            const SizedBox(height: 20),

            // Support Section
            _buildSettingsSection("Help & Support", [
              _buildSettingsItem("Help Center", Icons.help_outline, () {
                // Navigate to help center
              }),
              _buildSettingsItem("Contact Us", Icons.email_outlined, () {
                // Navigate to contact form
              }),
              _buildSettingsItem(
                "Report a Problem",
                Icons.report_problem_outlined,
                () {
                  // Navigate to report problem
                },
              ),
              _buildSettingsItem("FAQ", Icons.question_answer_outlined, () {
                // Navigate to FAQ
              }),
            ]),
            const SizedBox(height: 20),

            // Legal Section
            _buildSettingsSection("Legal", [
              _buildSettingsItem(
                "Terms of Service",
                Icons.description_outlined,
                () {
                  // Navigate to terms of service
                },
              ),
              _buildSettingsItem(
                "Privacy Policy",
                Icons.privacy_tip_outlined,
                () {
                  // Navigate to privacy policy
                },
              ),
              _buildSettingsItem(
                "Community Guidelines",
                Icons.groups_outlined,
                () {
                  // Navigate to community guidelines
                },
              ),
              _buildSettingsItem(
                "Open Source Licenses",
                Icons.code_outlined,
                () {
                  // Navigate to licenses
                },
              ),
            ]),
            const SizedBox(height: 30),

            // App Info
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const Text(
                    "Lingofy v1.0.0",
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "Build 2024.12.01",
                    style: TextStyle(color: Colors.grey[600], fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Log Out Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFFBF8),
                    foregroundColor: const Color(0xFFFF5722),
                    side: const BorderSide(color: Color(0xFFFF5722)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    _showLogoutDialog(context);
                  },
                  child: const Text(
                    "Log Out",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsSection(String title, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF2D2D2D),
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withValues(alpha: 0.1),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(children: items),
        ),
      ],
    );
  }

  Widget _buildSettingsItem(
    String title,
    IconData icon,
    VoidCallback onTap, {
    bool isDestructive = false,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isDestructive
              ? Colors.red.withValues(alpha: 0.1)
              : const Color(0xFFFF8C42).withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          icon,
          color: isDestructive ? Colors.red : const Color(0xFFFF8C42),
          size: 22,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          color: isDestructive ? Colors.red : const Color(0xFF2D2D2D),
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
      onTap: onTap,
    );
  }

  Widget _buildSettingsItemWithSwitch(
    String title,
    IconData icon,
    bool value,
    Function(bool) onChanged,
  ) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFFFF8C42).withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: const Color(0xFFFF8C42), size: 22),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          color: Color(0xFF2D2D2D),
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: const Color(0xFFFF8C42),
        activeTrackColor: const Color(0xFFFF8C42).withValues(alpha: 0.5),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text(
            "Log Out",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF2D2D2D),
            ),
          ),
          content: const Text(
            "Are you sure you want to log out? You'll need to sign in again to access your learning progress.",
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
            ),
            TextButton(
              onPressed: () async {
                // 1. Close the dialog
                Navigator.pop(context);

                // 2. Clear local state and sign out
                final authService = Provider.of<AuthService>(
                  context,
                  listen: false,
                );
                final userProvider = Provider.of<UserProvider>(
                  context,
                  listen: false,
                );

                await authService.signOut();
                userProvider.clearUserData(); // Resets local user state

                // 3. Navigate to the Onboarding/Welcome Screen and clear the stack
                if (context.mounted) {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const OnboardingScreen(),
                    ),
                    (route) => false,
                  );
                }
              },
              child: const Text(
                "Log Out",
                style: TextStyle(
                  color: Color(0xFFFF5722),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showDeleteAccountDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text(
            "Delete Account",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red),
          ),
          content: const Text(
            "This action cannot be undone. All your data, progress, and achievements will be permanently deleted.",
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                // Implement account deletion logic here
              },
              child: const Text(
                "Delete Account",
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
