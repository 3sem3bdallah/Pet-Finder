import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/helpers/spacing.dart';
import '../controller/favorite_cubit.dart';
import 'widgets/favorite_category_list.dart';
import 'widgets/favorite_header.dart';
import 'widgets/favorite_pets_grid.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  @override
  initState() {
    super.initState();
    context.read<FavoriteCubit>().getFavorites();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FavoriteHeader(),
          verticalSpace(20),
          const FavoriteCategoriesList(),
          verticalSpace(22),
          Expanded(child: FavoritePetsGrid()),
        ],
      ),
    );
  }
}
