class Attraction {
  // Поля для REST API и Firebase Firestore
  final String id;
  final String name;
  final String location;
  final String description;
  final String longDescription;
  final double price;
  final double rating;
  final int reviews;
  final String image;
  final String category;
  final String duration;
  final int maxGuests;
  final List<String> culturalTips;
  final List<String> availableTimes;
  final List<String> gallery;

  // Поля для GeoNames Wikipedia API
  final String title;
  final String summary;
  final double lat;
  final double lng;
  final String? thumbnailImg;

  Attraction({
    // Параметры для REST API и Firebase Firestore
    required this.id,
    required this.name,
    required this.location,
    required this.description,
    required this.longDescription,
    required this.price,
    required this.rating,
    required this.reviews,
    required this.image,
    required this.category,
    required this.duration,
    required this.maxGuests,
    required this.culturalTips,
    required this.availableTimes,
    required this.gallery,

    // Параметры для GeoNames Wikipedia API
    required this.title,
    required this.summary,
    required this.lat,
    required this.lng,
    this.thumbnailImg,
  });

  // Для работы с JSON (REST API)
  factory Attraction.fromJson(Map<String, dynamic> json) {
    return Attraction(
      id: json['id'] as String,
      name: json['name'] as String,
      location: json['location'] as String,
      description: json['description'] as String,
      longDescription: json['longDescription'] as String,
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      reviews: json['reviews'] as int,
      image: json['image'] as String,
      category: json['category'] as String,
      duration: json['duration'] as String,
      maxGuests: json['maxGuests'] as int,
      culturalTips: List<String>.from(json['culturalTips'] as List),
      availableTimes: List<String>.from(json['availableTimes'] as List),
      gallery: List<String>.from(json['gallery'] as List),

      // Поля для GeoNames Wikipedia API
      title: json['title'] as String,
      summary: json['summary'] as String,
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
      thumbnailImg: json['thumbnailImg'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'location': location,
      'description': description,
      'longDescription': longDescription,
      'price': price,
      'rating': rating,
      'reviews': reviews,
      'image': image,
      'category': category,
      'duration': duration,
      'maxGuests': maxGuests,
      'culturalTips': culturalTips,
      'availableTimes': availableTimes,
      'gallery': gallery,

      // Поля для GeoNames Wikipedia API
      'title': title,
      'summary': summary,
      'lat': lat,
      'lng': lng,
      'thumbnailImg': thumbnailImg,
    };
  }

  // Для работы с Firebase Firestore
  factory Attraction.fromFirestore(Map<String, dynamic> data, String id) {
    return Attraction(
      id: id,
      name: data['name'] ?? '',
      location: data['location'] ?? '',
      description: data['description'] ?? '',
      longDescription: data['longDescription'] ?? '',
      price: (data['price'] ?? 0).toDouble(),
      rating: (data['rating'] ?? 0).toDouble(),
      reviews: data['reviews'] ?? 0,
      image: data['image'] ?? '',
      category: data['category'] ?? '',
      duration: data['duration'] ?? '',
      maxGuests: data['maxGuests'] ?? 0,
      culturalTips: List<String>.from(data['culturalTips'] ?? []),
      availableTimes: List<String>.from(data['availableTimes'] ?? []),
      gallery: List<String>.from(data['gallery'] ?? []),

      // Поля для GeoNames Wikipedia API
      title: data['title'] ?? '',
      summary: data['summary'] ?? '',
      lat: (data['lat'] ?? 0).toDouble(),
      lng: (data['lng'] ?? 0).toDouble(),
      thumbnailImg: data['thumbnailImg'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'location': location,
      'description': description,
      'longDescription': longDescription,
      'price': price,
      'rating': rating,
      'reviews': reviews,
      'image': image,
      'category': category,
      'duration': duration,
      'maxGuests': maxGuests,
      'culturalTips': culturalTips,
      'availableTimes': availableTimes,
      'gallery': gallery,

      // Поля для GeoNames Wikipedia API
      'title': title,
      'summary': summary,
      'lat': lat,
      'lng': lng,
      'thumbnailImg': thumbnailImg,
    };
  }
}
