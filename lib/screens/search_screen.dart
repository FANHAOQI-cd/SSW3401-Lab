import 'package:flutter/material.dart';
import '../data/travel_data.dart';
import '../utils/app_media.dart';
import '../utils/app_routes.dart';
import '../widgets/travel_tabs.dart';
import '../widgets/section_title.dart';
import '../widgets/ticket_view.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  int tab = 0;
  final departure = TextEditingController(),
      arrival = TextEditingController(),
      city = TextEditingController();
  @override
  void dispose() {
    departure.dispose();
    arrival.dispose();
    city.dispose();
    super.dispose();
  }

  void findMatches() {
    FocusScope.of(context).unfocus();
    bool matches(String value, String query) =>
        value.toLowerCase().contains(query.trim().toLowerCase());
    if (tab == 0) {
      final results = flights
          .where(
            (f) =>
                matches('${f.from.code} ${f.from.city}', departure.text) &&
                matches('${f.to.code} ${f.to.city}', arrival.text),
          )
          .toList();
      Navigator.pushNamed(context, AppRoutes.tickets, arguments: results);
    } else {
      final results = hotels
          .where((h) => matches('${h.name} ${h.city}', city.text))
          .toList();
      Navigator.pushNamed(context, AppRoutes.hotels, arguments: results);
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget field(
      String label,
      IconData icon,
      TextEditingController controller,
    ) => Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        key: ValueKey(label),
        controller: controller,
        onSubmitted: (_) => findMatches(),
        decoration: InputDecoration(
          hintText: label,
          prefixIcon: Icon(icon),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 26, 20, 24),
      children: [
        Text(
          'What are you looking for?',
          style: Theme.of(
            context,
          ).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        TravelTabs(
          const ['Airline tickets', 'Hotels'],
          tab,
          (i) => setState(() => tab = i),
        ),
        const SizedBox(height: 22),
        if (tab == 0) ...[
          field('Departure', Icons.flight_takeoff, departure),
          field('Arrival', Icons.flight_land, arrival),
        ] else
          field('Hotel or city', Icons.location_on_outlined, city),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: ticketBlue,
            minimumSize: const Size.fromHeight(48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: findMatches,
          child: Text(tab == 0 ? 'Find tickets' : 'Find hotels'),
        ),
        const SizedBox(height: 19),
        SectionTitle(
          'Upcoming Flights',
          () => Navigator.pushNamed(context, AppRoutes.tickets),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        AppMedia.seat,
                        height: 132,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      '20% discount on early business class bookings',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                children: [
                  _Offer(
                    'Discount for survey',
                    'Take a short survey for a discount on your next trip.',
                    Color(0xff247d80),
                  ),
                  SizedBox(height: 12),
                  _Offer('Take love', '♡  ♡  ♡', Color(0xffad5442)),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _Offer extends StatelessWidget {
  final String title, body;
  final Color color;
  const _Offer(this.title, this.body, this.color);
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(16),
    ),
    child: Stack(
      children: [
        Positioned(
          right: -26,
          top: -28,
          child: Container(
            width: 74,
            height: 74,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white24, width: 10),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(body, style: const TextStyle(color: Colors.white)),
            ],
          ),
        ),
      ],
    ),
  );
}
