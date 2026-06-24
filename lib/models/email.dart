class Email {
  final String id;
  final String sender;
  final String senderEmail;
  final String subject;
  final String preview;
  final DateTime timestamp;
  final bool isStarred;
  final bool isRead;
  final String? avatarUrl;

  Email({
    required this.id,
    required this.sender,
    required this.senderEmail,
    required this.subject,
    required this.preview,
    required this.timestamp,
    this.isStarred = false,
    this.isRead = false,
    this.avatarUrl,
  });

  Email copyWith({
    String? id,
    String? sender,
    String? senderEmail,
    String? subject,
    String? preview,
    DateTime? timestamp,
    bool? isStarred,
    bool? isRead,
    String? avatarUrl,
  }) {
    return Email(
      id: id ?? this.id,
      sender: sender ?? this.sender,
      senderEmail: senderEmail ?? this.senderEmail,
      subject: subject ?? this.subject,
      preview: preview ?? this.preview,
      timestamp: timestamp ?? this.timestamp,
      isStarred: isStarred ?? this.isStarred,
      isRead: isRead ?? this.isRead,
      avatarUrl: avatarUrl ?? this.avatarUrl,
    );
  }
}
