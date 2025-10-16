
class Conversation {
  final String userId;
  final String name;
  final String lastMessage;
  final String avatarUrl;
  final DateTime timestamp;

  Conversation({
    required this.userId,
    required this.name,
    required this.lastMessage,
    required this.avatarUrl,
    required this.timestamp,
  });
}
