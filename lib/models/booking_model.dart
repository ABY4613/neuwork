enum BookingStatus { pending, confirmed, completed, cancelled }

class BookingModel {
  final String id;
  final String jobId;
  final String jobTitle;
  final String userId;
  final DateTime bookingDate;
  final BookingStatus status;
  final double amount;

  BookingModel({
    required this.id,
    required this.jobId,
    required this.jobTitle,
    required this.userId,
    required this.bookingDate,
    required this.status,
    required this.amount,
  });
}
