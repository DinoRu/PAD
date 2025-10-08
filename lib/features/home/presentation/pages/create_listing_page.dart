import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class CreateListingPage extends StatefulWidget {
  const CreateListingPage({super.key});

  @override
  State<CreateListingPage> createState() => _CreateListingPageState();
}

class _CreateListingPageState extends State<CreateListingPage>
    with TickerProviderStateMixin {
  late TabController _tabController;
  final PageController _pageController = PageController();
  int _currentStep = 0;

  // Contrôleurs de formulaire
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _addressController = TextEditingController();
  final _priceController = TextEditingController();
  final _surfaceController = TextEditingController();
  final _phoneController = TextEditingController();

  // Variables de sélection
  String _selectedCategory = '';
  String _selectedPropertyType = '';
  String _selectedRentalType = 'month'; // month, day, week
  int _bedrooms = 1;
  int _bathrooms = 1;
  int _parkingSpaces = 0;
  String _selectedQuartier = '';

  // Commodités
  final Map<String, bool> _amenities = {
    'wifi': false,
    'climatisation': false,
    'piscine': false,
    'gym': false,
    'parking': false,
    'gardien': false,
    'jardin': false,
    'balcon': false,
    'meuble': false,
    'cuisine_equipee': false,
    'machine_laver': false,
    'groupe_electrogene': false,
  };

  // Images
  final List<File> _selectedImages = [];
  final ImagePicker _imagePicker = ImagePicker();

  // Quartiers d'Abidjan
  final List<String> _quartiers = [
    'Cocody',
    'Plateau',
    'Marcory',
    'Treichville',
    'Yopougon',
    'Adjamé',
    'Abobo',
    'Koumassi',
    'Port-Bouët',
    'Riviera',
    'Angré',
    'Deux Plateaux',
    'Vallon',
    'Zone 4',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 6, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _pageController.dispose();
    _titleController.dispose();
    _descriptionController.dispose();
    _addressController.dispose();
    _priceController.dispose();
    _surfaceController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_validateCurrentStep()) {
      if (_currentStep < 5) {
        setState(() {
          _currentStep++;
        });
        _pageController.nextPage(
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOutCubic,
        );
      } else {
        _submitListing();
      }
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep--;
      });
      _pageController.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  bool _validateCurrentStep() {
    switch (_currentStep) {
      case 0:
        if (_selectedCategory.isEmpty) {
          _showErrorSnackbar('Veuillez sélectionner une catégorie');
          return false;
        }
        return true;
      case 1:
        if (_titleController.text.isEmpty ||
            _addressController.text.isEmpty ||
            _selectedQuartier.isEmpty) {
          _showErrorSnackbar('Veuillez remplir tous les champs obligatoires');
          return false;
        }
        return true;
      case 2:
        return true; // Les commodités sont optionnelles
      case 3:
        if (_selectedImages.isEmpty) {
          _showErrorSnackbar('Veuillez ajouter au moins une photo');
          return false;
        }
        return true;
      case 4:
        if (_priceController.text.isEmpty) {
          _showErrorSnackbar('Veuillez indiquer le prix');
          return false;
        }
        return true;
      default:
        return true;
    }
  }

  void _showErrorSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color(0xFFFF5252),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  void _submitListing() {
    // Soumettre l'annonce
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: const Color(0xFF00C853).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle,
                  size: 40,
                  color: Color(0xFF00C853),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Annonce créée !',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1A1A1A),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Votre annonce a été publiée avec succès',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2E3E5C),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Voir mon annonce',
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
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Créer une annonce',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1A1A1A),
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.close, color: Color(0xFF1A1A1A)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Indicateur de progression
          _buildProgressIndicator(),

          // Contenu des étapes
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              onPageChanged: (index) {
                setState(() {
                  _currentStep = index;
                });
              },
              children: [
                _buildCategoryStep(),
                _buildPropertyInfoStep(),
                _buildAmenitiesStep(),
                _buildPhotosStep(),
                _buildPricingStep(),
                _buildPreviewStep(),
              ],
            ),
          ),

          // Boutons de navigation
          _buildNavigationButtons(),
        ],
      ),
    );
  }

  Widget _buildProgressIndicator() {
    final List<String> stepTitles = [
      'Catégorie',
      'Informations',
      'Commodités',
      'Photos',
      'Prix',
      'Aperçu',
    ];

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      child: Column(
        children: [
          Row(
            children: List.generate(6, (index) {
              final isActive = index == _currentStep;
              final isCompleted = index < _currentStep;

              return Expanded(
                child: Row(
                  children: [
                    if (index > 0)
                      Expanded(
                        child: Container(
                          height: 2,
                          color: isCompleted
                              ? const Color(0xFF2E3E5C)
                              : const Color(0xFFE0E0E0),
                        ),
                      ),
                    Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: isActive || isCompleted
                            ? const Color(0xFF2E3E5C)
                            : Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isActive || isCompleted
                              ? const Color(0xFF2E3E5C)
                              : const Color(0xFFE0E0E0),
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: isCompleted
                            ? const Icon(
                                Icons.check,
                                size: 16,
                                color: Colors.white,
                              )
                            : Text(
                                '${index + 1}',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: isActive
                                      ? Colors.white
                                      : const Color(0xFF999999),
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
          const SizedBox(height: 12),
          Text(
            stepTitles[_currentStep],
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A1A1A),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Quel type de bien proposez-vous ?',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A1A1A),
            ),
          ).animate().fadeIn(duration: 400.ms),
          const SizedBox(height: 8),
          Text(
            'Sélectionnez la catégorie qui correspond le mieux',
            style: TextStyle(fontSize: 14, color: Colors.grey[600]),
          ).animate().fadeIn(duration: 400.ms, delay: 100.ms),
          const SizedBox(height: 24),

          // Catégories principales
          _buildCategoryCard(
            icon: Icons.apartment,
            title: 'Appartement',
            subtitle: 'Studio, T2, T3, Duplex...',
            value: 'apartment',
            delay: 200,
          ),
          _buildCategoryCard(
            icon: Icons.home,
            title: 'Maison',
            subtitle: 'Maison individuelle',
            value: 'house',
            delay: 250,
          ),
          _buildCategoryCard(
            icon: Icons.villa,
            title: 'Villa',
            subtitle: 'Villa avec jardin',
            value: 'villa',
            delay: 300,
          ),
          _buildCategoryCard(
            icon: Icons.meeting_room,
            title: 'Chambre',
            subtitle: 'Chambre dans colocation',
            value: 'room',
            delay: 350,
          ),
          _buildCategoryCard(
            icon: Icons.business,
            title: 'Bureau/Commerce',
            subtitle: 'Espace professionnel',
            value: 'commercial',
            delay: 400,
          ),

          const SizedBox(height: 24),

          // Type de location
          const Text(
            'Type de location',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A1A1A),
            ),
          ),
          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: _buildRentalTypeCard(
                  title: 'Meublé',
                  icon: Icons.chair,
                  value: 'furnished',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildRentalTypeCard(
                  title: 'Non meublé',
                  icon: Icons.chair_outlined,
                  value: 'unfurnished',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPropertyInfoStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Informations de base',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A1A1A),
            ),
          ),
          const SizedBox(height: 24),

          // Titre
          _buildTextField(
            label: 'Titre de l\'annonce *',
            controller: _titleController,
            hint: 'Ex: Belle villa 4 pièces avec piscine',
          ),

          const SizedBox(height: 20),

          // Description
          _buildTextField(
            label: 'Description',
            controller: _descriptionController,
            hint: 'Décrivez votre bien en détail...',
            maxLines: 5,
          ),

          const SizedBox(height: 20),

          // Quartier
          _buildDropdown(
            label: 'Quartier *',
            value: _selectedQuartier,
            items: _quartiers,
            onChanged: (value) {
              setState(() {
                _selectedQuartier = value!;
              });
            },
          ),

          const SizedBox(height: 20),

          // Adresse
          _buildTextField(
            label: 'Adresse précise *',
            controller: _addressController,
            hint: 'Ex: Rue des Jardins, près du supermarché',
          ),

          const SizedBox(height: 20),

          // Surface
          _buildTextField(
            label: 'Surface (m²)',
            controller: _surfaceController,
            hint: 'Ex: 120',
            keyboardType: TextInputType.number,
          ),

          const SizedBox(height: 24),

          // Nombre de pièces
          Row(
            children: [
              Expanded(
                child: _buildCounterField(
                  label: 'Chambres',
                  value: _bedrooms,
                  onChanged: (value) {
                    setState(() {
                      _bedrooms = value;
                    });
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildCounterField(
                  label: 'Salles de bain',
                  value: _bathrooms,
                  onChanged: (value) {
                    setState(() {
                      _bathrooms = value;
                    });
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          _buildCounterField(
            label: 'Places de parking',
            value: _parkingSpaces,
            onChanged: (value) {
              setState(() {
                _parkingSpaces = value;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAmenitiesStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Commodités et équipements',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A1A1A),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Sélectionnez les équipements disponibles',
            style: TextStyle(fontSize: 14, color: Colors.grey[600]),
          ),
          const SizedBox(height: 24),

          // Commodités essentielles
          const Text(
            'Essentiels',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF333333),
            ),
          ),
          const SizedBox(height: 12),

          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _buildAmenityChip('WiFi', 'wifi', Icons.wifi),
              _buildAmenityChip(
                'Climatisation',
                'climatisation',
                Icons.ac_unit,
              ),
              _buildAmenityChip(
                'Cuisine équipée',
                'cuisine_equipee',
                Icons.kitchen,
              ),
              _buildAmenityChip(
                'Machine à laver',
                'machine_laver',
                Icons.local_laundry_service,
              ),
              _buildAmenityChip(
                'Groupe électrogène',
                'groupe_electrogene',
                Icons.power,
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Commodités de luxe
          const Text(
            'Confort et luxe',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF333333),
            ),
          ),
          const SizedBox(height: 12),

          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _buildAmenityChip('Piscine', 'piscine', Icons.pool),
              _buildAmenityChip('Salle de sport', 'gym', Icons.fitness_center),
              _buildAmenityChip('Jardin', 'jardin', Icons.park),
              _buildAmenityChip('Balcon/Terrasse', 'balcon', Icons.balcony),
            ],
          ),

          const SizedBox(height: 24),

          // Sécurité
          const Text(
            'Sécurité',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF333333),
            ),
          ),
          const SizedBox(height: 12),

          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _buildAmenityChip('Gardien', 'gardien', Icons.security),
              _buildAmenityChip(
                'Parking sécurisé',
                'parking',
                Icons.local_parking,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPhotosStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Photos du bien',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A1A1A),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Ajoutez jusqu\'à 10 photos (minimum 1)',
            style: TextStyle(fontSize: 14, color: Colors.grey[600]),
          ),
          const SizedBox(height: 24),

          // Zone d'upload
          GestureDetector(
            onTap: _pickImages,
            child: Container(
              height: 150,
              decoration: BoxDecoration(
                color: const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: const Color(0xFFE0E0E0),
                  width: 2,
                  style: BorderStyle.solid,
                ),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.cloud_upload_outlined,
                      size: 48,
                      color: Color(0xFF666666),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Cliquez pour ajouter des photos',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1A1A1A),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'JPG, PNG jusqu\'à 5MB',
                      style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Grille de photos
          if (_selectedImages.isNotEmpty) ...[
            const Text(
              'Photos sélectionnées',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0xFF333333),
              ),
            ),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1,
              ),
              itemCount: _selectedImages.length,
              itemBuilder: (context, index) {
                return Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: DecorationImage(
                          image: FileImage(_selectedImages[index]),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 4,
                      right: 4,
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedImages.removeAt(index);
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.close,
                            size: 16,
                            color: Color(0xFF666666),
                          ),
                        ),
                      ),
                    ),
                    if (index == 0)
                      Positioned(
                        bottom: 4,
                        left: 4,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF2E3E5C),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            'Photo principale',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPricingStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Prix et disponibilité',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A1A1A),
            ),
          ),
          const SizedBox(height: 24),

          // Type de tarification
          const Text(
            'Période de location',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF333333),
            ),
          ),
          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: _buildPeriodCard(
                  title: 'Mensuel',
                  icon: Icons.calendar_month,
                  value: 'month',
                  isSelected: _selectedRentalType == 'month',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildPeriodCard(
                  title: 'Hebdomadaire',
                  icon: Icons.date_range,
                  value: 'week',
                  isSelected: _selectedRentalType == 'week',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildPeriodCard(
                  title: 'Journalier',
                  icon: Icons.today,
                  value: 'day',
                  isSelected: _selectedRentalType == 'day',
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Prix
          _buildTextField(
            label: 'Prix (FCFA) *',
            controller: _priceController,
            hint: _selectedRentalType == 'month'
                ? 'Ex: 350000'
                : _selectedRentalType == 'week'
                ? 'Ex: 100000'
                : 'Ex: 25000',
            keyboardType: TextInputType.number,
            suffix: _selectedRentalType == 'month'
                ? '/mois'
                : _selectedRentalType == 'week'
                ? '/semaine'
                : '/jour',
          ),

          const SizedBox(height: 20),

          // Caution
          _buildTextField(
            label: 'Caution (mois)',
            controller: TextEditingController(text: '2'),
            hint: 'Nombre de mois de caution',
            keyboardType: TextInputType.number,
          ),

          const SizedBox(height: 20),

          // Contact
          _buildTextField(
            label: 'Téléphone de contact *',
            controller: _phoneController,
            hint: '07 XX XX XX XX',
            keyboardType: TextInputType.phone,
          ),

          const SizedBox(height: 24),

          // Disponibilité
          const Text(
            'Disponibilité',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF333333),
            ),
          ),
          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: _buildAvailabilityCard(
                  title: 'Immédiatement',
                  icon: Icons.flash_on,
                  isSelected: true,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildAvailabilityCard(
                  title: 'Date précise',
                  icon: Icons.event,
                  isSelected: false,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPreviewStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Aperçu de votre annonce',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A1A1A),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Vérifiez que tout est correct avant de publier',
            style: TextStyle(fontSize: 14, color: Colors.grey[600]),
          ),
          const SizedBox(height: 24),

          // Carte de prévisualisation
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image principale
                if (_selectedImages.isNotEmpty)
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                      image: DecorationImage(
                        image: FileImage(_selectedImages.first),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _titleController.text,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1A1A1A),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(
                            Icons.location_on,
                            size: 16,
                            color: Color(0xFF666666),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '$_selectedQuartier, ${_addressController.text}',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF666666),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          _buildPreviewChip(Icons.bed, '$_bedrooms ch'),
                          const SizedBox(width: 8),
                          _buildPreviewChip(Icons.bathtub, '$_bathrooms sdb'),
                          if (_surfaceController.text.isNotEmpty) ...[
                            const SizedBox(width: 8),
                            _buildPreviewChip(
                              Icons.square_foot,
                              '${_surfaceController.text} m²',
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        '${_priceController.text} FCFA/${_selectedRentalType == 'month'
                            ? 'mois'
                            : _selectedRentalType == 'week'
                            ? 'sem'
                            : 'jour'}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF2E3E5C),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationButtons() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          if (_currentStep > 0)
            Expanded(
              child: OutlinedButton(
                onPressed: _previousStep,
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  side: const BorderSide(color: Color(0xFFE0E0E0)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Précédent',
                  style: TextStyle(
                    color: Color(0xFF666666),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          if (_currentStep > 0) const SizedBox(width: 12),
          Expanded(
            flex: _currentStep == 0 ? 1 : 2,
            child: ElevatedButton(
              onPressed: _nextStep,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2E3E5C),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                _currentStep == 5 ? 'Publier l\'annonce' : 'Suivant',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widgets utilitaires
  Widget _buildCategoryCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required String value,
    required int delay,
  }) {
    final isSelected = _selectedCategory == value;

    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        setState(() {
          _selectedCategory = value;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF2E3E5C).withOpacity(0.05)
              : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF2E3E5C)
                : const Color(0xFFE0E0E0),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFF2E3E5C).withOpacity(0.1)
                    : const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: isSelected
                    ? const Color(0xFF2E3E5C)
                    : const Color(0xFF666666),
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: isSelected
                          ? const Color(0xFF2E3E5C)
                          : const Color(0xFF1A1A1A),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Container(
                width: 24,
                height: 24,
                decoration: const BoxDecoration(
                  color: Color(0xFF2E3E5C),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check, size: 16, color: Colors.white),
              ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 400.ms, delay: delay.ms);
  }

  Widget _buildRentalTypeCard({
    required String title,
    required IconData icon,
    required String value,
  }) {
    final isSelected = _selectedPropertyType == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedPropertyType = value;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF2E3E5C) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF2E3E5C)
                : const Color(0xFFE0E0E0),
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : const Color(0xFF666666),
              size: 28,
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : const Color(0xFF1A1A1A),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    required String hint,
    TextInputType? keyboardType,
    int maxLines = 1,
    String? suffix,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF333333),
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
            suffixText: suffix,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFF2E3E5C), width: 2),
            ),
            contentPadding: const EdgeInsets.all(16),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdown({
    required String label,
    required String value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF333333),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFE0E0E0)),
            borderRadius: BorderRadius.circular(12),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value.isEmpty ? null : value,
              hint: const Text('Sélectionner un quartier'),
              isExpanded: true,
              icon: const Icon(Icons.keyboard_arrow_down),
              items: items.map((String item) {
                return DropdownMenuItem<String>(value: item, child: Text(item));
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCounterField({
    required String label,
    required int value,
    required Function(int) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF333333),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFE0E0E0)),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              IconButton(
                onPressed: value > 0 ? () => onChanged(value - 1) : null,
                icon: const Icon(Icons.remove),
                color: const Color(0xFF666666),
              ),
              Expanded(
                child: Text(
                  value.toString(),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              IconButton(
                onPressed: () => onChanged(value + 1),
                icon: const Icon(Icons.add),
                color: const Color(0xFF2E3E5C),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAmenityChip(String label, String key, IconData icon) {
    final isSelected = _amenities[key] ?? false;

    return GestureDetector(
      onTap: () {
        setState(() {
          _amenities[key] = !isSelected;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF2E3E5C) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF2E3E5C)
                : const Color(0xFFE0E0E0),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected ? Colors.white : const Color(0xFF666666),
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: isSelected ? Colors.white : const Color(0xFF666666),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPeriodCard({
    required String title,
    required IconData icon,
    required String value,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedRentalType = value;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF2E3E5C) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF2E3E5C)
                : const Color(0xFFE0E0E0),
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : const Color(0xFF666666),
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : const Color(0xFF666666),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvailabilityCard({
    required String title,
    required IconData icon,
    required bool isSelected,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF2E3E5C) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected ? const Color(0xFF2E3E5C) : const Color(0xFFE0E0E0),
        ),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: isSelected ? Colors.white : const Color(0xFF666666),
            size: 28,
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.white : const Color(0xFF666666),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPreviewChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: const Color(0xFF666666)),
          const SizedBox(width: 4),
          Text(
            text,
            style: const TextStyle(fontSize: 12, color: Color(0xFF666666)),
          ),
        ],
      ),
    );
  }

  Future<void> _pickImages() async {
    final List<XFile> images = await _imagePicker.pickMultiImage();

    if (images.isNotEmpty) {
      for (final image in images) {
        if (_selectedImages.length < 10) {
          setState(() {
            _selectedImages.add(File(image.path));
          });
        }
      }
    }
  }
}
