import 'package:flutter/material.dart';

class SearchMapPage extends StatefulWidget {
  const SearchMapPage({super.key});

  @override
  State<SearchMapPage> createState() => _SearchMapPageState();
}

class _SearchMapPageState extends State<SearchMapPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text('Search Map page')));
  }
}
