import 'package:flutter/material.dart';
import '../data/travel_data.dart';
import '../utils/app_media.dart';
import '../widgets/ticket_view.dart';
import '../widgets/travel_tabs.dart';

class TicketScreen extends StatefulWidget {
  final Flight? flight;
  const TicketScreen({super.key, this.flight});
  @override
  State<TicketScreen> createState() => _TicketScreenState();
}

class _TicketScreenState extends State<TicketScreen> {
  int tab = 0;
  @override
  Widget build(BuildContext context) {
    final flight = widget.flight ?? flights.first;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 26),
      children: [
        if (widget.flight == null) ...[
          Text('Tickets', style: Theme.of(context).textTheme.headlineLarge),
          const SizedBox(height: 14),
          TravelTabs(
            const ['Upcoming', 'Previous'],
            tab,
            (value) => setState(() => tab = value),
          ),
          const SizedBox(height: 18),
        ],
        if (tab == 1)
          const Padding(
            padding: EdgeInsets.only(top: 40),
            child: Center(child: Text('No previous tickets')),
          )
        else ...[
          TicketView(flight, plain: true),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(17),
            ),
            child: Column(
              children: [
                const _DetailPair(
                  'Passenger',
                  'Flutter Dash',
                  'Passport',
                  '•••• 2468',
                ),
                _DetailPair(
                  'E-ticket number',
                  'ET 100${flight.number}',
                  'Booking code',
                  'FT${flight.number}A',
                ),
                _DetailPair(
                  'Payment method',
                  '•••• 4242',
                  'Price',
                  flight.fare,
                  payment: true,
                ),
              ],
            ),
          ),
          if (widget.flight == null) ...[
            const SizedBox(height: 22),
            TicketView(flight),
          ],
        ],
      ],
    );
  }
}

class _DetailPair extends StatelessWidget {
  final String leftLabel, leftValue, rightLabel, rightValue;
  final bool payment;
  const _DetailPair(
    this.leftLabel,
    this.leftValue,
    this.rightLabel,
    this.rightValue, {
    this.payment = false,
  });
  @override
  Widget build(BuildContext context) {
    Widget field(String value, String label, CrossAxisAlignment alignment) =>
        Expanded(
          child: Column(
            crossAxisAlignment: alignment,
            children: [
              if (payment && alignment == CrossAxisAlignment.start)
                Image.asset(AppMedia.visa, height: 16),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(label, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        );
    return Column(
      children: [
        const Divider(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 9),
          child: Row(
            children: [
              field(leftValue, leftLabel, CrossAxisAlignment.start),
              const SizedBox(width: 8),
              field(rightValue, rightLabel, CrossAxisAlignment.end),
            ],
          ),
        ),
      ],
    );
  }
}
