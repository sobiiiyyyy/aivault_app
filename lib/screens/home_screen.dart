import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../data/dummy_data.dart';
import '../models/ai_tool_model.dart';
import '../models/category_model.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/category_chip.dart';
import '../widgets/tool_card.dart';
import '../widgets/mesh_background.dart'; // The new stunning background
import 'detail_screen.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _searchQuery = '';
  CategoryModel? _selectedCategory;
  late List<AIToolModel> _allTools;

  @override
  void initState() {
    super.initState();
    _allTools = DummyData.tools;
  }

  List<AIToolModel> get _filteredTools {
    return _allTools.where((tool) {
      final matchesSearch = tool.name.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesCategory = _selectedCategory == null || tool.categoryId == _selectedCategory!.id;
      return matchesSearch && matchesCategory;
    }).toList();
  }

  void _toggleFavorite(AIToolModel tool) {
    setState(() => tool.isFavorite = !tool.isFavorite);
  }

  @override
  Widget build(BuildContext context) {
    final user = DummyData.currentUser;

    return Scaffold(
      extendBodyBehindAppBar: true, // Let background go behind AppBar
      appBar: AppBar(
        title: const Text('AI Vault', style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1)),
        actions: [
          Builder(
            builder: (context) => IconButton(
              icon: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Theme.of(context).colorScheme.primary, width: 2),
                ),
                child: const CircleAvatar(
                  backgroundImage: NetworkImage('https://api.dicebear.com/7.x/avataaars/png?seed=Sohaib'),
                ),
              ),
              onPressed: () => Scaffold.of(context).openEndDrawer(),
            ),
          )
        ],
      ),
      endDrawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(user.name),
              accountEmail: Text(user.email),
              currentAccountPicture: const CircleAvatar(
                backgroundImage: NetworkImage('https://api.dicebear.com/7.x/avataaars/png?seed=Sohaib'),
              ),
              decoration: BoxDecoration(color: Theme.of(context).colorScheme.primary),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Profile'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen()));
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text('Sign Out', style: TextStyle(color: Colors.red)),
              onTap: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                      (route) => false,
                );
              },
            ),
          ],
        ),
      ),
      body: MeshBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                const SizedBox(height: 16),
                SearchBarWidget(
                  onChanged: (val) => setState(() => _searchQuery = val),
                ).animate().fade().slideY(begin: -0.2, curve: Curves.easeOut),
                const SizedBox(height: 20),
                SizedBox(
                  height: 44,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: DummyData.categories.length + 1,
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return CategoryChip(
                          category: CategoryModel(id: 'all', name: 'All Tools'),
                          isSelected: _selectedCategory == null,
                          onTap: () => setState(() => _selectedCategory = null),
                        );
                      }
                      final category = DummyData.categories[index - 1];
                      return CategoryChip(
                        category: category,
                        isSelected: _selectedCategory?.id == category.id,
                        onTap: () => setState(() => _selectedCategory = category),
                      );
                    },
                  ).animate().fade(delay: 100.ms).slideX(),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.72, // Taller cards for elegant look
                    ),
                    itemCount: _filteredTools.length,
                    itemBuilder: (context, index) {
                      final tool = _filteredTools[index];
                      return ToolCard(
                        tool: tool,
                        onFavoriteToggle: () => _toggleFavorite(tool),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => DetailScreen(tool: tool, onFavoriteToggle: () {
                            _toggleFavorite(tool);
                            setState(() {});
                          })),
                        ),
                      ).animate().fade(delay: (30 * (index % 10)).ms).slideY(begin: 0.1);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}