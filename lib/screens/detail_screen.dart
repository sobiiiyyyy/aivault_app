import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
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
      appBar: AppBar(
        title: Text(widget.tool.name),
        actions: [
          IconButton(
            icon: Icon(
              widget.tool.isFavorite ? Icons.favorite : Icons.favorite_border,
              color: widget.tool.isFavorite ? Colors.red : null,
            ),
            onPressed: () {
              widget.onFavoriteToggle();
              setState(() {}); // Update local UI
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                categoryName,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'About ${widget.tool.name}',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              widget.tool.description,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.5),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _launchUrl,
                icon: const Icon(Icons.open_in_new),
                label: const Text('Visit Tool', style: TextStyle(fontSize: 18)),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}