import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/camera_helper.dart';
import '../utils/file_picker_helper.dart';
import '../providers/theme_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Provider.of<ThemeProvider>(context).isDarkMode;

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 1.05,
              padding: const EdgeInsets.only(bottom: 30),
              children: [
                _buildFeatureCard(
                  Icons.picture_as_pdf,
                  'Upload PDF',
                  const Color(0xFF7C3AED),
                  isDark,
                  onTap: () async {
                    await FilePickerHelper.pickSinglePdf(context);
                  },
                ),
                _buildFeatureCard(
                  Icons.camera_alt,
                  'Take Photo',
                  const Color(0xFF3B82F6),
                  isDark,
                  onTap: () async {
                    await CameraHelper.takePhoto(context);
                  },
                ),
                _buildFeatureCard(
                  Icons.link,
                  'Website URL',
                  const Color(0xFF6366F1),
                  isDark,
                ),
                _buildFeatureCard(
                  Icons.business,
                  'Brand Search',
                  const Color(0xFF14B8A6),
                  isDark,
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recent Scans',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                Text(
                  'SEE ALL',
                  style: TextStyle(
                    color: Colors.teal.shade600,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildRecentScan(
              'Spotify Premium Terms',
              'Oct 24, 2023',
              'LOW',
              Colors.green,
              isDark,
            ),
            const SizedBox(height: 12),
            _buildRecentScan(
              'Instagram Privacy Policy',
              'Oct 22, 2023',
              'HIGH',
              Colors.red,
              isDark,
            ),
            const SizedBox(height: 12),
            _buildRecentScan(
              'ChatGPT Plus Terms',
              'Oct 20, 2023',
              'MEDIUM',
              Colors.orange,
              isDark,
            ),
            const SizedBox(height: 28),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isDark
                      ? [
                    const Color(0xFF1E293B),
                    const Color(0xFF334155),
                  ]
                      : [
                    const Color(0xFF1E3A8A),
                    const Color(0xFF2563EB),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.lightbulb,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Pro Tip',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Upload subscription agreements to detect hidden auto-renewal clauses and termination fees.',
                          style: TextStyle(
                            color: Colors.white70,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureCard(
      IconData icon,
      String title,
      Color iconColor,
      bool isDark, {
        VoidCallback? onTap,
      }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E293B) : Colors.white,
          borderRadius: BorderRadius.circular(20),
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
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isDark
                    ? iconColor.withOpacity(0.2)
                    : const Color(0xFFF3E8FF),
                shape: BoxShape.circle,
                border: isDark
                    ? Border.all(
                  color: iconColor.withOpacity(0.3),
                  width: 1.5,
                )
                    : null,
              ),
              child: Icon(
                icon,
                size: 36,
                color: iconColor,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 15,
                color: isDark ? Colors.white : Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentScan(
      String title,
      String date,
      String riskLevel,
      Color riskColor,
      bool isDark,
      ) {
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
            color: Colors.black.withOpacity(isDark ? 0.3 : 0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(
            Icons.description_outlined,
            size: 42,
            color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15.5,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  date,
                  style: TextStyle(
                    color: isDark
                        ? const Color(0xFF94A3B8)
                        : Colors.grey.shade600,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: riskColor.withOpacity(isDark ? 0.2 : 0.12),
              borderRadius: BorderRadius.circular(30),
              border: isDark
                  ? Border.all(
                color: riskColor.withOpacity(0.4),
                width: 1,
              )
                  : null,
            ),
            child: Text(
              riskLevel,
              style: TextStyle(
                color: riskColor,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}