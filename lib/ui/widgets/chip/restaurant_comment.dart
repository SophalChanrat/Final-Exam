import 'package:code/models/restaurant_comment.dart';
import 'package:code/ui/theme.dart';
import 'package:flutter/material.dart';

class RestaurantCommentWidget extends StatelessWidget {
  final RestaurantComment comment;

  const RestaurantCommentWidget({super.key, required this.comment});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.grey[200],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              comment.feedback,
              style: TextStyle(fontSize: AppTexts.normal),
            ),
          ),
          Text(
            '${comment.stars}',
            style: TextStyle(fontSize: AppTexts.normal),
          ),
        ],
      ),
    );
  }
}