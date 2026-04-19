import 'package:flutter/material.dart';
import '../models/booking_model.dart';

class BookingController extends ChangeNotifier {
  List<BookingModel> _bookings = [];
  bool _isLoading = false;

  List<BookingModel> get bookings => _bookings;
  bool get isLoading => _isLoading;

  void bookJob({
    required String jobId,
    required String jobTitle,
    required DateTime bookingDate,
    required double amount,
  }) async {
    _isLoading = true;
    notifyListeners();

    // Simulating network delay
    await Future.delayed(const Duration(milliseconds: 500));

    final newBooking = BookingModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      jobId: jobId,
      jobTitle: jobTitle,
      userId: 'current_user',
      bookingDate: bookingDate,
      status: BookingStatus.confirmed,
      amount: amount,
    );

    _bookings.insert(0, newBooking);
    _isLoading = false;
    notifyListeners();
  }

  void cancelBooking(String bookingId) {
    _bookings.removeWhere((b) => b.id == bookingId);
    notifyListeners();
  }
}
