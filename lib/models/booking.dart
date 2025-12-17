class Booking {
  final String id;
  final String attractionId;
  final String attractionName;
  final String attractionImage;
  final DateTime date;
  final String time;
  final int guests;
  final double totalPrice;
  final BookingStatus status;
  final DateTime bookingDate;
  final String? qrCode;
  final String? userId;

  Booking({
    required this.id,
    required this.attractionId,
    required this.attractionName,
    required this.attractionImage,
    required this.date,
    required this.time,
    required this.guests,
    required this.totalPrice,
    required this.status,
    required this.bookingDate,
    this.qrCode,
    this.userId,
  });

  // Для работы с JSON (REST API)
  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['id'] as String,
      attractionId: json['attractionId'] as String,
      attractionName: json['attractionName'] as String,
      attractionImage: json['attractionImage'] as String,
      date: DateTime.parse(json['date'] as String),
      time: json['time'] as String,
      guests: json['guests'] as int,
      totalPrice: (json['totalPrice'] as num).toDouble(),
      status: BookingStatus.fromString(json['status'] as String),
      bookingDate: DateTime.parse(json['bookingDate'] as String),
      qrCode: json['qrCode'] as String?,
      userId: json['userId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'attractionId': attractionId,
      'attractionName': attractionName,
      'attractionImage': attractionImage,
      'date': date.toIso8601String(),
      'time': time,
      'guests': guests,
      'totalPrice': totalPrice,
      'status': status.value,
      'bookingDate': bookingDate.toIso8601String(),
      'qrCode': qrCode,
      'userId': userId,
    };
  }

  // Для работы с Firebase Firestore
  factory Booking.fromFirestore(Map<String, dynamic> data, String id) {
    return Booking(
      id: id,
      attractionId: data['attractionId'] ?? '',
      attractionName: data['attractionName'] ?? '',
      attractionImage: data['attractionImage'] ?? '',
      date: (data['date'] as dynamic).toDate(),
      time: data['time'] ?? '',
      guests: data['guests'] ?? 0,
      totalPrice: (data['totalPrice'] ?? 0).toDouble(),
      status: BookingStatus.fromString(data['status'] ?? 'confirmed'),
      bookingDate: (data['bookingDate'] as dynamic).toDate(),
      qrCode: data['qrCode'],
      userId: data['userId'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'attractionId': attractionId,
      'attractionName': attractionName,
      'attractionImage': attractionImage,
      'date': date,
      'time': time,
      'guests': guests,
      'totalPrice': totalPrice,
      'status': status.value,
      'bookingDate': bookingDate,
      'qrCode': qrCode,
      'userId': userId,
    };
  }

  Booking copyWith({
    String? id,
    String? attractionId,
    String? attractionName,
    String? attractionImage,
    DateTime? date,
    String? time,
    int? guests,
    double? totalPrice,
    BookingStatus? status,
    DateTime? bookingDate,
    String? qrCode,
    String? userId,
  }) {
    return Booking(
      id: id ?? this.id,
      attractionId: attractionId ?? this.attractionId,
      attractionName: attractionName ?? this.attractionName,
      attractionImage: attractionImage ?? this.attractionImage,
      date: date ?? this.date,
      time: time ?? this.time,
      guests: guests ?? this.guests,
      totalPrice: totalPrice ?? this.totalPrice,
      status: status ?? this.status,
      bookingDate: bookingDate ?? this.bookingDate,
      qrCode: qrCode ?? this.qrCode,
      userId: userId ?? this.userId,
    );
  }
}

enum BookingStatus {
  confirmed('confirmed'),
  completed('completed'),
  cancelled('cancelled');

  final String value;
  const BookingStatus(this.value);

  static BookingStatus fromString(String value) {
    return BookingStatus.values.firstWhere(
      (status) => status.value == value,
      orElse: () => BookingStatus.confirmed,
    );
  }
}
