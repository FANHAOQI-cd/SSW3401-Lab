# SSW3401 Lab 3 · Book Tickets

A Flutter GUI exercise continued from Lab 2. The assigned dbestech video runs from [03:03:00 to the end](https://www.youtube.com/watch?v=DsTMhjaRQws&t=10980s). The app uses bundled images and local travel data.

| Tutorial time | Where to try it | Flutter concepts |
| --- | --- | --- |
| 03:03–05:54 | Home → Upcoming Flights | Shared image paths and styles, reusable ticket layout, Stack, LayoutBuilder, dashed line and rotated plane |
| 06:04–07:19 | Upcoming Flights → View all → choose a flight | Data-driven cards, typed Dart records, named routes and selected-flight arguments |
| 07:19–07:42 | Home → Hotels | Horizontal hotel cards with photos, destinations and nightly rates |
| 07:42–09:05 | Search → Airline tickets or Hotels | Reusable tabs, departure and arrival controls, search action and offer panels |
| 09:05–10:53 | Tickets or a selected flight | Ticket tabs, ticket details, sample passenger, booking and payment rows |
| 10:53–11:57 | Hotels → View all → choose a hotel → scroll → back | GridView.builder, selected-hotel routing, CustomScrollView, SliverAppBar and back navigation |

The flight search accepts an airport code or city. An empty search lists all local entries. Passenger and payment details are fictional. Profile remains the navigation placeholder from Lab 2 at this video's endpoint.

The [Lab 3 demo video](demo/Lab3_Demo.mp4) shows flight search, ticket details, and hotel browsing.

## Run

Open this folder in Android Studio or VS Code with Flutter installed. From its terminal:

```sh
flutter pub get
flutter run
```

On Windows, if the project path contains Chinese characters, open PowerShell in this project folder and map it to an unused drive letter before running Flutter. The following example uses L.

```powershell
subst L: (Get-Location).Path
Set-Location L:\
flutter pub get
flutter run
```

After closing Flutter and the IDE, switch back to the course folder and run `subst L: /D` to release the mapping.

## Verify

```sh
flutter analyze
flutter test
flutter build apk --debug
```

See [third-party notices](THIRD_PARTY_NOTICES.md) for the image and font sources.
