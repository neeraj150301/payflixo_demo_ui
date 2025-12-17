import 'package:go_router/go_router.dart';
import 'package:payflixo/features/home/views/home_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/home',
  routes: [
    GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
  ],
);
