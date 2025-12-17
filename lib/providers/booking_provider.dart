import 'package:flutter/foundation.dart';
import '../models/booking.dart';
import '../models/attraction.dart';
import '../services/booking_service.dart';

class BookingProvider extends ChangeNotifier {
  final MockBookingService _bookingService = MockBookingService();
  
  List<Booking> _bookings = [];
  Booking? _currentBooking;
  bool _isLoading = false;
  String? _errorMessage;

  List<Booking> get bookings => _bookings;
  Booking? get currentBooking => _currentBooking;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  List<Booking> get upcomingBookings {
    final now = DateTime.now();
    return _bookings
        .where((b) => 
            b.status == BookingStatus.confirmed && 
            b.date.isAfter(now))
        .toList();
  }

  List<Booking> get pastBookings {
    final now = DateTime.now();
    return _bookings
        .where((b) => 
            b.status == BookingStatus.completed || 
            (b.status == BookingStatus.confirmed && b.date.isBefore(now)))
        .toList();
  }

  Future<void> loadUserBookings(String userId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _bookings = await _bookingService.getUserBookings(userId);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> createBooking({
    required String userId,
    required Attraction attraction,
    required DateTime date,
    required String time,
    required int guests,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final booking = Booking(
        id: '',
        attractionId: attraction.id,
        attractionName: attraction.name,
        attractionImage: attraction.image,
        date: date,
        time: time,
        guests: guests,
        totalPrice: attraction.price * guests,
        status: BookingStatus.confirmed,
        bookingDate: DateTime.now(),
        userId: userId,
      );

      final createdBooking = await _bookingService.createBooking(booking);
      _currentBooking = createdBooking;
      _bookings.insert(0, createdBooking);
      
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> cancelBooking(String bookingId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _bookingService.cancelBooking(bookingId);
      
      final index = _bookings.indexWhere((b) => b.id == bookingId);
      if (index != -1) {
        _bookings[index] = _bookings[index].copyWith(
          status: BookingStatus.cancelled,
        );
      }
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  void setCurrentBooking(Booking? booking) {
    _currentBooking = booking;
    notifyListeners();
  }

  void clearCurrentBooking() {
    _currentBooking = null;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
