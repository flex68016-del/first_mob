import 'package:material_ui/material_ui.dart';

const ivory = Color(0xFFF7F3E8);
const forest = Color(0xFF173B36);
const terracotta = Color(0xFFC86B4A);
const sun = Color(0xFFF2C14E);
const sand = Color(0xFFE5D8B7);
const ink = Color(0xFF1D2725);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: forest,
          surface: ivory,
          primary: forest,
        ),
        scaffoldBackgroundColor: ivory,
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            fontFamily: 'Georgia',
            color: ivory,
            fontWeight: FontWeight.w700,
          ),
          titleLarge: TextStyle(
            fontFamily: 'Georgia',
            color: ink,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      home: const ProductCatalogScreen(),
    );
  }
}

class Product {
  final String title;
  final String description;
  final String price;
  final double rating;
  final int reviewsCount;
  final String category;
  final String imageUrl;

  const Product({
    required this.title,
    required this.description,
    required this.price,
    required this.rating,
    required this.reviewsCount,
    required this.category,
    required this.imageUrl,
  });
}

class ProductCatalogScreen extends StatefulWidget {
  const ProductCatalogScreen({super.key});

  @override
  State<ProductCatalogScreen> createState() => _ProductCatalogScreenState();
}

class _ProductCatalogScreenState extends State<ProductCatalogScreen> {
  String selectedCategory = 'Tout';

  final List<String> categories = const [
    'Tout',
    'Électronique',
    'Mode',
    'Maison',
    'Sport',
  ];

  final List<Product> allProducts = const [
    Product(
      title: 'Casque Audio Pro',
      description: 'Son haute fidélité & réduction de bruit active',
      price: '45 000 FCFA',
      rating: 4.8,
      reviewsCount: 120,
      category: 'Électronique',
      imageUrl: 'https://picsum.photos/id/1/300/300',
    ),
    Product(
      title: 'Montre Connectée',
      description: 'Suivi sportif, rythme cardiaque & notifications',
      price: '30 000 FCFA',
      rating: 4.7,
      reviewsCount: 85,
      category: 'Électronique',
      imageUrl: 'https://picsum.photos/id/26/300/300',
    ),
    Product(
      title: 'Sac à Dos Urbain',
      description: 'Compartiment PC 15" & poches étanches',
      price: '18 500 FCFA',
      rating: 4.6,
      reviewsCount: 54,
      category: 'Mode',
      imageUrl: 'https://picsum.photos/id/180/300/300',
    ),
    Product(
      title: 'Lampe de Bureau LED',
      description: 'Éclairage ajustable et port de charge USB intégré',
      price: '12 000 FCFA',
      rating: 4.9,
      reviewsCount: 42,
      category: 'Maison',
      imageUrl: 'https://picsum.photos/id/201/300/300',
    ),
  ];

  Color categoryColor(String category) {
    switch (category) {
      case 'Électronique':
        return forest;
      case 'Mode':
        return terracotta;
      case 'Maison':
        return sun;
      case 'Sport':
        return forest;
      default:
        return sand;
    }
  }

  @override
  Widget build(BuildContext context) {
    final displayedProducts = selectedCategory == 'Tout'
        ? allProducts
        : allProducts
            .where((product) => product.category == selectedCategory)
            .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: ivory,
        surfaceTintColor: Colors.transparent,
        foregroundColor: ink,
        toolbarHeight: 72,
        leading: IconButton(
          tooltip: 'Menu',
          onPressed: () {},
          icon: const Icon(Icons.menu_rounded),
        ),
        title: const Text(
          'Catalogue',
          style: TextStyle(
            fontFamily: 'Georgia',
            fontWeight: FontWeight.w700,
            fontSize: 24,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Rechercher',
            onPressed: () {},
            icon: const Icon(Icons.search_rounded),
          ),
          IconButton(
            tooltip: 'Voir le panier',
            onPressed: () {},
            icon: const Icon(Icons.shopping_bag_outlined),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 700;
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1180),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(isWide ? 28 : 20),
                      decoration: BoxDecoration(
                        color: forest,
                        borderRadius: BorderRadius.circular(28),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Le bon choix,\nau bon endroit.',
                                  style: TextStyle(
                                    fontFamily: 'Georgia',
                                    color: ivory,
                                    fontSize: isWide ? 38 : 30,
                                    height: 1.05,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                const Text(
                                  'Des essentiels utiles, choisis pour votre quotidien.',
                                  style: TextStyle(
                                    color: Color(0xFFD9E2D9),
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (isWide)
                            Container(
                              width: 86,
                              height: 86,
                              decoration: const BoxDecoration(
                                color: sun,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.shopping_basket_outlined,
                                color: forest,
                                size: 42,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 58,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: categories.length,
                      itemBuilder: (context, index) {
                        final category = categories[index];
                        final selected = category == selectedCategory;
                        final color = categoryColor(category);
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(category),
                            selected: selected,
                            onSelected: (_) {
                              setState(() {
                                selectedCategory = category;
                              });
                            },
                            selectedColor: color,
                            backgroundColor: Colors.white,
                            side: BorderSide(
                              color: selected ? color : sand,
                            ),
                            labelStyle: TextStyle(
                              color: selected
                                  ? (category == 'Maison' ? ink : Colors.white)
                                  : ink,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  Expanded(
                    child: GridView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                      itemCount: displayedProducts.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: isWide ? 2 : 1,
                        crossAxisSpacing: 14,
                        mainAxisSpacing: 14,
                        childAspectRatio: isWide ? 3.05 : 2.15,
                      ),
                      itemBuilder: (context, index) {
                        return ProductCard(
                          product: displayedProducts[index],
                          categoryColor: categoryColor(
                            displayedProducts[index].category,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class ProductCard extends StatefulWidget {
  final Product product;
  final Color categoryColor;

  const ProductCard({
    super.key,
    required this.product,
    required this.categoryColor,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 14 * (1 - value)),
            child: child,
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: const Color(0xFFE8DFC9)),
          boxShadow: const [
            BoxShadow(
              color: Color(0x120F2A25),
              blurRadius: 18,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 118,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        color: widget.categoryColor.withValues(alpha: 0.16),
                        child: Image.network(
                          widget.product.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: widget.categoryColor.withValues(alpha: 0.18),
                              child: Icon(
                                Icons.shopping_bag_outlined,
                                color: widget.categoryColor,
                                size: 42,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    Positioned(
                      left: 8,
                      top: 8,
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: widget.categoryColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            widget.product.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontFamily: 'Georgia',
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: ink,
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: isFavorite
                              ? 'Retirer des favoris'
                              : 'Ajouter aux favoris',
                          visualDensity: VisualDensity.compact,
                          onPressed: () {
                            setState(() {
                              isFavorite = !isFavorite;
                            });
                          },
                          icon: Icon(
                            isFavorite
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            color: isFavorite ? terracotta : ink,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      widget.product.description,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF66736F),
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      widget.product.price,
                      style: const TextStyle(
                        color: forest,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          color: sun,
                          size: 17,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          '${widget.product.rating} ',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          '(${widget.product.reviewsCount} avis)',
                          style: const TextStyle(
                            color: Color(0xFF66736F),
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Align(
                      alignment: Alignment.centerRight,
                      child: OutlinedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                '${widget.product.title} ajouté au panier',
                              ),
                            ),
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: forest,
                          side: const BorderSide(color: sand),
                          visualDensity: VisualDensity.compact,
                        ),
                        child: const Text('Ajouter'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
