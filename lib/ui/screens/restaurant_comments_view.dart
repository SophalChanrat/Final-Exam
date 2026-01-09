import 'package:code/models/restaurant.dart';
import 'package:code/models/restaurant_comment.dart';
import 'package:code/ui/screens/restaurant_comments_form.dart';
import 'package:code/ui/theme.dart';
import 'package:code/ui/widgets/chip/restaurant_comment.dart';
import 'package:code/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:code/ui/widgets/chip/stars_chip.dart';
import 'package:flutter/material.dart';

class RestaurantCommentsView extends StatefulWidget {
  const RestaurantCommentsView({super.key, required this.restaurant});
  final Restaurant restaurant;

  @override
  State<RestaurantCommentsView> createState() => _RestaurantCommentsViewState();
}

class _RestaurantCommentsViewState extends State<RestaurantCommentsView> {
  double getAverageStars() {
    if (widget.restaurant.comments.isEmpty) return 0;
    double total = widget.restaurant.comments.fold(0.0, (sum, c) => sum + c.stars);
    return total / widget.restaurant.comments.length;
  }

  void _navigateToAddComment() async {
    final result = await Navigator.push<RestaurantComment>(
      context,
      MaterialPageRoute(
        builder: (context) => const RestaurantCommentsForm(),
      ),
    );

    if (result != null) {
      setState(() {
        widget.restaurant.comments.add(result);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      ),
      body: Column(
        children: [
          Container(
            color: AppColors.main,
            width: double.infinity,
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Text(
                      widget.restaurant.name,
                      style: TextStyle(fontSize: AppTexts.large),
                    ),
                    Text(
                      widget.restaurant.address,
                      style: TextStyle(fontSize: AppTexts.normal),
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        RestaurantTypeChip(type: widget.restaurant.type),
                        const SizedBox(width: 8),
                        StarsChip(stars: getAverageStars()),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: widget.restaurant.comments.isEmpty
                ? const Center(child: Text('No comments yet'))
                : ListView.builder(
                    itemCount: widget.restaurant.comments.length,
                    itemBuilder: (context, index) {
                      return RestaurantCommentWidget(
                        comment: widget.restaurant.comments[index],
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToAddComment,
        backgroundColor: AppColors.main,
        child: const Icon(Icons.add),
      ),
    );
  }
}