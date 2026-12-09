import 'package:flutter/material.dart';
import 'data/travel_data.dart';
import 'screens/bottom_bar.dart';
import 'screens/catalog_screens.dart';
import 'screens/ticket_screen.dart';
import 'utils/app_routes.dart';
import 'widgets/ticket_view.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Book Tickets - Lab 3',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: ticketBlue),
      scaffoldBackgroundColor: canvasColor,
      appBarTheme: const AppBarTheme(backgroundColor: canvasColor),
    ),
    home: const BottomBar(),
    routes: {
      AppRoutes.tickets: (context) => TicketListScreen(
        items:
            ModalRoute.of(context)!.settings.arguments as List<Flight>? ??
            flights,
      ),
      AppRoutes.hotels: (context) => HotelListScreen(
        items:
            ModalRoute.of(context)!.settings.arguments as List<Hotel>? ??
            hotels,
      ),
      AppRoutes.ticket: (context) => Scaffold(
        appBar: AppBar(title: const Text('Ticket details')),
        body: TicketScreen(
          flight: ModalRoute.of(context)!.settings.arguments! as Flight,
        ),
      ),
      AppRoutes.hotel: (context) => HotelDetailScreen(
        ModalRoute.of(context)!.settings.arguments! as Hotel,
      ),
    },
  );
}
