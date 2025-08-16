import 'package:go_router/go_router.dart';
import 'features/user/presentation/pages/user_list_page.dart';

class AppRouter {
  late final GoRouter route;

  AppRouter() {
    route = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          pageBuilder: (context, state) =>
              const NoTransitionPage(child: UserListPage()),
        ),
      ],
    );
  }
}
