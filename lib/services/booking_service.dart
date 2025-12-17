import 'package:uuid/uuid.dart';
import '../models/booking.dart';

// Интерфейс для реализации
abstract class IBookingService {
  Future<List<Booking>> getUserBookings(String userId);
  Future<Booking> createBooking(Booking booking);
  Future<Booking?> getBookingById(String id);
  Future<void> cancelBooking(String id);
}

// Реализация с mock данными
class MockBookingService implements IBookingService {
  final List<Booking> _mockBookings = [
    Booking(
      id: 'BK001',
      attractionId: '1',
      attractionName: 'Baiterek Tower',
      attractionImage: 'https://images.unsplash.com/photo-1658840468648-71de69889b42?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxCYWl0ZXJlayUyMFRvd2VyJTIwQXN0YW5hfGVufDF8fHx8MTc2NTkwNDA0NHww&ixlib=rb-4.1.0&q=80&w=1080',
      date: DateTime(2025, 12, 20),
      time: '15:00',
      guests: 2,
      totalPrice: 5000,
      status: BookingStatus.confirmed,
      bookingDate: DateTime(2025, 12, 15),
      qrCode: 'QR-BK001',
      userId: 'mock_user_123',
    ),
    Booking(
      id: 'BK002',
      attractionId: '2',
      attractionName: 'Big Almaty Lake',
      attractionImage: 'https://images.unsplash.com/photo-1453368228038-2fda759df319?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxCaWclMjBBbG1hdHklMjBMYWtlJTIwS2F6YWtoc3RhbnxlbnwxfHx8fDE3NjU5MDQwNDR8MA&ixlib=rb-4.1.0&q=80&w=1080',
      date: DateTime(2025, 11, 10),
      time: '08:00',
      guests: 3,
      totalPrice: 10500,
      status: BookingStatus.completed,
      bookingDate: DateTime(2025, 11, 5),
      userId: 'mock_user_123',
    ),
  ];

  @override
  Future<List<Booking>> getUserBookings(String userId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _mockBookings.where((b) => b.userId == userId).toList();
  }

  @override
  Future<Booking> createBooking(Booking booking) async {
    await Future.delayed(const Duration(milliseconds: 800));
    
    final newBooking = booking.copyWith(
      id: 'BK${const Uuid().v4().substring(0, 6).toUpperCase()}',
      qrCode: 'QR-${const Uuid().v4().substring(0, 8).toUpperCase()}',
      status: BookingStatus.confirmed,
      bookingDate: DateTime.now(),
    );
    
    _mockBookings.add(newBooking);
    return newBooking;
  }

  @override
  Future<Booking?> getBookingById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _mockBookings.firstWhere((b) => b.id == id);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> cancelBooking(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final index = _mockBookings.indexWhere((b) => b.id == id);
    if (index != -1) {
      _mockBookings[index] = _mockBookings[index].copyWith(
        status: BookingStatus.cancelled,
      );
    }
  }
}

// TODO: Реализация для REST API
// class ApiBookingService implements IBookingService {
//   final Dio _dio;
//   final String baseUrl;
//
//   ApiBookingService(this._dio, this.baseUrl);
//
//   @override
//   Future<List<Booking>> getUserBookings(String userId) async {
//     final response = await _dio.get('$baseUrl/users/$userId/bookings');
//     return (response.data as List)
//         .map((json) => Booking.fromJson(json))
//         .toList();
//   }
//
//   @override
//   Future<Booking> createBooking(Booking booking) async {
//     final response = await _dio.post(
//       '$baseUrl/bookings',
//       data: booking.toJson(),
//     );
//     return Booking.fromJson(response.data);
//   }
//   ... остальные методы
// }

// TODO: Реализация для Firebase
// class FirebaseBookingService implements IBookingService {
//   final FirebaseFirestore _firestore;
//
//   FirebaseBookingService(this._firestore);
//
//   @override
//   Future<List<Booking>> getUserBookings(String userId) async {
//     final snapshot = await _firestore
//         .collection('bookings')
//         .where('userId', isEqualTo: userId)
//         .orderBy('bookingDate', descending: true)
//         .get();
//     
//     return snapshot.docs
//         .map((doc) => Booking.fromFirestore(doc.data(), doc.id))
//         .toList();
//   }
//
//   @override
//   Future<Booking> createBooking(Booking booking) async {
//     final docRef = await _firestore.collection('bookings').add(
//       booking.toFirestore(),
//     );
//     
//     final doc = await docRef.get();
//     return Booking.fromFirestore(doc.data()!, doc.id);
//   }
//   ... остальные методы
// }
