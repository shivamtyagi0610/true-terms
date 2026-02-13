import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/navigation_provider.dart';
import '../providers/theme_provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();

  static void switchToTab(BuildContext context, int index) {
    context.read<NavigationProvider>().setIndex(index);
  }
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Settings',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(height: 24),

            // Dark Mode + Clear History
            Container(
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1E293B) : Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  SwitchListTile(
                    secondary: Icon(
                      isDark ? Icons.dark_mode : Icons.dark_mode_outlined,
                      color: const Color(0xFF64748B),
                      size: 28,
                    ),
                    title: Text(
                      'Dark Mode',
                      style: TextStyle(
                        fontSize: 16.5,
                        fontWeight: FontWeight.w500,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    value: themeProvider.isDarkMode,
                    activeColor: const Color(0xFF14B8A6),
                    onChanged: (bool value) {
                      themeProvider.toggleTheme();
                    },
                  ),
                  Divider(
                    height: 1,
                    thickness: 1,
                    indent: 60,
                    endIndent: 16,
                    color: isDark ? const Color(0xFF334155) : Colors.grey.shade200,
                  ),
                  ListTile(
                    leading: const Icon(
                      Icons.delete_outline,
                      color: Color(0xFF64748B),
                      size: 28,
                    ),
                    title: Text(
                      'Clear History',
                      style: TextStyle(
                        fontSize: 16.5,
                        fontWeight: FontWeight.w500,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.chevron_right,
                      color: Color(0xFF94A3B8),
                    ),
                    onTap: () {
                      _showClearHistoryDialog(context);
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // ABOUT section
            const Padding(
              padding: EdgeInsets.only(left: 4),
              child: Text(
                'ABOUT',
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF64748B),
                  letterSpacing: 0.8,
                ),
              ),
            ),
            const SizedBox(height: 12),

            Container(
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1E293B) : Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(
                      Icons.info_outline,
                      color: Color(0xFF64748B),
                      size: 26,
                    ),
                    title: Text(
                      'Version',
                      style: TextStyle(
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Text(
                          '1.0.42',
                          style: TextStyle(
                            color: Color(0xFF64748B),
                            fontSize: 15,
                          ),
                        ),
                        SizedBox(width: 8),
                        Icon(Icons.chevron_right, color: Color(0xFF94A3B8)),
                      ],
                    ),
                  ),
                  Divider(
                    height: 1,
                    thickness: 1,
                    indent: 60,
                    endIndent: 16,
                    color: isDark ? const Color(0xFF334155) : Colors.grey.shade200,
                  ),
                  ListTile(
                    leading: const Icon(
                      Icons.shield_outlined,
                      color: Color(0xFF64748B),
                      size: 26,
                    ),
                    title: Text(
                      'Privacy Policy',
                      style: TextStyle(
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.chevron_right,
                      color: Color(0xFF94A3B8),
                    ),
                    onTap: () {
                      // navigate to privacy policy screen / webview
                    },
                  ),
                  Divider(
                    height: 1,
                    thickness: 1,
                    indent: 60,
                    endIndent: 16,
                    color: isDark ? const Color(0xFF334155) : Colors.grey.shade200,
                  ),
                  ListTile(
                    leading: const Icon(
                      Icons.description_outlined,
                      color: Color(0xFF64748B),
                      size: 26,
                    ),
                    title: Text(
                      'Terms of Service',
                      style: TextStyle(
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.chevron_right,
                      color: Color(0xFF94A3B8),
                    ),
                    onTap: () {
                      // navigate to terms
                    },
                  ),
                  Divider(
                    height: 1,
                    thickness: 1,
                    indent: 60,
                    endIndent: 16,
                    color: isDark ? const Color(0xFF334155) : Colors.grey.shade200,
                  ),
                  ListTile(
                    leading: const Icon(
                      Icons.help_outline,
                      color: Color(0xFF64748B),
                      size: 26,
                    ),
                    title: Text(
                      'Help & Support',
                      style: TextStyle(
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.chevron_right,
                      color: Color(0xFF94A3B8),
                    ),
                    onTap: () {
                      // navigate to help screen
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Logout Section (naya add kiya)
            Container(
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1E293B) : Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ListTile(
                leading: const Icon(
                  Icons.logout_rounded,
                  color: Colors.redAccent,
                  size: 28,
                ),
                title: const Text(
                  'Log Out',
                  style: TextStyle(
                    fontSize: 16.5,
                    fontWeight: FontWeight.w500,
                    color: Colors.redAccent,
                  ),
                ),
                trailing: const Icon(
                  Icons.chevron_right,
                  color: Color(0xFF94A3B8),
                ),
                onTap: () {
                  _showLogoutDialog(context);
                },
              ),
            ),

            const SizedBox(height: 40),

            // Footer copyright
            Center(
              child: Text(
                '© 2024 TRUST ASSISTANT AI',
                style: TextStyle(
                  fontSize: 13,
                  color: isDark ? const Color(0xFF64748B) : Colors.grey.shade600,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  void _showClearHistoryDialog(BuildContext context) {
    final isDark = Provider.of<ThemeProvider>(context, listen: false).isDarkMode;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF1E293B) : Colors.white,
        title: Text(
          'Clear History',
          style: TextStyle(color: isDark ? Colors.white : Colors.black87),
        ),
        content: Text(
          'Are you sure you want to clear all history?',
          style: TextStyle(color: isDark ? const Color(0xFFCBD5E1) : Colors.black87),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(color: isDark ? const Color(0xFF14B8A6) : const Color(0xFF64748B)),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('History cleared!'),
                  backgroundColor: isDark ? const Color(0xFF334155) : Colors.grey.shade800,
                ),
              );
              // Yahan actual history clear logic daal dena (Firestore se delete, etc.)
            },
            child: const Text('Clear', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  // Naya dialog for Logout
  void _showLogoutDialog(BuildContext context) {
    final isDark = Provider.of<ThemeProvider>(context, listen: false).isDarkMode;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF1E293B) : Colors.white,
        title: Text(
          'Log Out',
          style: TextStyle(color: isDark ? Colors.white : Colors.black87),
        ),
        content: Text(
          'Are you sure you want to log out?',
          style: TextStyle(color: isDark ? const Color(0xFFCBD5E1) : Colors.black87),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(color: isDark ? const Color(0xFF14B8A6) : const Color(0xFF64748B)),
            ),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context); // dialog band

              try {
                await FirebaseAuth.instance.signOut();
                context.read<NavigationProvider>().setIndex(0);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Logged out successfully')),
                  );
                }
              } catch (e) {
                // error handling
              }
            },
            child: const Text('Log Out', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}