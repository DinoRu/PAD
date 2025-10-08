import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'dart:ui';

import 'package:pad/features/chat/presentation/pages/porperty_chat_page.dart';

class MessagesPage extends StatefulWidget {
  const MessagesPage({super.key});

  @override
  State<MessagesPage> createState() => _MessagesPageState();
}

class _MessagesPageState extends State<MessagesPage>
    with TickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  late TabController _tabController;
  String _selectedFilter = 'all';

  final List<Map<String, dynamic>> _conversations = [
    {
      'id': '1',
      'name': 'Sophie Martin',
      'lastMessage': 'Parfait, je serai là demain à 14h pour la visite',
      'time': '12:30',
      'unreadCount': 3,
      'avatar': 'https://randomuser.me/api/portraits/women/44.jpg',
      'isOnline': true,
      'propertyTitle': 'Villa Moderne - Cocody',
      'propertyImage':
          'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=400',
      'isPriority': true,
      'type': 'client',
    },
    {
      'id': '2',
      'name': 'Agence Riviera Immobilier',
      'lastMessage':
          'Nous avons une nouvelle propriété qui pourrait vous intéresser',
      'time': '10:15',
      'unreadCount': 1,
      'avatar': 'https://randomuser.me/api/portraits/men/86.jpg',
      'isOnline': true,
      'isAgent': true,
      'verified': true,
      'propertyTitle': 'Appartement T4 - Plateau',
      'type': 'agent',
    },
    {
      'id': '3',
      'name': 'Jean-Paul Kouadio',
      'lastMessage': 'Merci pour les documents, je les regarde',
      'time': 'Hier',
      'unreadCount': 0,
      'avatar': 'https://randomuser.me/api/portraits/men/75.jpg',
      'isOnline': false,
      'propertyTitle': 'Duplex - Marcory',
      'propertyImage':
          'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=400',
      'type': 'prospect',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> get _filteredConversations {
    var filtered = _conversations;

    if (_selectedFilter == 'unread') {
      filtered = filtered.where((c) => c['unreadCount'] > 0).toList();
    } else if (_selectedFilter == 'priority') {
      filtered = filtered.where((c) => c['isPriority'] == true).toList();
    } else if (_selectedFilter == 'agents') {
      filtered = filtered.where((c) => c['type'] == 'agent').toList();
    }

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildSearchBar(),
            _buildFilterChips(),
            Expanded(
              child: _filteredConversations.isEmpty
                  ? _buildEmptyState()
                  : _buildConversationsList(),
            ),
          ],
        ),
      ),
      floatingActionButton: _buildFAB(),
    );
  }

  Widget _buildHeader() {
    final unreadTotal = _conversations.fold(
      0,
      (sum, conv) => sum + (conv['unreadCount'] as int),
    );

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(color: Colors.white),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Messages',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2E3E5C),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${_conversations.length} conversations actives',
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              ),
            ],
          ),
          Row(
            children: [
              if (unreadTotal > 0)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFF5252), Color(0xFFFF6B6B)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '$unreadTotal nouveaux',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              const SizedBox(width: 12),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF0F4F8),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                  icon: const Icon(Icons.filter_list_rounded),
                  color: const Color(0xFF2E3E5C),
                  onPressed: () {},
                ),
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms);
  }

  Widget _buildSearchBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'Rechercher une conversation...',
          hintStyle: TextStyle(color: Colors.grey[400]),
          border: InputBorder.none,
          icon: const Icon(Icons.search, color: Color(0xFF4A90E2)),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear, size: 20),
                  color: Colors.grey,
                  onPressed: () {
                    setState(() {
                      _searchController.clear();
                    });
                  },
                )
              : null,
        ),
        onChanged: (value) => setState(() {}),
      ),
    ).animate().fadeIn(delay: 200.ms);
  }

  Widget _buildFilterChips() {
    return Container(
      height: 50,
      margin: const EdgeInsets.symmetric(vertical: 12),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: [
          _buildChip('Tous', 'all', Icons.all_inclusive),
          _buildChip(
            'Non lus',
            'unread',
            Icons.mark_email_unread_outlined,
            hasNotif: true,
          ),
          _buildChip('Prioritaires', 'priority', Icons.star_outline),
          _buildChip('Agents', 'agents', Icons.support_agent),
        ],
      ),
    ).animate().fadeIn(delay: 300.ms);
  }

  Widget _buildChip(
    String label,
    String value,
    IconData icon, {
    bool hasNotif = false,
  }) {
    final isSelected = _selectedFilter == value;

    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        setState(() {
          _selectedFilter = value;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            gradient: isSelected
                ? const LinearGradient(
                    colors: [Color(0xFF4A90E2), Color(0xFF5BA0F2)],
                  )
                : null,
            color: isSelected ? null : Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: isSelected
                    ? const Color(0xFF4A90E2).withOpacity(0.3)
                    : Colors.black.withOpacity(0.05),
                blurRadius: isSelected ? 12 : 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(
                icon,
                size: 18,
                color: isSelected ? Colors.white : const Color(0xFF2E3E5C),
              ),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  color: isSelected ? Colors.white : const Color(0xFF2E3E5C),
                ),
              ),
              if (hasNotif && !isSelected) ...[
                const SizedBox(width: 6),
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFF5252),
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildConversationsList() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: _filteredConversations.length,
      itemBuilder: (context, index) {
        return _buildConversationCard(_filteredConversations[index], index);
      },
    );
  }

  Widget _buildConversationCard(Map<String, dynamic> conversation, int index) {
    final hasUnread = conversation['unreadCount'] > 0;
    final isPriority = conversation['isPriority'] == true;

    return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: isPriority
                ? Border.all(
                    color: const Color(0xFFFFB800).withOpacity(0.5),
                    width: 1.5,
                  )
                : null,
            boxShadow: [
              BoxShadow(
                color: isPriority
                    ? const Color(0xFFFFB800).withOpacity(0.1)
                    : Colors.black.withOpacity(0.03),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: InkWell(
            onTap: () => _openChat(conversation),
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  // Avatar avec statut
                  Stack(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: hasUnread
                              ? Border.all(
                                  color: const Color(0xFF4A90E2),
                                  width: 2,
                                )
                              : null,
                        ),
                        child: ClipOval(
                          child: CachedNetworkImage(
                            imageUrl: conversation['avatar'],
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Container(
                              color: const Color(0xFFF0F4F8),
                              child: const Icon(Icons.person),
                            ),
                          ),
                        ),
                      ),
                      if (conversation['isOnline'] == true)
                        Positioned(
                          bottom: 2,
                          right: 2,
                          child: Container(
                            width: 14,
                            height: 14,
                            decoration: BoxDecoration(
                              color: const Color(0xFF4CAF50),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                          ),
                        ),
                      if (conversation['verified'] == true)
                        Positioned(
                          top: 0,
                          right: 0,
                          child: Container(
                            padding: const EdgeInsets.all(2),
                            decoration: const BoxDecoration(
                              color: Color(0xFF4A90E2),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.check,
                              size: 10,
                              color: Colors.white,
                            ),
                          ),
                        ),
                    ],
                  ),

                  const SizedBox(width: 12),

                  // Contenu
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            if (isPriority)
                              const Icon(
                                Icons.star,
                                size: 16,
                                color: Color(0xFFFFB800),
                              ),
                            if (isPriority) const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                conversation['name'],
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: hasUnread
                                      ? FontWeight.bold
                                      : FontWeight.w600,
                                  color: const Color(0xFF2E3E5C),
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            if (conversation['isAgent'] == true)
                              Container(
                                margin: const EdgeInsets.only(left: 6),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFF2E3E5C),
                                      Color(0xFF4A6B8A),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: const Text(
                                  'PRO',
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 4),

                        if (conversation['propertyTitle'] != null)
                          Container(
                            margin: const EdgeInsets.only(bottom: 4),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.home,
                                  size: 12,
                                  color: Color(0xFF4A90E2),
                                ),
                                const SizedBox(width: 4),
                                Flexible(
                                  child: Text(
                                    conversation['propertyTitle'],
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: Color(0xFF4A90E2),
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),

                        Text(
                          conversation['lastMessage'],
                          style: TextStyle(
                            fontSize: 14,
                            color: hasUnread
                                ? const Color(0xFF2E3E5C)
                                : Colors.grey[600],
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),

                  // Info droite
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        conversation['time'],
                        style: TextStyle(
                          fontSize: 12,
                          color: hasUnread
                              ? const Color(0xFF4A90E2)
                              : Colors.grey[500],
                          fontWeight: hasUnread
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                      ),
                      if (hasUnread)
                        Container(
                          margin: const EdgeInsets.only(top: 6),
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Color(0xFF4A90E2), Color(0xFF5BA0F2)],
                            ),
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '${conversation['unreadCount']}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        )
        .animate()
        .fadeIn(delay: (400 + 50 * index).ms)
        .slideX(begin: 0.05, end: 0);
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF4A90E2).withOpacity(0.1),
                  const Color(0xFF2E3E5C).withOpacity(0.1),
                ],
              ),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.chat_bubble_outline_rounded,
              size: 56,
              color: Color(0xFF4A90E2),
            ),
          ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),

          const SizedBox(height: 24),

          const Text(
            'Aucune conversation',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2E3E5C),
            ),
          ),

          const SizedBox(height: 8),

          Text(
            'Commencez à échanger avec\ndes propriétaires et agents',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFAB() {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF4A90E2), Color(0xFF5BA0F2)],
        ),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF4A90E2).withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: FloatingActionButton(
        onPressed: _newConversation,
        backgroundColor: Colors.transparent,
        elevation: 0,
        child: const Icon(Icons.edit_rounded, color: Colors.white),
      ),
    ).animate().scale(delay: 500.ms, curve: Curves.elasticOut);
  }

  void _openChat(Map<String, dynamic> conversation) {
    setState(() {
      conversation['unreadCount'] = 0;
    });

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PropertyChatPage(
          ownerName: conversation['name'],
          ownerImage: conversation['avatar'],
          propertyTitle: conversation['propertyTitle'] ?? 'Propriété',
        ),
      ),
    );
  }

  void _newConversation() {
    // Ouvrir nouvelle conversation
  }
}
