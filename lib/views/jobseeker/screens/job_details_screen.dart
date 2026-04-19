import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:neuwork/controllers/booking_controller.dart';
import 'package:neuwork/core/theme/app_theme.dart';
import 'package:neuwork/models/job_model.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class JobDetailsScreen extends StatefulWidget {
  final JobModel job;
  const JobDetailsScreen({super.key, required this.job});

  @override
  State<JobDetailsScreen> createState() => _JobDetailsScreenState();
}

class _JobDetailsScreenState extends State<JobDetailsScreen> {
  DateTime? _selectedDate;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildCompanyInfo(),
                  const SizedBox(height: 32),
                  Text(
                    'Description',
                    style: GoogleFonts.outfit(
                      color: AppColors.textHead,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    widget.job.description,
                    style: GoogleFonts.outfit(
                      color: AppColors.textBody,
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Text(
                    'Select a Day to Book',
                    style: GoogleFonts.outfit(
                      color: AppColors.textHead,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildDaysGrid(),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomAction(context),
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 200,
      pinned: true,
      backgroundColor: AppColors.background,
      flexibleSpace: FlexibleSpaceBar(
        background: Center(
          child: Hero(
            tag: widget.job.id,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network(
                widget.job.companyLogo,
                width: 100,
                height: 100,
              ),
            ),
          ),
        ),
      ),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
    );
  }

  Widget _buildCompanyInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.job.title,
          style: GoogleFonts.outfit(
            color: AppColors.textHead,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            FaIcon(
              FontAwesomeIcons.building,
              size: 14,
              color: AppColors.primary,
            ),
            const SizedBox(width: 8),
            Text(
              widget.job.companyName,
              style: GoogleFonts.outfit(
                color: AppColors.textBody,
                fontSize: 16,
              ),
            ),
            const SizedBox(width: 16),
            FaIcon(
              FontAwesomeIcons.locationDot,
              size: 14,
              color: AppColors.primary,
            ),
            const SizedBox(width: 8),
            Text(
              widget.job.location,
              style: GoogleFonts.outfit(
                color: AppColors.textBody,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDaysGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1,
      ),
      itemCount: widget.job.availableDays.length,
      itemBuilder: (context, index) {
        final date = widget.job.availableDays[index];
        final isSelected = _selectedDate == date;
        return GestureDetector(
          onTap: () => setState(() => _selectedDate = date),
          child: Container(
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary : AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected
                    ? AppColors.primary
                    : AppColors.primary.withOpacity(0.1),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  DateFormat('E').format(date),
                  style: GoogleFonts.outfit(
                    color: isSelected ? Colors.white : AppColors.textBody,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  DateFormat('d').format(date),
                  style: GoogleFonts.outfit(
                    color: isSelected ? Colors.white : AppColors.textHead,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  DateFormat('MMM').format(date),
                  style: GoogleFonts.outfit(
                    color: isSelected
                        ? Colors.white.withOpacity(0.8)
                        : AppColors.textBody,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBottomAction(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: Row(
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Full Payment',
                style: GoogleFonts.outfit(
                  color: AppColors.textBody,
                  fontSize: 14,
                ),
              ),
              Text(
                '\$${widget.job.salary.toInt()}',
                style: GoogleFonts.outfit(
                  color: AppColors.textHead,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(width: 32),
          Expanded(
            child: ElevatedButton(
              onPressed: _selectedDate == null
                  ? null
                  : () {
                      context.read<BookingController>().bookJob(
                        jobId: widget.job.id,
                        jobTitle: widget.job.title,
                        bookingDate: _selectedDate!,
                        amount: widget.job.salary,
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Booking Successful!')),
                      );
                      Navigator.pop(context);
                    },
              style: ElevatedButton.styleFrom(
                disabledBackgroundColor: AppColors.primary.withOpacity(0.3),
              ),
              child: const Text('Confirm Booking'),
            ),
          ),
        ],
      ),
    );
  }
}
