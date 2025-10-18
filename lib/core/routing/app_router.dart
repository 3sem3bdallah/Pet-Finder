import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../di/dependency_injection.dart';
import 'routes.dart';
import '../widgets/main_screen.dart';
import '../../features/favourite/presentation/controller/favorite_cubit.dart';
import '../../features/home/domain/entities/breed_entity.dart';
import '../../features/home/presentation/ui/pet_details_screen.dart';
import '../../features/onboarding/presentation/ui/onboarding_screen.dart';

class AppRouter {
  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.onBoardingScreen:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case Routes.mainScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider<FavoriteCubit>(
            create: (context) => getIt<FavoriteCubit>(),
            child: const MainScreen(),
          ),
        );

      case Routes.petDetailsScreen:
        final pet = settings.arguments as BreedEntity;
        return MaterialPageRoute(builder: (_) => PetDetailsScreen(pet: pet));
      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('No route defined'))),
        );
    }
  }
}
