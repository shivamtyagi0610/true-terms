import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/navigation_provider.dart';
import '../providers/theme_provider.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  static void switchToTab(BuildContext context, int index) {
    context.read<NavigationProvider>().setIndex(index);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Provider.of<ThemeProvider>(context).isDarkMode;

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Your History',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'View and manage your previous document scans.',
              style: TextStyle(
                fontSize: 15,
                color: isDark ? const Color(0xFF94A3B8) : Colors.grey.shade700,
              ),
            ),
            const SizedBox(height: 28),

            _buildHistoryItem(
              title: 'Spotify Premium Terms',
              date: 'Oct 24, 2023',
              risk: 'LOW',
              riskColor: Colors.green,
              isDark: isDark,
            ),
            const SizedBox(height: 16),

            _buildHistoryItem(
              title: 'Instagram Privacy Policy',
              date: 'Oct 22, 2023',
              risk: 'HIGH',
              riskColor: Colors.red,
              isDark: isDark,
            ),
            const SizedBox(height: 16),

            _buildHistoryItem(
              title: 'ChatGPT Plus Terms',
              date: 'Oct 20, 2023',
              risk: 'MEDIUM',
              riskColor: Colors.orange,
              isDark: isDark,
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryItem({
    required String title,
    required String date,
    required String risk,
    required Color riskColor,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E293B) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: isDark
            ? Border.all(
          color: Colors.white.withOpacity(0.1),
          width: 1,
        )
            : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.3 : 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isDark
                  ? const Color(0xFF334155)
                  : const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(12),
              border: isDark
                  ? Border.all(
                color: Colors.white.withOpacity(0.1),
                width: 1,
              )
                  : null,
            ),
            child: Icon(
              Icons.description_outlined,
              size: 32,
              color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16.5,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  date,
                  style: TextStyle(
                    fontSize: 13.5,
                    color: isDark
                        ? const Color(0xFF94A3B8)
                        : Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: riskColor.withOpacity(isDark ? 0.2 : 0.15),
              borderRadius: BorderRadius.circular(30),
              border: isDark
                  ? Border.all(
                color: riskColor.withOpacity(0.4),
                width: 1,
              )
                  : null,
            ),
            child: Text(
              risk,
              style: TextStyle(
                color: riskColor,
                fontWeight: FontWeight.bold,
                fontSize: 13.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}