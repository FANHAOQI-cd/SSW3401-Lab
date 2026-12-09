import 'package:flutter/material.dart';
import '../data/travel_data.dart';
import '../utils/app_routes.dart';
import '../widgets/hotel_card.dart';
import '../widgets/ticket_view.dart';

class TicketListScreen extends StatelessWidget {
  final List<Flight> items;
  const TicketListScreen({super.key, this.items = flights});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('All tickets')),
    body: items.isEmpty
        ? const Center(child: Text('No matching flights'))
        : ListView.separated(
            padding: const EdgeInsets.all(18),
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(height: 16),
            itemBuilder: (_, index) => InkWell(
              onTap: () => Navigator.pushNamed(
                context,
                AppRoutes.ticket,
                arguments: items[index],
              ),
              child: TicketView(items[index]),
            ),
          ),
  );
}

class HotelListScreen extends StatelessWidget {
  final List<Hotel> items;
  const HotelListScreen({super.key, this.items = hotels});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('All hotels')),
    body: items.isEmpty
        ? const Center(child: Text('No matching hotels'))
        : GridView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 250,
              mainAxisExtent: 250,
              mainAxisSpacing: 14,
              crossAxisSpacing: 14,
            ),
            itemBuilder: (_, i) => HotelCard(items[i]),
          ),
  );
}

class HotelDetailScreen extends StatelessWidget {
  final Hotel hotel;
  const HotelDetailScreen(this.hotel, {super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          expandedHeight: 340,
          foregroundColor: Colors.white,
          backgroundColor: ticketBlue,
          leading: const BackButton(
            style: ButtonStyle(
              backgroundColor: WidgetStatePropertyAll(Colors.black38),
            ),
          ),
          flexibleSpace: FlexibleSpaceBar(
            title: Text(
              hotel.name,
              style: const TextStyle(color: Colors.white),
            ),
            background: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(hotel.image, fit: BoxFit.cover),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.center,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Colors.black87],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        hotel.city,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                    Text(
                      '\$${hotel.rate} / night',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
                const Divider(height: 36),
                Text(
                  'About this hotel',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                Text(
                  hotel.description,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}
