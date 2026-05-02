import 'package:flutter/material.dart';
import '../data/dummy_data.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final user = DummyData.currentUser;
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profile')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const CircleAvatar(
            radius: 50,
            backgroundImage: NetworkImage('https://api.dicebear.com/7.x/avataaars/png?seed=Sohaib'),
          ),
          const SizedBox(height: 24),
          TextField(
            controller: TextEditingController(text: user.name),
            decoration: const InputDecoration(labelText: 'Name', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: TextEditingController(text: user.email),
            decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 24),
          FilledButton(onPressed: () {}, child: const Text('Save Changes')),
        ],
      ),
    );
  }
}