import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shop_mate/providers/auth_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    final user = auth.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await auth.logout();
              Navigator.pushReplacementNamed(context, '/login');
            },
          )
        ],
      ),
      body: user == null
          ? const Center(child: Text('No user logged in'))
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: CircleAvatar(
                      radius: 48,
                      child: user.avatar == null ? Text(user.name[0]) : null,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text('Name: ${user.name}',
                      style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 8),
                  Text('Email: ${user.email}',
                      style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 8),
                  Text('Phone: ${user.phone ?? '-'}',
                      style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 8),
                  Text('Address: ${user.address ?? '-'}',
                      style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 20),
                  Center(
                    child: ElevatedButton(
                      onPressed: () async {
                        final result = await showDialog<Map<String, String?>>(
                            context: context,
                            builder: (ctx) {
                              final nameController =
                                  TextEditingController(text: user.name);
                              final phoneController =
                                  TextEditingController(text: user.phone);
                              final addressController =
                                  TextEditingController(text: user.address);
                              return AlertDialog(
                                title: const Text('Edit Profile'),
                                content: SingleChildScrollView(
                                  child: Column(
                                    children: [
                                      TextField(
                                          controller: nameController,
                                          decoration: const InputDecoration(
                                              labelText: 'Name')),
                                      TextField(
                                          controller: phoneController,
                                          decoration: const InputDecoration(
                                              labelText: 'Phone')),
                                      TextField(
                                          controller: addressController,
                                          decoration: const InputDecoration(
                                              labelText: 'Address')),
                                    ],
                                  ),
                                ),
                                actions: [
                                  TextButton(
                                      onPressed: () => Navigator.pop(ctx),
                                      child: const Text('Cancel')),
                                  TextButton(
                                    onPressed: () => Navigator.pop(ctx, {
                                      'name': nameController.text,
                                      'phone': phoneController.text,
                                      'address': addressController.text,
                                    }),
                                    child: const Text('Save'),
                                  ),
                                ],
                              );
                            });

                        if (result != null) {
                          await auth.updateProfile(
                              name: result['name'],
                              phone: result['phone'],
                              address: result['address']);
                          ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Profile updated')));
                        }
                      },
                      child: const Text('Edit Profile'),
                    ),
                  )
                ],
              ),
            ),
    );
  }
}
