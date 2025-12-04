import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/phrase_result.dart';
import '../screens/screen_a.dart';
import '../screens/screen_b.dart';
import '../screens/screen_c.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: ScreenARoute.path,
  routes: <RouteBase>[
    GoRoute(
      name: ScreenARoute.name,
      path: ScreenARoute.path,
      builder: (BuildContext context, GoRouterState state) {
        return const ScreenA();
      },
    ),
    GoRoute(
      name: ScreenBRoute.name,
      path: ScreenBRoute.path,
      builder: (BuildContext context, GoRouterState state) {
        final extra = state.extra;
        return ScreenB(initialResult: extra is PhraseResult ? extra : null);
      },
    ),
    GoRoute(
      name: ScreenCRoute.name,
      path: ScreenCRoute.path,
      builder: (BuildContext context, GoRouterState state) {
        return const ScreenC();
      },
    ),
  ],
);

class ScreenARoute {
  static const String name = 'screenA';
  static const String path = '/';
}

class ScreenBRoute {
  static const String name = 'screenB';
  static const String path = '/b';
}

class ScreenCRoute {
  static const String name = 'screenC';
  static const String path = '/c';
}
