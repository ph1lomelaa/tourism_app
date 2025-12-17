import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/attraction_provider.dart';
import '../widgets/attraction_card.dart';
import 'attraction_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AttractionProvider>();

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _searchController,
          decoration: const InputDecoration(
            hintText: 'Search attractions...',
            border: InputBorder.none,
          ),
          onChanged: (query) {
            provider.searchAttractions(query);
          },
        ),
      ),
      body: provider.searchQuery.isEmpty
          ? const Center(child: Text('Start typing to search'))
          : provider.isLoading
              ? const Center(child: CircularProgressIndicator())
              : provider.searchResults.isEmpty
                  ? const Center(child: Text('No results found'))
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: provider.searchResults.length,
                      itemBuilder: (context, index) {
                        final attraction = provider.searchResults[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: AttractionCard(
                            attraction: attraction,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => AttractionDetailScreen(
                                    attractionId: attraction.id,
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
    );
  }
}
