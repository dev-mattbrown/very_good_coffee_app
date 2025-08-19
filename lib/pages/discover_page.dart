import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../logic/coffee_cubit/coffee_cubit.dart';
import '../logic/coffee_cubit/coffee_state.dart';
import '../logic/favorites_cubit/favorites_cubit.dart';

class DiscoverPage extends StatefulWidget {
  const DiscoverPage({super.key});

  @override
  State<DiscoverPage> createState() => _DiscoverPageState();
}

class _DiscoverPageState extends State<DiscoverPage> {
  String? lastUrl;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CoffeeCubit, CoffeeState>(
      listener: (context, state) {
        if (state is CoffeeSuccess) {
          lastUrl = state.url;
        }
        if (state is CoffeeFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Theme.of(context).colorScheme.error,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          );
        }
      },
      builder: (context, state) {
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Theme.of(context).colorScheme.surface,
                Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.3),
              ],
            ),
          ),
          child: SafeArea(child: _buildContent(context, state)),
        );
      },
    );
  }

  Widget _buildContent(BuildContext context, CoffeeState state) {
    if (state is CoffeeSuccess) {
      return _buildSuccessState(context, state.url);
    } else if (state is CoffeeLoading && lastUrl != null) {
      return Stack(
        children: [
          _buildSuccessState(context, lastUrl!),
          Container(
            color: Colors.black.withOpacity(0.3),
            child: _buildLoadingState(),
          ),
        ],
      );
    } else if (state is CoffeeLoading) {
      return _buildLoadingState();
    } else {
      return _buildInitialState(context);
    }
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.brown.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const CircularProgressIndicator(
              strokeWidth: 3,
              color: Colors.brown,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Brewing your coffee...',
            style: TextStyle(
              fontSize: 16,
              color: Colors.brown.shade700,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuccessState(BuildContext context, String url) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Text(
            'Discover Coffee',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.brown.shade800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Find your perfect cup',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: Colors.brown.shade600),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: Hero(
              tag: 'coffee-image-$url',
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.brown.withOpacity(0.2),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: CachedNetworkImage(
                    imageUrl: url,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    placeholder: (_, __) => Container(
                      decoration: BoxDecoration(
                        color: Colors.brown.shade50,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: const Center(
                        child: CircularProgressIndicator(
                          color: Colors.brown,
                          strokeWidth: 3,
                        ),
                      ),
                    ),
                    errorWidget: (_, __, ___) => Container(
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.coffee,
                            size: 64,
                            color: Colors.brown.shade300,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Failed to load coffee',
                            style: TextStyle(
                              color: Colors.brown.shade600,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),
          _buildActionButtons(context, url),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, String url) {
    return Row(
      children: [
        Expanded(
          child: FilledButton.icon(
            onPressed: () => context.read<CoffeeCubit>().fetch(),
            icon: const Icon(Icons.refresh_rounded),
            label: const Text('New Coffee'),
            style: FilledButton.styleFrom(
              backgroundColor: Colors.brown.shade100,
              foregroundColor: Colors.brown.shade700,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: FilledButton.icon(
            onPressed: () => _saveCoffeeToFavorites(context, url),
            icon: const Icon(Icons.favorite_rounded),
            label: const Text('Save'),
            style: FilledButton.styleFrom(
              backgroundColor: Colors.brown,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInitialState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.brown.withOpacity(0.1),
              borderRadius: BorderRadius.circular(32),
            ),
            child: Icon(
              Icons.coffee_rounded,
              size: 64,
              color: Colors.brown.shade600,
            ),
          ),
          const SizedBox(height: 32),
          Text(
            'Welcome to Coffee Discovery',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.brown.shade800,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            'Start your journey to find the perfect coffee',
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(color: Colors.brown.shade600),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          FilledButton.icon(
            onPressed: () => context.read<CoffeeCubit>().fetch(),
            icon: const Icon(Icons.play_arrow_rounded),
            label: const Text('Start Discovering'),
            style: FilledButton.styleFrom(
              backgroundColor: Colors.brown,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _saveCoffeeToFavorites(BuildContext context, String url) async {
    final result = await context.read<FavoritesCubit>().save(url);

    if (context.mounted) {
      final message = result != null ? 'Added to favorites!' : 'Failed to save';
      final backgroundColor = result != null
          ? Colors.green
          : Theme.of(context).colorScheme.error;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(
                result != null ? Icons.check_circle : Icons.error,
                color: Colors.white,
              ),
              const SizedBox(width: 12),
              Text(message),
            ],
          ),
          backgroundColor: backgroundColor,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }
}
