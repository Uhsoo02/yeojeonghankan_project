import 'package:go_router/go_router.dart';

import '../features/profile/presentation/screens/nickname_setup_screen.dart';
import '../features/trips/presentation/screens/trip_detail_screen.dart';
import '../features/trips/presentation/screens/trip_list_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/nickname',
  routes: [
    GoRoute(
      path: '/nickname',
      builder: (context, state) => const NicknameSetupScreen(),
    ),
    GoRoute(
      path: '/trips',
      builder: (context, state) => const TripListScreen(),
    ),
    GoRoute(
      path: '/trips/:tripId',
      builder: (context, state) {
        final tripId = state.pathParameters['tripId'] ?? '';

        return TripDetailScreen(tripId: tripId);
      },
    ),
  ],
);
