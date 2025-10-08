import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:yandex_mapkit/yandex_mapkit.dart';
import 'package:cached_network_image/cached_network_image.dart';

// Modèle pour les propriétés sur la carte
class PropertyMarker {
  final String id;
  final String title;
  final String address;
  final String price;
  final String imageUrl;
  final Point position;
  final String type;
  final int beds;
  final int baths;
  final bool hasPool;
  final bool hasGym;
  final bool hasParking;
  final double rating;

  PropertyMarker({
    required this.id,
    required this.title,
    required this.address,
    required this.price,
    required this.imageUrl,
    required this.position,
    required this.type,
    required this.beds,
    required this.baths,
    this.hasPool = false,
    this.hasGym = false,
    this.hasParking = false,
    this.rating = 0.0,
  });
}

class YandexMapSearchPage extends StatefulWidget {
  const YandexMapSearchPage({super.key});

  @override
  State<YandexMapSearchPage> createState() => _YandexMapSearchPageState();
}

class _YandexMapSearchPageState extends State<YandexMapSearchPage>
    with TickerProviderStateMixin {
  late YandexMapController _mapController;
  late AnimationController _animationController;

  // Position centrale d'Abidjan
  final Point _centerPosition = const Point(
    latitude: 5.3600,
    longitude: -4.0083,
  );

  String _selectedFilter = 'all';
  PropertyMarker? _selectedProperty;
  bool _showPropertyCard = false;

  final List<MapObject> _mapObjects = [];

  // Propriétés d'exemple à Abidjan
  final List<PropertyMarker> _properties = [
    PropertyMarker(
      id: '1',
      title: 'Villa Moderne avec Piscine',
      address: 'Cocody, Riviera Golf',
      price: '850.000 FCFA/mois',
      imageUrl:
          'https://images.unsplash.com/photo-1600566753086-00f18fb6b3ea?w=400',
      position: const Point(latitude: 5.3484, longitude: -3.9831),
      type: 'Villa',
      beds: 4,
      baths: 3,
      hasPool: true,
      hasParking: true,
      rating: 4.8,
    ),
    PropertyMarker(
      id: '2',
      title: 'Appartement Vue Lagune',
      address: 'Plateau, Centre-ville',
      price: '450.000 FCFA/mois',
      imageUrl:
          'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=400',
      position: const Point(latitude: 5.3204, longitude: -4.0205),
      type: 'Appartement',
      beds: 3,
      baths: 2,
      hasGym: true,
      hasParking: true,
      rating: 4.6,
    ),
    PropertyMarker(
      id: '3',
      title: 'Maison Familiale',
      address: 'Marcory, Zone 4',
      price: '650.000 FCFA/mois',
      imageUrl:
          'https://images.unsplash.com/photo-1568605114967-8130f3a36994?w=400',
      position: const Point(latitude: 5.3011, longitude: -3.9823),
      type: 'Maison',
      beds: 3,
      baths: 2,
      hasParking: true,
      rating: 4.5,
    ),
    PropertyMarker(
      id: '4',
      title: 'Studio Meublé',
      address: 'Treichville',
      price: '250.000 FCFA/mois',
      imageUrl:
          'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=400',
      position: const Point(latitude: 5.2944, longitude: -4.0083),
      type: 'Studio',
      beds: 1,
      baths: 1,
      rating: 4.2,
    ),
    PropertyMarker(
      id: '5',
      title: 'Penthouse de Luxe',
      address: 'Cocody, Ambassades',
      price: '1.200.000 FCFA/mois',
      imageUrl:
          'https://images.unsplash.com/photo-1567496898669-ee935f5f647a?w=400',
      position: const Point(latitude: 5.3511, longitude: -3.9989),
      type: 'Appartement',
      beds: 3,
      baths: 2,
      hasPool: true,
      hasGym: true,
      hasParking: true,
      rating: 5.0,
    ),
    PropertyMarker(
      id: '6',
      title: 'Villa avec Jardin',
      address: 'Yopougon',
      price: '550.000 FCFA/mois',
      imageUrl:
          'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=400',
      position: const Point(latitude: 5.3367, longitude: -4.0883),
      type: 'Villa',
      beds: 4,
      baths: 3,
      hasParking: true,
      rating: 4.7,
    ),
    PropertyMarker(
      id: '7',
      title: 'Résidence avec Piscine',
      address: 'Cocody, Angré',
      price: '750.000 FCFA/mois',
      imageUrl:
          'https://images.unsplash.com/photo-1600607687644-c7171b42498b?w=400',
      position: const Point(latitude: 5.3933, longitude: -3.9667),
      type: 'Appartement',
      beds: 2,
      baths: 2,
      hasPool: true,
      hasGym: true,
      rating: 4.9,
    ),
  ];

  List<PropertyMarker> get filteredProperties {
    switch (_selectedFilter) {
      case 'pool':
        return _properties.where((p) => p.hasPool).toList();
      case 'gym':
        return _properties.where((p) => p.hasGym).toList();
      case 'parking':
        return _properties.where((p) => p.hasParking).toList();
      case 'villa':
        return _properties.where((p) => p.type == 'Villa').toList();
      case 'apartment':
        return _properties.where((p) => p.type == 'Appartement').toList();
      default:
        return _properties;
    }
  }

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _updateMapMarkers() async {
    if (!mounted) return;

    final markers = <PlacemarkMapObject>[];

    for (final property in filteredProperties) {
      final isSelected = _selectedProperty?.id == property.id;

      markers.add(
        PlacemarkMapObject(
          mapId: MapObjectId(property.id),
          point: property.position,
          onTap: (mapObject, point) {
            HapticFeedback.lightImpact();
            setState(() {
              _selectedProperty = property;
              _showPropertyCard = true;
            });

            _mapController.moveCamera(
              CameraUpdate.newCameraPosition(
                CameraPosition(target: property.position, zoom: 14.0),
              ),
              animation: const MapAnimation(
                type: MapAnimationType.smooth,
                duration: 0.5,
              ),
            );
          },
          opacity: 1.0,
          direction: 0,
          icon: PlacemarkIcon.single(
            PlacemarkIconStyle(
              image: BitmapDescriptor.fromAssetImage(
                isSelected
                    ? "assets/icons/map_pin_a.png"
                    : property.hasPool
                    ? "assets/icons/map_pin_selected.png"
                    : "assets/icons/map_pin.png",
              ),
              scale: isSelected ? 2.5 : 2.0,
              anchor: const Offset(0.5, 1.0),
            ),
          ),
          text: PlacemarkText(
            text: _formatPrice(property.price),
            style: const PlacemarkTextStyle(
              size: 10,
              color: Colors.white,
              outlineColor: Color(0xFF2E3E5C),
              // placement: Text,
              offset: 5,
            ),
          ),
        ),
      );
    }

    setState(() {
      _mapObjects.clear();
      _mapObjects.addAll(markers);
    });
  }

  void _searchLocation(String query) {
    // Fonction de recherche de quartier
    if (query.toLowerCase().contains('cocody')) {
      _mapController.moveCamera(
        CameraUpdate.newCameraPosition(
          const CameraPosition(
            target: Point(latitude: 5.3484, longitude: -3.9831),
            zoom: 13.0,
          ),
        ),
        animation: const MapAnimation(
          type: MapAnimationType.smooth,
          duration: 0.5,
        ),
      );
    } else if (query.toLowerCase().contains('plateau')) {
      _mapController.moveCamera(
        CameraUpdate.newCameraPosition(
          const CameraPosition(
            target: Point(latitude: 5.3204, longitude: -4.0205),
            zoom: 13.0,
          ),
        ),
        animation: const MapAnimation(
          type: MapAnimationType.smooth,
          duration: 0.5,
        ),
      );
    } else if (query.toLowerCase().contains('marcory')) {
      _mapController.moveCamera(
        CameraUpdate.newCameraPosition(
          const CameraPosition(
            target: Point(latitude: 5.3011, longitude: -3.9823),
            zoom: 13.0,
          ),
        ),
        animation: const MapAnimation(
          type: MapAnimationType.smooth,
          duration: 0.5,
        ),
      );
    }
  }

  void _showAdvancedFilters() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Filtres avancés',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A1A1A),
              ),
            ),
            const SizedBox(height: 24),
            // Contenu des filtres
            const Text(
              'Type de bien',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0xFF333333),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _buildFilterOption('Tous', _selectedFilter == 'all'),
                _buildFilterOption('Villa', _selectedFilter == 'villa'),
                _buildFilterOption(
                  'Appartement',
                  _selectedFilter == 'apartment',
                ),
                _buildFilterOption('Studio', _selectedFilter == 'studio'),
              ],
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E3E5C),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Appliquer',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterOption(String label, bool isSelected) {
    return GestureDetector(
      onTap: () {
        // Logic pour changer le filtre
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF2E3E5C) : const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : const Color(0xFF666666),
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  String _formatPrice(String price) {
    // Extraire juste le nombre principal pour l'affichage sur la carte
    final parts = price.split(' ');
    if (parts.isNotEmpty) {
      final number = parts[0].split('.')[0];
      return '${number}k';
    }
    return price;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Carte Yandex
          YandexMap(
            onMapCreated: (controller) async {
              _mapController = controller;

              // Centrer immédiatement sur Abidjan avec un zoom approprié
              await controller.moveCamera(
                CameraUpdate.newCameraPosition(
                  CameraPosition(
                    target: _centerPosition,
                    zoom: 11.5, // Zoom idéal pour voir tout Abidjan
                  ),
                ),
              );

              // Charger immédiatement tous les marqueurs
              _updateMapMarkers();
            },
            mapObjects: _mapObjects,
            onCameraPositionChanged: (cameraPosition, reason, finished) {
              // Gérer les changements de position si nécessaire
            },
          ),

          // Header avec barre de recherche
          SafeArea(
            child: Column(
              children: [
                // Bouton retour et barre de recherche
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      // Bouton retour
                      Container(
                        height: 44,
                        width: 44,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: IconButton(
                          icon: const Icon(
                            Icons.arrow_back,
                            color: Color(0xFF1A1A1A),
                            size: 22,
                          ),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Barre de recherche
                      Expanded(child: _buildSearchHeader()),
                    ],
                  ),
                ),
                _buildFilterChips(),
                const Spacer(),
                if (_showPropertyCard && _selectedProperty != null)
                  _buildPropertyCard(_selectedProperty!),
              ],
            ),
          ),

          // Boutons de contrôle
          Positioned(
            right: 16,
            bottom: _showPropertyCard ? 240 : 100,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              child: Column(
                children: [
                  _buildMapControlButton(
                    icon: Icons.add,
                    onTap: () {
                      _mapController.moveCamera(
                        CameraUpdate.zoomIn(),
                        animation: const MapAnimation(
                          type: MapAnimationType.smooth,
                          duration: 0.3,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 8),
                  _buildMapControlButton(
                    icon: Icons.remove,
                    onTap: () {
                      _mapController.moveCamera(
                        CameraUpdate.zoomOut(),
                        animation: const MapAnimation(
                          type: MapAnimationType.smooth,
                          duration: 0.3,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildMapControlButton(
                    icon: Icons.my_location,
                    onTap: () {
                      _mapController.moveCamera(
                        CameraUpdate.newCameraPosition(
                          CameraPosition(target: _centerPosition, zoom: 12.0),
                        ),
                        animation: const MapAnimation(
                          type: MapAnimationType.smooth,
                          duration: 0.5,
                        ),
                      );
                    },
                    isPrimary: true,
                  ),
                ],
              ),
            ),
          ).animate().fadeIn(duration: 400.ms, delay: 600.ms),

          // Indicateur du nombre de résultats
          Positioned(
            left: 16,
            bottom: _showPropertyCard ? 240 : 100,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const Icon(Icons.home, size: 20, color: Color(0xFF2E3E5C)),
                  const SizedBox(width: 8),
                  Text(
                    '${filteredProperties.length} biens',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF2E3E5C),
                    ),
                  ),
                ],
              ),
            ),
          ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.1, end: 0),
        ],
      ),
    );
  }

  Widget _buildSearchHeader() {
    return Container(
      height: 44,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          const SizedBox(width: 16),
          Icon(Icons.search, color: Colors.grey[500], size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              style: const TextStyle(fontSize: 14, color: Color(0xFF1A1A1A)),
              decoration: InputDecoration(
                hintText: 'Rechercher un quartier...',
                hintStyle: TextStyle(
                  color: Colors.grey[400],
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
              onSubmitted: (value) {
                _searchLocation(value);
              },
            ),
          ),
          Container(
            height: 24,
            width: 1,
            color: Colors.grey[300],
            margin: const EdgeInsets.symmetric(horizontal: 8),
          ),
          IconButton(
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
            icon: Icon(Icons.tune, color: Colors.grey[600], size: 20),
            onPressed: () {
              _showAdvancedFilters();
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    return Container(
          height: 36,
          margin: const EdgeInsets.only(left: 16, bottom: 8),
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _buildFilterChip(label: 'Tous', value: 'all', icon: Icons.apps),
              _buildFilterChip(
                label: 'Piscine',
                value: 'pool',
                icon: Icons.pool,
              ),
              _buildFilterChip(
                label: 'Gym',
                value: 'gym',
                icon: Icons.fitness_center,
              ),
              _buildFilterChip(
                label: 'Parking',
                value: 'parking',
                icon: Icons.local_parking,
              ),
              _buildFilterChip(
                label: 'Villas',
                value: 'villa',
                icon: Icons.villa,
              ),
              _buildFilterChip(
                label: 'Appart.',
                value: 'apartment',
                icon: Icons.apartment,
              ),
              const SizedBox(width: 16),
            ],
          ),
        )
        .animate()
        .fadeIn(duration: 400.ms, delay: 200.ms)
        .slideX(begin: -0.05, end: 0);
  }

  Widget _buildFilterChip({
    required String label,
    required String value,
    required IconData icon,
  }) {
    final isSelected = _selectedFilter == value;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: () {
          HapticFeedback.lightImpact();
          setState(() {
            _selectedFilter = value;
            _updateMapMarkers();
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF2E3E5C) : Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: isSelected
                    ? const Color(0xFF2E3E5C).withOpacity(0.2)
                    : Colors.black.withOpacity(0.05),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 16,
                color: isSelected ? Colors.white : const Color(0xFF666666),
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  color: isSelected ? Colors.white : const Color(0xFF666666),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPropertyCard(PropertyMarker property) {
    return GestureDetector(
      onVerticalDragEnd: (details) {
        if (details.primaryVelocity! > 0) {
          setState(() {
            _showPropertyCard = false;
          });
        }
      },
      child: Container(
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Indicateur de glissement
            Container(
              margin: const EdgeInsets.only(top: 12, bottom: 8),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Row(
                children: [
                  // Image
                  Hero(
                    tag: 'property_${property.id}',
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: CachedNetworkImage(
                        imageUrl: property.imageUrl,
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),

                  // Informations
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          property.title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1A1A1A),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(
                              Icons.location_on,
                              size: 14,
                              color: Colors.grey[600],
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                property.address,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.grey[600],
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            _buildPropertyFeature(
                              Icons.bed,
                              '${property.beds} ch',
                            ),
                            const SizedBox(width: 12),
                            _buildPropertyFeature(
                              Icons.bathtub,
                              '${property.baths} sdb',
                            ),
                            const SizedBox(width: 12),
                            if (property.hasPool)
                              _buildPropertyFeature(
                                Icons.pool,
                                'Piscine',
                                color: const Color(0xFF4A90E2),
                              ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              property.price,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF2E3E5C),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFB800).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.star,
                                    size: 14,
                                    color: Color(0xFFFFB800),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    property.rating.toString(),
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF1A1A1A),
                                    ),
                                  ),
                                ],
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

            // Boutons d'action
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: Colors.grey[200]!)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        side: const BorderSide(color: Color(0xFF2E3E5C)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Contacter',
                        style: TextStyle(
                          color: Color(0xFF2E3E5C),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF2E3E5C), Color(0xFF4A6B8A)],
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          'Voir détails',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 300.ms).slideY(begin: 0.2, end: 0);
  }

  Widget _buildPropertyFeature(IconData icon, String text, {Color? color}) {
    return Row(
      children: [
        Icon(icon, size: 14, color: color ?? const Color(0xFF666666)),
        const SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(
            fontSize: 12,
            color: color ?? const Color(0xFF666666),
          ),
        ),
      ],
    );
  }

  Widget _buildMapControlButton({
    required IconData icon,
    required VoidCallback onTap,
    bool isPrimary = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          gradient: isPrimary
              ? const LinearGradient(
                  colors: [Color(0xFF2E3E5C), Color(0xFF4A6B8A)],
                )
              : null,
          color: isPrimary ? null : Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(
          icon,
          color: isPrimary ? Colors.white : const Color(0xFF2E3E5C),
          size: 22,
        ),
      ),
    );
  }
}
