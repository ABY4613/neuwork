import 'package:flutter/material.dart';
import 'package:neuwork/core/theme/app_theme.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

class EmployerDashboardScreen extends StatelessWidget {
  const EmployerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Employer Console')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStatCards(),
            const SizedBox(height: 32),
            Text(
              'Your Active Listings',
              style: GoogleFonts.outfit(
                color: AppColors.textHead,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildJobSummaryTile(
              'Senior UX Designer',
              '3 Bookings',
              '2 Days Left',
            ),
            _buildJobSummaryTile(
              'Mobile Developer',
              '1 Booking',
              '5 Days Left',
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Navigate to Post Job
        },
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.add),
        label: const Text('Post Days Job'),
      ),
    );
  }

  Widget _buildStatCards() {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            'Active Jobs',
            '12',
            FaIcon(FontAwesomeIcons.briefcase, color: AppColors.primary, size: 24),
            AppColors.primary,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _StatCard(
            'Total Bookings',
            '48',
            FaIcon(FontAwesomeIcons.calendarCheck, color: AppColors.secondary, size: 24),
            AppColors.secondary,
          ),
        ),
      ],
    );
  }

  Widget _buildJobSummaryTile(String title, String bookings, String timeLeft) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.outfit(
                  color: AppColors.textHead,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                bookings,
                style: GoogleFonts.outfit(
                  color: AppColors.textBody,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          Text(
            timeLeft,
            style: GoogleFonts.outfit(
              color: AppColors.primary,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Widget icon;
  final Color color;

  const _StatCard(this.label, this.value, this.icon, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          icon,
          const SizedBox(height: 16),
          Text(
            value,
            style: GoogleFonts.outfit(
              color: AppColors.textHead,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            style: GoogleFonts.outfit(color: AppColors.textBody, fontSize: 14),
          ),
        ],
      ),
    );
  }
}
