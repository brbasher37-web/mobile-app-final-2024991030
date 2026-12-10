import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import '../widgets/error_view.dart';

class MealDetailScreen extends StatefulWidget {
  final String mealId;

  const MealDetailScreen({super.key, required this.mealId});

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final MealApi _api = MealApi();
  late Future<Meal?> _future;

  @override
  void initState() {
    super.initState();
    _future = _api.fetchMealById(widget.mealId);
  }

  void _retry() {
    setState(() {
      _future = _api.fetchMealById(widget.mealId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipe'),
        // The favorite (heart) button will be added here in Block 4
      ),
      body: FutureBuilder<Meal?>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return ErrorView(
              message:
                  'Could not load the recipe.\nCheck your internet connection.',
              onRetry: _retry,
            );
          }
          final meal = snapshot.data;
          if (meal == null) {
            return const Center(child: Text('Meal not found.'));
          }
          return _buildDetails(meal);
        },
      ),
    );
  }

  Widget _buildDetails(Meal meal) {
    return ListView(
      children: [
        Image.network(
          meal.thumbnail,
          height: 250,
          width: double.infinity,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => const SizedBox(
            height: 250,
            child: Icon(Icons.broken_image, size: 80),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                meal.name,
                style: Theme.of(context).textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  if (meal.category != null)
                    Chip(
                      avatar: const Icon(Icons.restaurant_menu, size: 18),
                      label: Text(meal.category!),
                    ),
                  if (meal.area != null)
                    Chip(
                      avatar: const Icon(Icons.public, size: 18),
                      label: Text(meal.area!),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                'Ingredients',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              for (final item in meal.ingredients)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('•  '),
                      Expanded(child: Text(item)),
                    ],
                  ),
                ),
              const SizedBox(height: 16),
              Text(
                'Instructions',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(meal.instructions ?? 'No instructions available.'),
            ],
          ),
        ),
      ],
    );
  }
}
