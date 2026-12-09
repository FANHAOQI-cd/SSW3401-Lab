import 'package:flutter/material.dart';
import '../data/travel_data.dart';
import '../utils/app_routes.dart';
import 'ticket_view.dart';

class HotelCard extends StatelessWidget {
  final Hotel hotel;
  const HotelCard(this.hotel, {super.key});
  @override
  Widget build(BuildContext context) => Material(
    color: ticketBlue,
    clipBehavior: Clip.antiAlias,
    borderRadius: BorderRadius.circular(18),
    child: InkWell(
      onTap: () =>
          Navigator.pushNamed(context, AppRoutes.hotel, arguments: hotel),
      child: Padding(
        padding: const EdgeInsets.all(9),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(13),
                child: Image.asset(hotel.image, fit: BoxFit.cover),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 8, 4, 5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    hotel.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xffffdfab),
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  Text(hotel.city, style: const TextStyle(color: Colors.white)),
                  const SizedBox(height: 4),
                  Text(
                    '\$${hotel.rate} / night',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
