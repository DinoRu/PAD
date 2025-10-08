// ========================================
// FICHIER: lib/core/widgets/category_cards.dart
// ========================================

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_animate/flutter_animate.dart';

// ========================================
// DESIGN 1: Cards avec overlay gradient (Airbnb style)
// ========================================

class CategoryCardsDesign1 extends StatefulWidget {
  const CategoryCardsDesign1({super.key});

  @override
  State<CategoryCardsDesign1> createState() => _CategoryCardsDesign1State();
}

class _CategoryCardsDesign1State extends State<CategoryCardsDesign1> {
  String _selectedCategory = 'Tous';

  final List<Map<String, dynamic>> _categories = [
    {
      'name': 'Tous',
      'image':
          'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?q=80&w=400',
      'count': '250+',
    },
    {
      'name': 'Maisons',
      'image':
          'https://images.unsplash.com/photo-1568605114967-8130f3a36994?q=80&w=400',
      'count': '120',
    },
    {
      'name': 'Appartements',
      'image':
          'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?q=80&w=400',
      'count': '85',
    },
    {
      'name': 'Villas',
      'image':
          'https://images.unsplash.com/photo-1613490493576-7fde63acd811?q=80&w=400',
      'count': '45',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Explorer par type',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2E3E5C),
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'Voir tout',
                  style: TextStyle(
                    color: Color(0xFF4A90E2),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 15),
        SizedBox(
          height: 140,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              final category = _categories[index];
              final isSelected = _selectedCategory == category['name'];

              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedCategory = category['name'];
                  });
                  HapticFeedback.lightImpact();
                },
                child:
                    AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          width: 120,
                          margin: const EdgeInsets.only(right: 15),
                          transform: isSelected
                              ? Matrix4.translationValues(0, -5, 0)
                              : Matrix4.identity(),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: isSelected
                                    ? const Color(0xFF4A90E2).withOpacity(0.4)
                                    : Colors.black.withOpacity(0.1),
                                blurRadius: isSelected ? 20 : 10,
                                offset: Offset(0, isSelected ? 10 : 5),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                // Image
                                CachedNetworkImage(
                                  imageUrl: category['image'],
                                  fit: BoxFit.cover,
                                ),

                                // Gradient overlay
                                Container(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Colors.transparent,
                                        Colors.black.withOpacity(0.8),
                                      ],
                                    ),
                                  ),
                                ),

                                // Selection overlay
                                if (isSelected)
                                  Container(
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 3,
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                      color: const Color(
                                        0xFF4A90E2,
                                      ).withOpacity(0.2),
                                    ),
                                  ),

                                // Content
                                Positioned(
                                  bottom: 15,
                                  left: 15,
                                  right: 15,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        category['name'],
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        '${category['count']} propriétés',
                                        style: TextStyle(
                                          color: Colors.white.withOpacity(0.8),
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                        .animate()
                        .fadeIn(duration: 500.ms, delay: (100 * index).ms)
                        .slideX(begin: 0.2, end: 0, delay: (100 * index).ms),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ========================================
// DESIGN 2: Cards minimalistes avec icônes (Booking style)
// ========================================

class CategoryCardsDesign2 extends StatefulWidget {
  const CategoryCardsDesign2({super.key});

  @override
  State<CategoryCardsDesign2> createState() => _CategoryCardsDesign2State();
}

class _CategoryCardsDesign2State extends State<CategoryCardsDesign2> {
  String _selectedCategory = 'Maisons';

  final List<Map<String, dynamic>> _categories = [
    {
      'name': 'Maisons',
      'icon': Icons.home_rounded,
      'color': const Color(0xFF4A90E2),
      'image':
          'https://images.unsplash.com/photo-1572120360610-d971b9d7767c?q=80&w=400',
    },
    {
      'name': 'Appartements',
      'icon': Icons.apartment_rounded,
      'color': const Color(0xFF9C27B0),
      'image':
          'https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?q=80&w=400',
    },
    {
      'name': 'Villas',
      'icon': Icons.villa_rounded,
      'color': const Color(0xFFFF6B35),
      'image':
          'https://images.unsplash.com/photo-1613490493576-7fde63acd811?q=80&w=400',
    },
    {
      'name': 'Studios',
      'icon': Icons.meeting_room_rounded,
      'color': const Color(0xFF00BFA5),
      'image':
          'https://images.unsplash.com/photo-1536376072261-38c75010e6c9?q=80&w=400',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final category = _categories[index];
          final isSelected = _selectedCategory == category['name'];

          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedCategory = category['name'];
              });
              HapticFeedback.lightImpact();
            },
            child:
                Container(
                      width: 90,
                      margin: const EdgeInsets.only(right: 12),
                      child: Column(
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            width: 70,
                            height: 70,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              image: DecorationImage(
                                image: CachedNetworkImageProvider(
                                  category['image'],
                                ),
                                fit: BoxFit.cover,
                                colorFilter: isSelected
                                    ? null
                                    : ColorFilter.mode(
                                        Colors.black.withOpacity(0.3),
                                        BlendMode.darken,
                                      ),
                              ),
                              border: isSelected
                                  ? Border.all(
                                      color: category['color'],
                                      width: 3,
                                    )
                                  : null,
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  isSelected ? 17 : 20,
                                ),
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    category['color'].withOpacity(
                                      isSelected ? 0.8 : 0.6,
                                    ),
                                  ],
                                ),
                              ),
                              child: Icon(
                                category['icon'],
                                color: Colors.white,
                                size: isSelected ? 32 : 28,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            category['name'],
                            style: TextStyle(
                              fontSize: 13,
                              color: isSelected
                                  ? category['color']
                                  : const Color(0xFF2E3E5C),
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.w500,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    )
                    .animate()
                    .fadeIn(duration: 400.ms, delay: (80 * index).ms)
                    .scale(delay: (80 * index).ms, curve: Curves.easeOutBack),
          );
        },
      ),
    );
  }
}

