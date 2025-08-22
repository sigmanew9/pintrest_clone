import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '../models/pin_model.dart';
import 'pin_card.dart';

class PinterestGrid extends StatelessWidget {
  const PinterestGrid({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample data for the grid
    final List<Pin> pins = [
      Pin(imageUrl: 'https://picsum.photos/id/10/200/300', title: 'Al Pacino'),
      Pin(imageUrl: 'https://picsum.photos/id/20/200/250', title: 'On the Coast'),
      Pin(imageUrl: 'https://picsum.photos/id/30/200/400', title: 'Alain Delon'),
      Pin(imageUrl: 'https://picsum.photos/id/40/200/350', title: 'Succession'),
      Pin(imageUrl: 'https://picsum.photos/id/50/200/320', title: 'Mountain View'),
      Pin(imageUrl: 'https://picsum.photos/id/60/200/280', title: 'City Lights'),
    ];

    return MasonryGridView.count(
      crossAxisCount: 2,
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
      itemCount: pins.length,
      itemBuilder: (context, index) {
        return PinCard(pin: pins[index]);
      },
      padding: const EdgeInsets.all(8.0),
    );
  }
}
