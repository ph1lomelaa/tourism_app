import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../providers/attraction_provider.dart';
import 'booking_summary_screen.dart';

class AttractionDetailScreen extends StatefulWidget {
  final String attractionId;

  const AttractionDetailScreen({super.key, required this.attractionId});

  @override
  State<AttractionDetailScreen> createState() => _AttractionDetailScreenState();
}

class _AttractionDetailScreenState extends State<AttractionDetailScreen> {
  DateTime? selectedDate;
  String? selectedTime;
  int guests = 1;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<AttractionProvider>().loadAttractionById(widget.attractionId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AttractionProvider>();
    final attraction = provider.selectedAttraction;

    if (provider.isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (attraction == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: const Center(child: Text('Attraction not found')),
      );
    }

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: CachedNetworkImage(
                imageUrl: attraction.image,
                fit: BoxFit.cover,
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Text(attraction.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 16),
                    Text(attraction.location),
                    const Spacer(),
                    const Icon(Icons.star, color: Colors.amber, size: 20),
                    Text('${attraction.rating} (${attraction.reviews})'),
                  ],
                ),
                const SizedBox(height: 16),
                Text(attraction.longDescription),
                const SizedBox(height: 16),
                const Text('Cultural Tips', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ...attraction.culturalTips.map((tip) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline, size: 16),
                      const SizedBox(width: 8),
                      Expanded(child: Text(tip)),
                    ],
                  ),
                )),
                const SizedBox(height: 24),
                _buildBookingSection(context, attraction),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookingSection(BuildContext context, attraction) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Book Your Visit', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.calendar_today),
              title: Text(selectedDate == null ? 'Select Date' : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}'),
              onTap: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now().add(const Duration(days: 1)),
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 365)),
                );
                if (date != null) setState(() => selectedDate = date);
              },
            ),
            ListTile(
              leading: const Icon(Icons.access_time),
              title: Text(selectedTime ?? 'Select Time'),
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  builder: (context) => ListView(
                    shrinkWrap: true,
                    children: attraction.availableTimes.map<Widget>((time) {
                      return ListTile(
                        title: Text(time),
                        onTap: () {
                          setState(() => selectedTime = time);
                          Navigator.pop(context);
                        },
                      );
                    }).toList(),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.people),
              title: Text('$guests guests'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove),
                    onPressed: guests > 1 ? () => setState(() => guests--) : null,
                  ),
                  IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: guests < attraction.maxGuests ? () => setState(() => guests++) : null,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text('Total: ${(attraction.price * guests).toInt()} ₸', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: selectedDate != null && selectedTime != null
                  ? () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BookingSummaryScreen(
                            attraction: attraction,
                            date: selectedDate!,
                            time: selectedTime!,
                            guests: guests,
                          ),
                        ),
                      );
                    }
                  : null,
              child: const Text('Continue to Booking'),
            ),
          ],
        ),
      ),
    );
  }
}
