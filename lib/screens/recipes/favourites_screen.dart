
import 'package:material_ui/material_ui.dart';

class FavouritesScreen extends StatelessWidget {
  const FavouritesScreen({super.key});

  // Temporary sample favourites.
  // Later, these will come from Firestore.
  static const List<Map<String, dynamic>> _favourites = [
    {
      'title': 'Chicken Fried Rice',
      'category': 'Lunch',
      'time': '25 min',
      'icon': Icons.rice_bowl,
      'color': Color(0xFFFFE0B2),
    },
    {
      'title': 'Chocolate Cake',
      'category': 'Dessert',
      'time': '45 min',
      'icon': Icons.cake,
      'color': Color(0xFFEAD7C5),
    },
    {
      'title': 'Creamy Pasta',
      'category': 'Dinner',
      'time': '30 min',
      'icon': Icons.dinner_dining,
      'color': Color(0xFFFFDCCB),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF9F2),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF9F2),
        elevation: 0,
        title: const Text(
          'My Favourites',
          style: TextStyle(
            color: Color(0xFF3D3028),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Your Saved Recipes ❤️',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF3D3028),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'All your favourite recipes in one place.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 22),

            Expanded(
              child: ListView.separated(
                itemCount: _favourites.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: 14),
                itemBuilder: (context, index) {
                  final recipe = _favourites[index];

                  return Card(
                    color: Colors.white,
                    elevation: 2,
                    clipBehavior: Clip.antiAlias,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 105,
                          height: 110,
                          color: recipe['color'],
                          child: Icon(
                            recipe['icon'],
                            size: 48,
                            color: const Color(0xFF8B5E3C),
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  recipe['title'],
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF3D3028),
                                  ),
                                ),
                                const SizedBox(height: 7),
                                Text(
                                  recipe['category'],
                                  style: const TextStyle(
                                    color: Colors.grey,
                                  ),
                                ),
                                const SizedBox(height: 7),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.access_time,
                                      size: 15,
                                      color: Colors.grey,
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      recipe['time'],
                                      style: const TextStyle(
                                        color: Colors.grey,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.all(12),
                          child: Icon(
                            Icons.favorite,
                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
