import 'package:flutter/material.dart';
import '../data/travel_data.dart';

const ticketBlue = Color(0xff526799);
const ticketOrange = Color(0xffb74935);
const canvasColor = Color(0xffeeedf2);

class _Dashes extends StatelessWidget {
  final Color color;
  const _Dashes(this.color);

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (_, bounds) => Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(
        (bounds.maxWidth / 11).floor(),
        (_) => SizedBox(width: 5, height: 1, child: ColoredBox(color: color)),
      ),
    ),
  );
}

class TicketView extends StatelessWidget {
  final Flight flight;
  final bool plain;
  const TicketView(this.flight, {super.key, this.plain = false});

  @override
  Widget build(BuildContext context) {
    final ink = plain ? const Color(0xff26334c) : Colors.white;
    final top = plain ? Colors.white : ticketBlue;
    final bottom = plain ? Colors.white : ticketOrange;
    final title = TextStyle(
      color: ink,
      fontSize: 18,
      fontWeight: FontWeight.bold,
    );
    final label = TextStyle(color: ink, fontSize: 13);
    Widget cell(String value, String caption, CrossAxisAlignment align) =>
        Expanded(
          child: Column(
            crossAxisAlignment: align,
            children: [
              Text(value, style: title.copyWith(fontSize: 15)),
              const SizedBox(height: 4),
              Text(caption, style: label),
            ],
          ),
        );
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(16, 17, 16, 14),
            color: top,
            child: Column(
              children: [
                Row(
                  children: [
                    Text(flight.from.code, style: title),
                    const SizedBox(width: 9),
                    Icon(Icons.circle_outlined, size: 13, color: ink),
                    Expanded(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          _Dashes(ink),
                          ColoredBox(
                            color: top,
                            child: Transform.rotate(
                              angle: 1.57,
                              child: Icon(Icons.flight, color: ink, size: 25),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.circle_outlined, size: 13, color: ink),
                    const SizedBox(width: 9),
                    Text(flight.to.code, style: title),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(child: Text(flight.from.city, style: label)),
                    Text(
                      flight.duration,
                      style: label.copyWith(fontWeight: FontWeight.bold),
                    ),
                    Expanded(
                      child: Text(
                        flight.to.city,
                        textAlign: TextAlign.end,
                        style: label,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          ColoredBox(
            color: bottom,
            child: SizedBox(
              height: 19,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: _Dashes(ink.withValues(alpha: .65)),
                  ),
                  for (final left in [true, false])
                    Positioned(
                      left: left ? -10 : null,
                      right: left ? null : -10,
                      child: const CircleAvatar(
                        radius: 10,
                        backgroundColor: canvasColor,
                      ),
                    ),
                ],
              ),
            ),
          ),
          Container(
            color: bottom,
            padding: const EdgeInsets.fromLTRB(16, 5, 16, 16),
            child: Row(
              children: [
                cell(flight.date, 'Date', CrossAxisAlignment.start),
                cell(flight.departure, 'Departure', CrossAxisAlignment.center),
                cell('${flight.number}', 'Number', CrossAxisAlignment.end),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
