
import 'package:aim2025/models/user.dart';
import 'package:flutter/material.dart';

class NewChatDialog extends StatefulWidget {
  const NewChatDialog({super.key});

  @override
  State<NewChatDialog> createState() => _NewChatDialogState();
}

class _NewChatDialogState extends State<NewChatDialog> {
  final TextEditingController _searchController = TextEditingController();
  final List<AppUser> _users = [
    AppUser(
      uid: '4',
      email: 'dave@example.com',
      displayName: 'Dave',
      photoURL: 'https://picsum.photos/seed/4/200',
    ),
    AppUser(
      uid: '5',
      email: 'eve@example.com',
      displayName: 'Eve',
      photoURL: 'https://picsum.photos/seed/5/200',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('New Chat'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _searchController,
            decoration: const InputDecoration(
              hintText: 'Search for a user...',
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 200,
            width: double.maxFinite,
            child: ListView.builder(
              itemCount: _users.length,
              itemBuilder: (context, index) {
                final user = _users[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: user.photoURL != null
                        ? NetworkImage(user.photoURL!)
                        : null,
                    child: user.photoURL == null
                        ? const Icon(Icons.person)
                        : null,
                  ),
                  title: Text(user.displayName ?? ''),
                  onTap: () {
                    // Start a new chat with the selected user
                    Navigator.of(context).pop();
                  },
                );
              },
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
      ],
    );
  }
}
