import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'dart:ui';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  // Données utilisateur améliorées
  final Map<String, dynamic> _userProfile = {
    'name': 'Alexandre Kouassi',
    'email': 'alexandre.k@househunt.ci',
    'phone': '+225 07 89 45 12 34',
    'avatar': 'https://randomuser.me/api/portraits/men/32.jpg',
    'joinDate': 'Membre depuis 2024',
    'verified': true,
    'isPro': true,
    'bio': 'Expert immobilier avec 5 ans d\'expérience',
    'location': 'Cocody, Abidjan',
    'stats': {
      'listings': 24,
      'sold': 18,
      'views': '12.5k',
      'rating': 4.9,
      'reviews': 47,
      'responseTime': '< 1h',
    },
  };

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // Modern SliverAppBar
          SliverAppBar(
            expandedHeight: 370,
            floating: false,
            pinned: true,
            backgroundColor: const Color(0xFF2E3E5C),
            flexibleSpace: FlexibleSpaceBar(background: _buildProfileHeader()),
          ),

          // Content
          SliverToBoxAdapter(
            child: Column(
              children: [
                _buildStatsGrid(),
                _buildQuickActions(),
                _buildMenuSections(),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF2E3E5C), Color(0xFF1E2D45)],
        ),
      ),
      child: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            // Avatar avec effets
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 130,
                  height: 130,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        Colors.white.withOpacity(0.2),
                        Colors.white.withOpacity(0.05),
                      ],
                    ),
                  ),
                ),
                Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 3),
                    image: DecorationImage(
                      image: CachedNetworkImageProvider(_userProfile['avatar']),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                if (_userProfile['verified'])
                  Positioned(
                    bottom: 5,
                    right: 5,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Color(0xFF4CAF50),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
              ],
            ).animate().scale(duration: 800.ms, curve: Curves.elasticOut),

            const SizedBox(height: 16),

            // Informations principales
            Text(
              _userProfile['name'],
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ).animate().fadeIn(delay: 200.ms),

            if (_userProfile['isPro'])
              Container(
                margin: const EdgeInsets.only(top: 8),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFFB800), Color(0xFFFFA000)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'COMPTE PRO',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ).animate().fadeIn(delay: 300.ms).scale(),

            const SizedBox(height: 8),

            Text(
              _userProfile['bio'],
              style: TextStyle(
                fontSize: 14,
                color: Colors.white.withOpacity(0.8),
              ),
            ).animate().fadeIn(delay: 400.ms),

            const SizedBox(height: 4),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.location_on_outlined,
                  size: 16,
                  color: Colors.white.withOpacity(0.6),
                ),
                const SizedBox(width: 4),
                Text(
                  _userProfile['location'],
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white.withOpacity(0.6),
                  ),
                ),
              ],
            ).animate().fadeIn(delay: 500.ms),

            const SizedBox(height: 20),

            // Boutons d'action
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildHeaderButton(
                  Icons.edit_outlined,
                  'Modifier',
                  onTap: () {},
                ),
                const SizedBox(width: 12),
                _buildHeaderButton(
                  Icons.share_outlined,
                  'Partager',
                  onTap: () {},
                ),
                const SizedBox(width: 12),
                _buildHeaderButton(
                  Icons.settings_outlined,
                  'Paramètres',
                  onTap: () {},
                ),
              ],
            ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.2, end: 0),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderButton(
    IconData icon,
    String label, {
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withOpacity(0.3), width: 0.5),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 18),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsGrid() {
    return Container(
      margin: const EdgeInsets.all(20),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.1,
        children: [
          _buildStatCard(
            '${_userProfile['stats']['listings']}',
            'Annonces',
            Icons.home_work_outlined,
            const Color(0xFF4A90E2),
            0,
          ),
          _buildStatCard(
            '${_userProfile['stats']['sold']}',
            'Vendues',
            Icons.check_circle_outline,
            const Color(0xFF4CAF50),
            1,
          ),
          _buildStatCard(
            _userProfile['stats']['views'],
            'Vues',
            Icons.visibility_outlined,
            const Color(0xFF9C27B0),
            2,
          ),
          _buildStatCard(
            '${_userProfile['stats']['rating']}',
            'Note',
            Icons.star_outline,
            const Color(0xFFFFB800),
            3,
          ),
          _buildStatCard(
            '${_userProfile['stats']['reviews']}',
            'Avis',
            Icons.rate_review_outlined,
            const Color(0xFF00BCD4),
            4,
          ),
          _buildStatCard(
            _userProfile['stats']['responseTime'],
            'Réponse',
            Icons.access_time,
            const Color(0xFFFF5252),
            5,
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    String value,
    String label,
    IconData icon,
    Color color,
    int index,
  ) {
    return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 22),
              ),
              const SizedBox(height: 8),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2E3E5C),
                ),
              ),
              Text(
                label,
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ],
          ),
        )
        .animate()
        .fadeIn(delay: (700 + 50 * index).ms)
        .scale(delay: (700 + 50 * index).ms, curve: Curves.easeOutBack);
  }

  Widget _buildQuickActions() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF4A90E2).withOpacity(0.05),
            const Color(0xFF2E3E5C).withOpacity(0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildQuickActionButton(
            Icons.add_home_work_rounded,
            'Nouvelle\nAnnonce',
            const Color(0xFF4A90E2),
          ),
          _buildQuickActionButton(
            Icons.analytics_outlined,
            'Mes\nStatistiques',
            const Color(0xFF9C27B0),
          ),
          _buildQuickActionButton(
            Icons.campaign_outlined,
            'Mes\nPromotions',
            const Color(0xFFFF9800),
          ),
          _buildQuickActionButton(
            Icons.support_agent,
            'Support\nPro',
            const Color(0xFF4CAF50),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 900.ms);
  }

  Widget _buildQuickActionButton(IconData icon, String label, Color color) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
      },
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: Color(0xFF2E3E5C),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuSections() {
    return Column(
      children: [
        _buildMenuSection('Mon Activité', [
          _MenuTile(
            Icons.home_work_outlined,
            'Mes annonces',
            '24 actives',
            () {},
          ),
          _MenuTile(
            Icons.favorite_outline,
            'Mes favoris',
            '12 propriétés',
            () {},
          ),
          _MenuTile(Icons.history, 'Historique', 'Dernières actions', () {}),
          _MenuTile(
            Icons.calendar_today_outlined,
            'Mes visites',
            '3 cette semaine',
            () {},
          ),
        ]),

        _buildMenuSection('Compte Pro', [
          _MenuTile(
            Icons.verified_outlined,
            'Vérification',
            'Compte vérifié',
            () {},
            trailing: const Icon(
              Icons.check_circle,
              color: Color(0xFF4CAF50),
              size: 20,
            ),
          ),
          _MenuTile(
            Icons.credit_card_outlined,
            'Abonnement',
            'Pro actif',
            () {},
          ),
          _MenuTile(
            Icons.receipt_long_outlined,
            'Factures',
            'Historique',
            () {},
          ),
          _MenuTile(
            Icons.workspace_premium_outlined,
            'Avantages Pro',
            'Découvrir',
            () {},
          ),
        ]),

        _buildMenuSection('Paramètres', [
          _MenuTile(
            Icons.person_outline,
            'Informations personnelles',
            'Modifier',
            () {},
          ),
          _MenuTile(
            Icons.notifications_outlined,
            'Notifications',
            'Gérer les alertes',
            () {},
          ),
          _MenuTile(
            Icons.security_outlined,
            'Sécurité',
            'Mot de passe et 2FA',
            () {},
          ),
          _MenuTile(Icons.language_outlined, 'Langue', 'Français', () {}),
        ]),

        _buildMenuSection('Support', [
          _MenuTile(
            Icons.help_outline,
            'Centre d\'aide',
            'FAQ et guides',
            () {},
          ),
          _MenuTile(
            Icons.contact_support_outlined,
            'Nous contacter',
            'Chat ou email',
            () {},
          ),
          _MenuTile(Icons.info_outline, 'À propos', 'Version 2.0.1', () {}),
          _MenuTile(Icons.logout_rounded, 'Déconnexion', 'Se déconnecter', () {
            _showLogoutDialog();
          }, isRed: true),
        ]),
      ],
    );
  }

  Widget _buildMenuSection(String title, List<_MenuTile> tiles) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 12),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2E3E5C),
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: tiles.asMap().entries.map((entry) {
                final index = entry.key;
                final tile = entry.value;
                return Column(
                  children: [
                    ListTile(
                      onTap: tile.onTap,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 4,
                      ),
                      leading: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: tile.isRed
                              ? const Color(0xFFFF5252).withOpacity(0.1)
                              : const Color(0xFF2E3E5C).withOpacity(0.05),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          tile.icon,
                          color: tile.isRed
                              ? const Color(0xFFFF5252)
                              : const Color(0xFF2E3E5C),
                          size: 20,
                        ),
                      ),
                      title: Text(
                        tile.title,
                        style: TextStyle(
                          color: tile.isRed
                              ? const Color(0xFFFF5252)
                              : const Color(0xFF2E3E5C),
                          fontWeight: FontWeight.w500,
                          fontSize: 15,
                        ),
                      ),
                      subtitle: Text(
                        tile.subtitle,
                        style: TextStyle(color: Colors.grey[600], fontSize: 12),
                      ),
                      trailing:
                          tile.trailing ??
                          Icon(
                            Icons.chevron_right_rounded,
                            color: Colors.grey[400],
                            size: 20,
                          ),
                    ),
                    if (index < tiles.length - 1)
                      Divider(
                        height: 1,
                        thickness: 0.5,
                        color: Colors.grey[100],
                        indent: 60,
                      ),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 1000.ms);
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFFF5252).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.logout_rounded,
                  color: Color(0xFFFF5252),
                  size: 32,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Déconnexion',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2E3E5C),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Êtes-vous sûr de vouloir vous déconnecter ?',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Navigator.pop(context),
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: BorderSide(color: Colors.grey[300]!),
                        ),
                      ),
                      child: const Text(
                        'Annuler',
                        style: TextStyle(
                          color: Color(0xFF2E3E5C),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        // Logique de déconnexion
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFF5252),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Déconnexion',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuTile {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool isRed;
  final Widget? trailing;

  _MenuTile(
    this.icon,
    this.title,
    this.subtitle,
    this.onTap, {
    this.isRed = false,
    this.trailing,
  });
}
