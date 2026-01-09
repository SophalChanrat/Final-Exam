import 'package:code/models/restaurant_comment.dart';
import 'package:flutter/material.dart';

class RestaurantCommentsForm extends StatefulWidget {
  const RestaurantCommentsForm({super.key});

  @override
  State<RestaurantCommentsForm> createState() => _RestaurantCommentsFormState();
}

class _RestaurantCommentsFormState extends State<RestaurantCommentsForm> {
  final _feedbackController = TextEditingController();
  int _selectedStars = 0;
  String? _errorText;

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  void _onCancel() {
    Navigator.pop(context);
  }

  void _onComment() {
    if (_feedbackController.text.isEmpty) {
      setState(() {
        _errorText = 'Enter your feedback';
      });
      return;
    }
    
    final comment = RestaurantComment(
      feedback: _feedbackController.text,
      stars: _selectedStars,
    );
    Navigator.pop(context, comment);
  }

  void _setStars(int? value) {
    setState(() {
      _selectedStars = value ?? 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('How was your dinner?'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButton<int>(
              value: _selectedStars,
              isExpanded: true,
              items: List.generate(6, (index) {
                return DropdownMenuItem<int>(
                  value: index,
                  child: Text('$index'),
                );
              }),
              onChanged: _setStars,
            ),
            
            TextField(
              controller: _feedbackController,
              decoration: InputDecoration(
                label: const Text('Any feedback?'),
                errorText: _errorText,
              ),
              maxLength: 50,
              onChanged: (value) {
                if (_errorText != null) {
                  setState(() {
                    _errorText = null;
                  });
                }
              },
            ),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _onCancel,
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _onComment,
                    child: const Text('Comment'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}