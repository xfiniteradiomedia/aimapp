
import 'package:aim2025/models/conversation.dart';
import 'package:aim2025/widgets/new_chat_dialog.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class ChatsScreen extends StatefulWidget {
  const ChatsScreen({super.key});

  @override
  State<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends State<ChatsScreen> {
  final List<Conversation> _conversations = [
    Conversation(
      userId: '1',
      name: 'Alice',
      lastMessage: 'Hey, how are you?',
      avatarUrl: 'https://picsum.photos/seed/1/200',
      timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
    ),
    Conversation(
      userId: '2',
      name: 'Bob',
      lastMessage: 'What are you up to?',
      avatarUrl: 'https://picsum.photos/seed/2/200',
      timestamp: DateTime.now().subtract(const Duration(hours: 1)),
    ),
    Conversation(
      userId: '3',
      name: 'Charlie',
      lastMessage: 'See you tomorrow!',
      avatarUrl: 'https://picsum.photos/seed/3/200',
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const SliverAppBar(
            title: Text('Chats'),
            floating: true,
            pinned: true,
            snap: false,
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: Colors.grey[200],
                ),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final conversation = _conversations[index];
                return InkWell(
                  onTap: () {
                    context.go('/chat/${conversation.userId}');
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16.0, vertical: 12.0),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundImage: NetworkImage(conversation.avatarUrl),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                conversation.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                conversation.lastMessage,
                                style: TextStyle(color: Colors.grey[600]),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Text(
                          DateFormat.jm().format(conversation.timestamp),
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  ),
                );
              },
              childCount: _conversations.length,
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => const NewChatDialog(),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
