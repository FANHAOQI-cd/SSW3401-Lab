import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../data/travel_data.dart';
import '../utils/app_media.dart';
import '../utils/app_routes.dart';
import '../utils/app_styles.dart';
import '../widgets/hotel_card.dart';
import '../widgets/section_title.dart';
import '../widgets/ticket_view.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback onSearch;
  const HomeScreen({super.key, required this.onSearch});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 24),
      children: [
        Row(
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Good morning', style: AppStyles.headlineStyle3),
                  SizedBox(height: 4),
                  Text('Book Tickets', style: AppStyles.headlineStyle1),
                ],
              ),
            ),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                AppMedia.logo,
                width: 50,
                height: 50,
                fit: BoxFit.cover,
                semanticLabel: 'Book Tickets logo',
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),
        Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          child: ListTile(
            onTap: onSearch,
            leading: const Icon(Icons.search),
            title: const Text('Search'),
            dense: true,
          ),
        ),
        const SizedBox(height: 18),
        SectionTitle(
          'Upcoming Flights',
          () => Navigator.pushNamed(context, AppRoutes.tickets),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final flight in flights)
                Padding(
                  padding: const EdgeInsets.only(right: 14),
                  child: SizedBox(
                    width: math.min(width * .82, 370),
                    child: InkWell(
                      onTap: () => Navigator.pushNamed(
                        context,
                        AppRoutes.ticket,
                        arguments: flight,
                      ),
                      child: TicketView(flight),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        SectionTitle(
          'Hotels',
          () => Navigator.pushNamed(context, AppRoutes.hotels),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final hotel in hotels)
                Padding(
                  padding: const EdgeInsets.only(right: 14),
                  child: SizedBox(
                    width: math.min(width * .6, 245),
                    height: 258,
                    child: HotelCard(hotel),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