// ========================================
// DESIGN 3: Cards larges avec statistiques (Premium)
// ========================================

class CategoryCardsDesign3 extends StatefulWidget {
  const CategoryCardsDesign3({super.key});

  @override
  State<CategoryCardsDesign3> createState() => _CategoryCardsDesign3State();
}

class _CategoryCardsDesign3State extends State<CategoryCardsDesign3> {
  String _selectedCategory = 'Maisons de luxe';

  final List<Map<String, dynamic>> _categories = [
    {
      'name': 'Maisons de luxe',
      'image':
          'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?q=80&w=600',
      'price': 'À partir de 800k',
      'new': 12,
      'trending': true,
    },
    {
      'name': 'Penthouses',
      'image':
          'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?q=80&w=600',
      'price': 'À partir de 1.2M',
      'new': 5,
      'trending': true,
    },
    {
      'name': 'Villas bord de mer',
      'image':
          'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?q=80&w=600',
      'price': 'À partir de 1.5M',
      'new': 8,
      'trending': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            'Collections Premium',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2E3E5C),
            ),
          ),
        ),
        const SizedBox(height: 15),
        SizedBox(
          height: 180,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              final category = _categories[index];
              final isSelected = _selectedCategory == category['name'];

              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedCategory = category['name'];
                  });
                  HapticFeedback.mediumImpact();
                },
                child:
                    AnimatedContainer(
                          duration: const Duration(milliseconds: 400),
                          width: 280,
                          margin: const EdgeInsets.only(right: 20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [
                              BoxShadow(
                                color: isSelected
                                    ? const Color(0xFF4A90E2).withOpacity(0.3)
                                    : Colors.black.withOpacity(0.08),
                                blurRadius: isSelected ? 25 : 15,
                                offset: Offset(0, isSelected ? 12 : 8),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(24),
                            child: Stack(
                              children: [
                                // Image de fond
                                Positioned.fill(
                                  child: CachedNetworkImage(
                                    imageUrl: category['image'],
                                    fit: BoxFit.cover,
                                  ),
                                ),

                                // Gradient overlay
                                Container(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        Colors.black.withOpacity(0.2),
                                        Colors.black.withOpacity(0.7),
                                      ],
                                    ),
                                  ),
                                ),

                                // Selection effect
                                if (isSelected)
                                  Container(
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: const Color(0xFF4A90E2),
                                        width: 3,
                                      ),
                                      borderRadius: BorderRadius.circular(24),
                                    ),
                                  ),

                                // Content
                                Padding(
                                  padding: const EdgeInsets.all(20),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      // Badges
                                      Row(
                                        children: [
                                          if (category['trending'])
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 10,
                                                    vertical: 5,
                                                  ),
                                              decoration: BoxDecoration(
                                                color: const Color(0xFFFF6B35),
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                              ),
                                              child: const Row(
                                                children: [
                                                  Icon(
                                                    Icons.trending_up_rounded,
                                                    size: 14,
                                                    color: Colors.white,
                                                  ),
                                                  SizedBox(width: 4),
                                                  Text(
                                                    'Tendance',
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 11,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          if (category['new'] > 0) ...[
                                            const SizedBox(width: 8),
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 10,
                                                    vertical: 5,
                                                  ),
                                              decoration: BoxDecoration(
                                                color: const Color(0xFF00BFA5),
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                              ),
                                              child: Text(
                                                '+${category['new']} nouveaux',
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 11,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ],
                                      ),
                                      const Spacer(),

                                      // Title
                                      Text(
                                        category['name'],
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 8),

                                      // Price
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            category['price'],
                                            style: TextStyle(
                                              color: Colors.white.withOpacity(
                                                0.9,
                                              ),
                                              fontSize: 16,
                                            ),
                                          ),
                                          Container(
                                            padding: const EdgeInsets.all(8),
                                            decoration: BoxDecoration(
                                              color: Colors.white.withOpacity(
                                                0.2,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: const Icon(
                                              Icons.arrow_forward_rounded,
                                              color: Colors.white,
                                              size: 18,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                        .animate()
                        .fadeIn(duration: 600.ms, delay: (150 * index).ms)
                        .slideX(begin: 0.3, end: 0, delay: (150 * index).ms),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ========================================
// DESIGN 4: Grid de catégories (Pinterest style)
// ========================================

class CategoryGridDesign extends StatefulWidget {
  const CategoryGridDesign({super.key});

  @override
  State<CategoryGridDesign> createState() => _CategoryGridDesignState();
}

class _CategoryGridDesignState extends State<CategoryGridDesign> {
  String _selectedCategory = 'Tous';

  final List<Map<String, dynamic>> _categories = [
    {
      'name': 'Tous',
      'image':
          'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?q=80&w=400',
      'color': const Color(0xFF4A90E2),
    },
    {
      'name': 'Maisons',
      'image':
          'https://images.unsplash.com/photo-1572120360610-d971b9d7767c?q=80&w=400',
      'color': const Color(0xFF9C27B0),
    },
    {
      'name': 'Appartements',
      'image':
          'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?q=80&w=400',
      'color': const Color(0xFFFF6B35),
    },
    {
      'name': 'Villas',
      'image':
          'https://images.unsplash.com/photo-1613490493576-7fde63acd811?q=80&w=400',
      'color': const Color(0xFF00BFA5),
    },
    {
      'name': 'Studios',
      'image':
          'https://images.unsplash.com/photo-1536376072261-38c75010e6c9?q=80&w=400',
      'color': const Color(0xFFFF5252),
    },
    {
      'name': 'Lofts',
      'image':
          'https://images.unsplash.com/photo-1600607687644-c7171b42498b?q=80&w=400',
      'color': const Color(0xFF795548),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Que recherchez-vous ?',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2E3E5C),
            ),
          ),
          const SizedBox(height: 20),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1,
            ),
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              final category = _categories[index];
              final isSelected = _selectedCategory == category['name'];

              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedCategory = category['name'];
                  });
                  HapticFeedback.lightImpact();
                },
                child:
                    AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: isSelected
                                  ? category['color']
                                  : Colors.transparent,
                              width: 2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: isSelected
                                    ? category['color'].withOpacity(0.3)
                                    : Colors.black.withOpacity(0.08),
                                blurRadius: isSelected ? 15 : 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(
                              isSelected ? 18 : 20,
                            ),
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                CachedNetworkImage(
                                  imageUrl: category['image'],
                                  fit: BoxFit.cover,
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Colors.transparent,
                                        category['color'].withOpacity(0.8),
                                      ],
                                    ),
                                  ),
                                ),
                                if (isSelected)
                                  Container(
                                    color: Colors.white.withOpacity(0.2),
                                    child: const Center(
                                      child: Icon(
                                        Icons.check_circle,
                                        color: Colors.white,
                                        size: 32,
                                      ),
                                    ),
                                  ),
                                Positioned(
                                  bottom: 8,
                                  left: 8,
                                  right: 8,
                                  child: Text(
                                    category['name'],
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                        .animate()
                        .fadeIn(duration: 400.ms, delay: (60 * index).ms)
                        .scale(delay: (60 * index).ms),
              );
            },
          ),
        ],
      ),
    );
  }
}
