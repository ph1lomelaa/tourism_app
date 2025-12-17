import 'package:flutter/foundation.dart';
import '../models/attraction.dart';
import '../services/attraction_service.dart';

class AttractionProvider extends ChangeNotifier {
  final MockAttractionService _attractionService = MockAttractionService();
  
  List<Attraction> _attractions = [];
  List<Attraction> _searchResults = [];
  Attraction? _selectedAttraction;
  bool _isLoading = false;
  String? _errorMessage;
  String _searchQuery = '';

  List<Attraction> get attractions => _attractions;
  List<Attraction> get searchResults => _searchResults;
  Attraction? get selectedAttraction => _selectedAttraction;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;

  List<Attraction> get featuredAttractions {
    return _attractions.where((a) => a.rating >= 4.7).take(5).toList();
  }

  List<String> get categories {
    return _attractions
        .map((a) => a.category)
        .toSet()
        .toList();
  }

  Future<void> loadAttractions() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _attractions = await _attractionService.getAllAttractions();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> searchAttractions(String query) async {
    _searchQuery = query;
    
    if (query.isEmpty) {
      _searchResults = [];
      notifyListeners();
      return;
    }

    _isLoading = true;
    notifyListeners();

    try {
      _searchResults = await _attractionService.searchAttractions(query);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadAttractionById(String id) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _selectedAttraction = await _attractionService.getAttractionById(id);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<List<Attraction>> getAttractionsByCategory(String category) async {
    try {
      return await _attractionService.getAttractionsByCategory(category);
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return [];
    }
  }

  void setSelectedAttraction(Attraction? attraction) {
    _selectedAttraction = attraction;
    notifyListeners();
  }

  void clearSearch() {
    _searchQuery = '';
    _searchResults = [];
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
