import '../utils/app_media.dart';

typedef Airport = ({String code, String city});
typedef Flight = ({
  Airport from,
  Airport to,
  String duration,
  String date,
  String departure,
  int number,
  String fare,
});
typedef Hotel = ({
  String name,
  String city,
  String image,
  int rate,
  String description,
});

const flights = <Flight>[
  (
    from: (code: 'NYC', city: 'New York'),
    to: (code: 'LDN', city: 'London'),
    duration: '8H 30M',
    date: '1 MAY',
    departure: '08:00 AM',
    number: 23,
    fare: '\$249.99',
  ),
  (
    from: (code: 'DK', city: 'Dhaka'),
    to: (code: 'SH', city: 'Shanghai'),
    duration: '4H 20M',
    date: '10 MAY',
    departure: '09:00 AM',
    number: 45,
    fare: '\$179.00',
  ),
];

const hotels = <Hotel>[
  (
    name: 'Open Space',
    city: 'London',
    image: '${AppMedia.root}/one.png',
    rate: 25,
    description:
        'An airy room with soft light, a quiet reading corner and space to settle in after a day in London.',
  ),
  (
    name: 'Global Will',
    city: 'London',
    image: '${AppMedia.root}/two.png',
    rate: 40,
    description:
        'A warm city retreat for a short London stay, with a comfortable lounge and a relaxed atmosphere.',
  ),
  (
    name: 'Tallest Building',
    city: 'Dubai',
    image: '${AppMedia.root}/three.png',
    rate: 68,
    description:
        'A high-rise stay above Dubai, with wide city views and a quiet place to return to after exploring.',
  ),
];
