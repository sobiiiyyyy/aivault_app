import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/ai_tool_model.dart';
import '../data/dummy_data.dart';

class DetailScreen extends StatefulWidget {
  final AIToolModel tool;
  final VoidCallback onFavoriteToggle;

  const DetailScreen({
    Key? key,
    required this.tool,
    required this.onFavoriteToggle,
  }) : super(key: key);

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  Future<void> _launchUrl() async {
    final Uri url = Uri.parse(widget.tool.url);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not launch ${widget.tool.url}')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final categoryName = DummyData.categories
        .firstWhere((cat) => cat.id == widget.tool.categoryId)
        .name;

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250.0,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Theme.of(context).colorScheme.primaryContainer,
                      Theme.of(context).colorScheme.surface,
                    ],
                  ),
                ),
                child: Center(
                  child: Hero(
                    tag: 'logo_${widget.tool.id}',
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 15, offset: Offset(0, 10))],
                      ),
                      padding: const EdgeInsets.all(20),
                      child: CachedNetworkImage(
                        imageUrl: widget.tool.logoUrl,
                        errorWidget: (context, url, error) => const Icon(Icons.smart_toy, size: 60, color: Colors.grey),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: Icon(
                  widget.tool.isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: widget.tool.isFavorite ? Colors.pinkAccent : null,
                ),
                onPressed: () {
                  widget.onFavoriteToggle();
                  setState(() {});
                },
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.secondaryContainer,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      categoryName,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSecondaryContainer,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ).animate().fade().slideX(),
                  const SizedBox(height: 24),
                  Text(
                    widget.tool.name,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                  ).animate().fade(delay: 100.ms).slideY(begin: 0.2),
                  const SizedBox(height: 16),
                  Text(
                    widget.tool.description,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      height: 1.6,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ).animate().fade(delay: 200.ms).slideY(begin: 0.2),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: _launchUrl,
                      icon: const Icon(Icons.open_in_new),
                      label: const Text('Launch Tool', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                    ),
                  ).animate().fade(delay: 300.ms).scale(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}