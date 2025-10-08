import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'dart:ui';

import 'package:pad/features/chat/presentation/pages/chat_pages.dart';
import 'package:pad/features/home/data/models/property.dart';
import 'package:pad/features/home/presentation/pages/create_listing_page.dart';
import 'package:pad/features/home/presentation/pages/property_detail_page.dart';
import 'package:pad/features/search/presentation/pages/map_search.dart';
import 'package:pad/features/settings/presentation/pages/settings_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  int _currentIndex = 0;
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  String _selectedCategory = 'Tous';

  // Catégories avec images
  final List<Map<String, dynamic>> _categories = [
    {
      'name': 'Tous',
      'image':
          'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?q=80&w=300',
      'icon': Icons.home_work_rounded,
    },
    {
      'name': 'Maison',
      'image':
          'https://images.unsplash.com/photo-1572120360610-d971b9d7767c?q=80&w=300',
      'icon': Icons.home_rounded,
    },
    {
      'name': 'Appartement',
      'image':
          'https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?q=80&w=300',
      'icon': Icons.apartment_rounded,
    },
    {
      'name': 'Villa',
      'image':
          'https://images.unsplash.com/photo-1613490493576-7fde63acd811?q=80&w=300',
      'icon': Icons.villa_rounded,
    },
    {
      'name': 'Studio',
      'image':
          'https://images.unsplash.com/photo-1536376072261-38c75010e6c9?q=80&w=300',
      'icon': Icons.meeting_room_rounded,
    },
    {
      'name': 'Penthouse',
      'image':
          'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?q=80&w=300',
      'icon': Icons.apartment_rounded,
    },
    {
      'name': 'Loft',
      'image':
          'https://images.unsplash.com/photo-1600607687644-c7171b42498b?q=80&w=300',
      'icon': Icons.warehouse_rounded,
    },
  ];

  // Propriétés pour Recommandations
  final List<Property> _recommendedProperties = [
    Property(
      id: '1',
      title: 'Maison Moderne Spacieuse',
      location: 'Cocody, Abidjan',
      price: '450.000',
      imageUrl:
          'https://images.unsplash.com/photo-1568605114967-8130f3a36994?q=80&w=2070',
      beds: 3,
      baths: 2,
      rating: 4.8,
      type: 'Maison',
      isFavorite: true,
    ),
    Property(
      id: '2',
      title: 'Appartement Vue Mer',
      location: 'Zone 4, Marcory',
      price: '320.000',
      imageUrl:
          'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?q=80&w=2080',
      beds: 2,
      baths: 1,
      rating: 4.6,
      type: 'Appartement',
    ),
    Property(
      id: '3',
      title: 'Villa avec Piscine',
      location: 'Riviera Golf',
      price: '850.000',
      imageUrl:
          'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?q=80&w=2075',
      beds: 4,
      baths: 3,
      rating: 4.9,
      type: 'Villa',
      isFavorite: true,
    ),
    Property(
      id: '4',
      title: 'Studio Meublé Centre-Ville',
      location: 'Plateau, Abidjan',
      price: '180.000',
      imageUrl:
          'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?q=80&w=2070',
      beds: 1,
      baths: 1,
      rating: 4.5,
      type: 'Studio',
    ),
  ];

  // Propriétés près de vous
  final List<Property> _nearbyProperties = [
    Property(
      id: '8',
      title: 'Appartement Moderne',
      location: 'Cocody, 0.5 km',
      price: '380.000',
      imageUrl:
          'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?q=80&w=2070',
      beds: 2,
      baths: 1,
      rating: 4.4,
      type: 'Appartement',
    ),
    Property(
      id: '9',
      title: 'Studio Design',
      location: 'Plateau, 1.2 km',
      price: '200.000',
      imageUrl:
          'https://images.unsplash.com/photo-1562663474-6cbb3eaa4d14?q=80&w=2070',
      beds: 1,
      baths: 1,
      rating: 4.2,
      type: 'Studio',
    ),
    Property(
      id: '10',
      title: 'Maison Jardin',
      location: 'Cocody, 2 km',
      price: '550.000',
      imageUrl:
          'https://images.unsplash.com/photo-1583608205776-bfd35f0d9f83?q=80&w=2070',
      beds: 3,
      baths: 2,
      rating: 4.7,
      type: 'Maison',
      isFavorite: true,
    ),
  ];

  // Propriétés pour Nouveautés
  final List<Property> _newProperties = [
    Property(
      id: '5',
      title: 'Penthouse de Luxe',
      location: 'Cocody Ambassades',
      price: '1.200.000',
      imageUrl:
          'https://images.unsplash.com/photo-1567496898669-ee935f5f647a?q=80&w=2071',
      beds: 3,
      baths: 2,
      rating: 5.0,
      type: 'Penthouse',
    ),
    Property(
      id: '6',
      title: 'Loft Industriel',
      location: 'Treichville',
      price: '280.000',
      imageUrl:
          'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?q=80&w=2074',
      beds: 2,
      baths: 1,
      rating: 4.3,
      type: 'Loft',
    ),
    Property(
      id: '7',
      title: 'Maison Familiale',
      location: 'Abobo',
      price: '350.000',
      imageUrl:
          'https://images.unsplash.com/photo-1605146769289-440113cc3d00?q=80&w=2070',
      beds: 4,
      baths: 2,
      rating: 4.7,
      type: 'Maison',
    ),
  ];

  // Pages pour le BottomNavigationBar
  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      _buildHomePage(),
      const YandexMapSearchPage(),
      const CreateListingPage(),
      const MessagesPage(),
      const ProfilePage(),
    ];
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: _buildModernBottomNav(),
    );
  }

  // Page d'accueil principale
  Widget _buildHomePage() {
    return CustomScrollView(
      controller: _scrollController,
      physics: const BouncingScrollPhysics(),
      slivers: [
        // SliverAppBar avec barre de recherche fixe
        SliverAppBar(
          expandedHeight: 150,
          floating: false,
          pinned: true,
          elevation: 0,
          backgroundColor: const Color(0xFF2E3E5C),
          flexibleSpace: LayoutBuilder(
            builder: (context, constraints) {
              var top = constraints.biggest.height;
              var isCollapsed =
                  top <= kToolbarHeight + MediaQuery.of(context).padding.top;

              return FlexibleSpaceBar(
                titlePadding: EdgeInsets.zero,
                title: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  child: Container(
                    padding: EdgeInsets.only(
                      left: 20,
                      right: 20,
                      bottom: isCollapsed ? 10 : 15,
                    ),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        if (isCollapsed) ...[
                          const Icon(
                            Icons.search_rounded,
                            color: Colors.white,
                            size: 24,
                          ),
                          const SizedBox(width: 10),
                        ],
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                _currentIndex = 1;
                              });
                            },
                            child: Container(
                              height: isCollapsed ? 40 : 40,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(
                                  isCollapsed ? 0.15 : 0.2,
                                ),
                                borderRadius: BorderRadius.circular(
                                  isCollapsed ? 20 : 12,
                                ),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.3),
                                  width: 0.5,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 15,
                                ),
                                child: Row(
                                  children: [
                                    if (!isCollapsed) ...[
                                      const Icon(
                                        Icons.search_rounded,
                                        color: Colors.white,
                                        size: 22,
                                      ),
                                      const SizedBox(width: 12),
                                    ],
                                    Expanded(
                                      child: Text(
                                        'Rechercher par quartier, ville...',
                                        style: TextStyle(
                                          color: Colors.white.withOpacity(0.9),
                                          fontSize: isCollapsed ? 12 : 10,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Icon(
                                        Icons.tune_rounded,
                                        color: Colors.white,
                                        size: 18,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                background: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF2E3E5C), Color(0xFF1E2D45)],
                    ),
                  ),
                  child: SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 10, 20, 60),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(
                                  Icons.home_work_rounded,
                                  color: Colors.white,
                                  size: 22,
                                ),
                              ),
                              const SizedBox(width: 12),
                              const Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'HouseHunt',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Text(
                                    'Trouvez votre chez-vous',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.white70,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ).animate().fadeIn(duration: 500.ms),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Stack(
                              children: [
                                IconButton(
                                  icon: const Icon(
                                    Icons.notifications_outlined,
                                    color: Colors.white,
                                  ),
                                  onPressed: () {},
                                ),
                                Positioned(
                                  right: 10,
                                  top: 10,
                                  child: Container(
                                    width: 8,
                                    height: 8,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFFFF5252),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ).animate().scale(duration: 500.ms, delay: 200.ms),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        // Section Catégories
        SliverToBoxAdapter(
          child: Container(
            color: const Color(0xFFF8F9FA),
            padding: const EdgeInsets.only(top: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Catégories',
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
                  height: 100,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    physics: const BouncingScrollPhysics(),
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
                                  width: 85,
                                  margin: const EdgeInsets.only(right: 12),
                                  child: Column(
                                    children: [
                                      AnimatedContainer(
                                        duration: const Duration(
                                          milliseconds: 300,
                                        ),
                                        width: 65,
                                        height: 65,
                                        decoration: BoxDecoration(
                                          color: isSelected
                                              ? const Color(0xFF4A90E2)
                                              : Colors.white,
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                          border: Border.all(
                                            color: isSelected
                                                ? const Color(0xFF4A90E2)
                                                : Colors.grey.withOpacity(0.2),
                                            width: 2,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: isSelected
                                                  ? const Color(
                                                      0xFF4A90E2,
                                                    ).withOpacity(0.3)
                                                  : Colors.black.withOpacity(
                                                      0.05,
                                                    ),
                                              blurRadius: 10,
                                              offset: const Offset(0, 4),
                                            ),
                                          ],
                                        ),
                                        child: Icon(
                                          category['icon'],
                                          color: isSelected
                                              ? Colors.white
                                              : const Color(0xFF2E3E5C),
                                          size: 28,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        category['name'],
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: isSelected
                                              ? const Color(0xFF2E3E5C)
                                              : Colors.grey,
                                          fontWeight: isSelected
                                              ? FontWeight.w600
                                              : FontWeight.w500,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                )
                                .animate()
                                .fadeIn(
                                  duration: 500.ms,
                                  delay: (50 * index).ms,
                                )
                                .scale(
                                  delay: (50 * index).ms,
                                  curve: Curves.easeOutBack,
                                ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),

        // Section Recommandations
        _buildPropertySection(
          'Recommandations',
          'Sélectionnées pour vous',
          _recommendedProperties,
          Icons.auto_awesome_rounded,
        ),

        // Section Proximité
        _buildPropertySection(
          'À Proximité',
          'Dans votre quartier',
          _nearbyProperties,
          Icons.location_on_rounded,
        ),

        // Section Nouveautés
        _buildPropertySection(
          'Nouveautés',
          'Récemment ajoutées',
          _newProperties,
          Icons.new_releases_rounded,
        ),

        // Espace en bas
        const SliverToBoxAdapter(child: SizedBox(height: 20)),
      ],
    );
  }

  // Section de propriétés
  Widget _buildPropertySection(
    String title,
    String subtitle,
    List<Property> properties,
    IconData icon,
  ) {
    return SliverToBoxAdapter(
      child: Container(
        color: const Color(0xFFF8F9FA),
        padding: const EdgeInsets.only(top: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF4A90E2).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(icon, color: const Color(0xFF4A90E2), size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF2E3E5C),
                          ),
                        ),
                        Text(
                          subtitle,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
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
            const SizedBox(height: 20),
            SizedBox(
              height: 280,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                physics: const BouncingScrollPhysics(),
                itemCount: properties.length,
                itemBuilder: (context, index) {
                  return Container(
                    width: 200,
                    margin: const EdgeInsets.only(right: 15),
                    child: _buildPropertyCard(properties[index], index),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Carte de propriété
  Widget _buildPropertyCard(Property property, int index) {
    return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PropertyDetailPage(property: property),
              ),
            );
          },
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image avec badges
                Expanded(
                  flex: 3,
                  child: Stack(
                    children: [
                      Hero(
                        tag: 'property_${property.id}',
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(16),
                          ),
                          child: CachedNetworkImage(
                            imageUrl: property.imageUrl,
                            width: double.infinity,
                            height: double.infinity,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Container(
                              color: Colors.grey[200],
                              child: const Center(
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Color(0xFF2E3E5C),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      // Badge type
                      Positioned(
                        top: 10,
                        left: 10,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.7),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            property.type,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      // Favori
                      Positioned(
                        top: 10,
                        right: 10,
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.9),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            property.isFavorite
                                ? Icons.favorite
                                : Icons.favorite_border,
                            size: 18,
                            color: property.isFavorite
                                ? const Color(0xFFFF5252)
                                : const Color(0xFF2E3E5C),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Informations
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              property.title,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF2E3E5C),
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(
                                  Icons.location_on_outlined,
                                  size: 12,
                                  color: Colors.grey,
                                ),
                                const SizedBox(width: 2),
                                Expanded(
                                  child: Text(
                                    property.location,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: Colors.grey,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                _buildFeature(
                                  Icons.bed_outlined,
                                  '${property.beds}',
                                ),
                                const SizedBox(width: 8),
                                _buildFeature(
                                  Icons.bathtub_outlined,
                                  '${property.baths}',
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(
                                      0xFFFFB800,
                                    ).withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.star,
                                        size: 12,
                                        color: Color(0xFFFFB800),
                                      ),
                                      const SizedBox(width: 2),
                                      Text(
                                        property.rating.toString(),
                                        style: const TextStyle(
                                          fontSize: 11,
                                          color: Color(0xFF2E3E5C),
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Text(
                          '${property.price} FCFA',
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF4A90E2),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        )
        .animate()
        .fadeIn(duration: 500.ms, delay: (100 * index).ms)
        .scale(delay: (100 * index).ms, curve: Curves.easeOutBack);
  }

  // Widget pour les caractéristiques
  Widget _buildFeature(IconData icon, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F4F8),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        children: [
          Icon(icon, size: 12, color: const Color(0xFF2E3E5C)),
          const SizedBox(width: 2),
          Text(
            value,
            style: const TextStyle(fontSize: 11, color: Color(0xFF2E3E5C)),
          ),
        ],
      ),
    );
  }

  // Bottom Navigation Bar moderne
  Widget _buildModernBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildNavItem(Icons.home_rounded, 'Accueil', 0),
              _buildNavItem(Icons.map_outlined, 'Carte', 1),
              _buildNavItem(Icons.add_home_work_rounded, 'Publier', 2),
              _buildNavItem(Icons.message_rounded, 'Messages', 3),
              _buildNavItem(Icons.person_rounded, 'Profil', 4),
            ],
          ),
        ),
      ),
    );
  }

  // Item de navigation
  Widget _buildNavItem(IconData icon, String label, int index) {
    final isSelected = _currentIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
        HapticFeedback.lightImpact();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: EdgeInsets.all(index == 2 ? 10 : 8),
              decoration: BoxDecoration(
                color: index == 2 && isSelected
                    ? const Color(0xFF4A90E2)
                    : isSelected
                    ? const Color(0xFF2E3E5C).withOpacity(0.1)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: index == 2 && isSelected
                    ? Colors.white
                    : isSelected
                    ? const Color(0xFF2E3E5C)
                    : Colors.grey,
                size: 24,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: isSelected ? const Color(0xFF2E3E5C) : Colors.grey,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
