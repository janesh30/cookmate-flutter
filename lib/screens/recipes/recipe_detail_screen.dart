
import 'package:material_ui/material_ui.dart';

class RecipeDetailScreen extends StatefulWidget {
  final Map<String, dynamic> recipe;

  const RecipeDetailScreen({
    super.key,
    required this.recipe,
  });

  @override
  State<RecipeDetailScreen> createState() =>
      _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
  bool _isFavourite = false;

  late List<String> _ingredients;
  late List<String> _steps;
  late List<bool> _checkedIngredients;

  @override
  void initState() {
    super.initState();

    // Temporary recipe data for testing.
    // Later, these will come from Firestore.
    final title = widget.recipe['title'];

    if (title == 'Chicken Fried Rice') {
      _ingredients = [
        '2 cups of rice',
        '200g chicken breast',
        '1 onion, chopped',
        '2 cloves of garlic',
        '2 tablespoons of soy sauce',
        '1 egg',
        'Salt and pepper',
      ];

      _steps = [
        'Prepare and chop all the ingredients.',
        'Heat oil in a pan over medium heat.',
        'Add garlic and onion. Cook until fragrant.',
        'Add the chicken and cook thoroughly.',
        'Add the rice and soy sauce. Mix well.',
        'Add the egg and stir until cooked.',
        'Season with salt and pepper. Serve hot.',
      ];
    } else if (title == 'Pancakes') {
      _ingredients = [
        '1 cup of all-purpose flour',
        '1 tablespoon of sugar',
        '1 teaspoon of baking powder',
        '1 egg',
        '3/4 cup of milk',
        '2 tablespoons of melted butter',
      ];

      _steps = [
        'Mix flour, sugar and baking powder.',
        'Add egg, milk and melted butter.',
        'Whisk until the batter is smooth.',
        'Heat a lightly greased pan.',
        'Pour batter into the pan.',
        'Flip when bubbles appear and cook the other side.',
        'Serve with your favourite toppings.',
      ];
    } else if (title == 'Creamy Pasta') {
      _ingredients = [
        '200g of pasta',
        '1/2 cup of cooking cream',
        '2 cloves of garlic',
        '1 tablespoon of butter',
        'Parmesan cheese',
        'Salt and pepper',
      ];

      _steps = [
        'Boil pasta until tender.',
        'Melt butter in a pan.',
        'Add garlic and cook until fragrant.',
        'Pour in the cooking cream.',
        'Add cheese and seasonings.',
        'Mix in the cooked pasta.',
        'Serve warm.',
      ];
    } else {
      _ingredients = [
        '1 cup of flour',
        '1/2 cup of sugar',
        '2 eggs',
        '1/2 cup of butter',
        '1/2 cup of milk',
        '1 teaspoon of baking powder',
      ];

      _steps = [
        'Preheat the oven.',
        'Mix flour, sugar and baking powder.',
        'Add eggs, butter and milk.',
        'Mix until the batter is smooth.',
        'Pour into a baking pan.',
        'Bake until fully cooked.',
        'Allow to cool before serving.',
      ];
    }

    _checkedIngredients =
        List<bool>.filled(_ingredients.length, false);
  }

  @override
  Widget build(BuildContext context) {
    final recipe = widget.recipe;

    final checkedCount =
        _checkedIngredients.where((checked) => checked).length;

    final progress = checkedCount / _ingredients.length;

    return Scaffold(
      backgroundColor: const Color(0xFFFFF9F2),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF9F2),
        elevation: 0,
        iconTheme: const IconThemeData(
          color: Color(0xFF3D3028),
        ),
        title: const Text(
          'Recipe Details',
          style: TextStyle(
            color: Color(0xFF3D3028),
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                _isFavourite = !_isFavourite;
              });
            },
            icon: Icon(
              _isFavourite ? Icons.favorite : Icons.favorite_border,
              color: _isFavourite ? Colors.red : Colors.grey,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 190,
              width: double.infinity,
              decoration: BoxDecoration(
                color: recipe['color'],
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(
                recipe['icon'],
                size: 95,
                color: const Color(0xFF8B5E3C),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              recipe['title'],
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF3D3028),
              ),
            ),

            const SizedBox(height: 10),

            Wrap(
              spacing: 18,
              runSpacing: 10,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.category_outlined,
                      size: 18,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 6),
                    Text(recipe['category']),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.access_time,
                      size: 18,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 6),
                    Text(recipe['time']),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 28),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Ingredients',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF3D3028),
                  ),
                ),
                Text(
                  '$checkedCount/${_ingredients.length} completed',
                  style: const TextStyle(
                    color: Color(0xFFE58B35),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.grey.shade300,
              color: const Color(0xFFE58B35),
              minHeight: 8,
              borderRadius: BorderRadius.circular(10),
            ),

            const SizedBox(height: 12),

            ...List.generate(_ingredients.length, (index) {
              return CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                activeColor: const Color(0xFFE58B35),
                title: Text(
                  _ingredients[index],
                  style: TextStyle(
                    decoration: _checkedIngredients[index]
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                    color: _checkedIngredients[index]
                        ? Colors.grey
                        : const Color(0xFF3D3028),
                  ),
                ),
                value: _checkedIngredients[index],
                onChanged: (value) {
                  setState(() {
                    _checkedIngredients[index] = value ?? false;
                  });
                },
              );
            }),

            const SizedBox(height: 25),

            const Text(
              'Cooking Instructions',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: Color(0xFF3D3028),
              ),
            ),

            const SizedBox(height: 15),

            ...List.generate(_steps.length, (index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 15),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundColor: const Color(0xFFE58B35),
                      child: Text(
                        '${index + 1}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 5),
                        child: Text(
                          _steps[index],
                          style: const TextStyle(
                            fontSize: 15,
                            height: 1.5,
                            color: Color(0xFF3D3028),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
