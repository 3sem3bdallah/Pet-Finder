import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/dependency_injection.dart';
import '../../../../core/helpers/spacing.dart';
import '../controller/home_cubit.dart';
import 'widgets/category_section.dart';
import 'widgets/custom_search_bar.dart';
import 'widgets/home_header.dart';
import 'widgets/pets_list.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<HomeCubit>(
      create: (context) => getIt<HomeCubit>()..getBreeds(),
      child: Scaffold(
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HomeHeader(),
              verticalSpace(20),
              const CustomSearchBar(),
              verticalSpace(20),
              const CategoriesSection(),
              verticalSpace(23),
              Expanded(child: PetsList()),
            ],
          ),
        ),
      ),
    );
  }
}
