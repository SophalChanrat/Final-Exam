import 'package:code/ui/screens/restaurant_comments_view.dart';
import 'package:code/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:code/ui/widgets/chip/stars_chip.dart';
import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../../models/restaurant_type.dart';
import '../theme.dart';

class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants});

  final List<Restaurant> restaurants;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  bool isChecked = false;

  double getAverageStars(Restaurant restaurant) {
    if (restaurant.comments.isEmpty) return 0;
    double total = restaurant.comments.fold(0.0, (sum, c) => sum + c.stars);
    return total / restaurant.comments.length;
  }

  List<Restaurant> get filteredRestaurants {
    if (isChecked) {
      return widget.restaurants
          .where((r) => r.type == RestaurantType.khmer)
          .toList();
    }
    return widget.restaurants;
  }

  void _navigateToComments(Restaurant restaurant) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RestaurantCommentsView(restaurant: restaurant),
      ),
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),
      body: Column(
        children: [
          Row(
            children: [
              Checkbox(
                value: isChecked,
                onChanged: (bool? value) {
                  setState(() {
                    isChecked = value ?? false;
                  });
                },
              ),
              const Text("Show only Khmer restaurants"),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredRestaurants.length,
              itemBuilder: (context, index) {
                final restaurant = filteredRestaurants[index];
                return GestureDetector(
                  onTap: () => _navigateToComments(restaurant),
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.grey[200],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          restaurant.name,
                          style: TextStyle(fontSize: AppTexts.normal),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            StarsChip(stars: getAverageStars(restaurant)),
                            const SizedBox(width: 8),
                            RestaurantTypeChip(type: restaurant.type),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}