import 'package:flutter/material.dart';
import 'package:clone_1/models/email.dart';

class EmailDetailsPage extends StatefulWidget {
  final Email email;
  final Function(Email) onEmailUpdated;

  const EmailDetailsPage({
    super.key,
    required this.email,
    required this.onEmailUpdated,
  });

  @override
  State<EmailDetailsPage> createState() => _EmailDetailsPageState();
}

class _EmailDetailsPageState extends State<EmailDetailsPage> {
  late Email _email;
  bool _isReplying = false;
  final _replyController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _email = widget.email;
  }

  @override
  void dispose() {
    _replyController.dispose();
    super.dispose();
  }

  String _formatFullDate(DateTime dateTime) {
    final months = [
      'Janv',
      'Févr',
      'Mars',
      'Avr',
      'Mai',
      'Juin',
      'Juil',
      'Août',
      'Sept',
      'Oct',
      'Nov',
      'Déc'
    ];
    return '${months[dateTime.month - 1]} ${dateTime.day}, ${dateTime.year} à ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  String _getInitials(String name) {
    final parts = name.split(' ');
    if (parts.isEmpty) return '';
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return (parts[0][0] + parts[parts.length - 1][0]).toUpperCase();
  }

  void _toggleStar() {
    setState(() {
      _email = _email.copyWith(isStarred: !_email.isStarred);
      widget.onEmailUpdated(_email);
    });
  }

  void _sendReply() {
    if (_replyController.text.isEmpty) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Réponse envoyée !'),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );

    setState(() {
      _isReplying = false;
      _replyController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 153, 186, 232),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color.fromARGB(255, 10, 10, 10)),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              color: Colors.white24,
            ),
            child: IconButton(
              icon: Icon(
                _email.isStarred ? Icons.star : Icons.star_border,
                color: _email.isStarred ? Colors.amber : Color.fromARGB(255, 10, 10, 10),
              ),
              onPressed: _toggleStar,
            ),
          ),
          Container(
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              color: Colors.white24,
            ),
            child: IconButton(
              icon: const Icon(Icons.archive, color: Color.fromARGB(255, 10, 10, 10)),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('E-mail archivé')),
                );
              },
            ),
          ),
          Container(
            margin: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              color: Colors.white24,
            ),
            child: IconButton(
              icon: const Icon(Icons.delete_outline, color: Color.fromARGB(255, 10, 10, 10)),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Supprimer l\'e-mail ?'),
                    content: const Text(
                        'Cet e-mail sera définitivement supprimé de votre compte.'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Annuler'),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('E-mail supprimé'),
                              backgroundColor: Colors.red,
                            ),
                          );
                        },
                        child: const Text('Supprimer',
                            style: TextStyle(color: Colors.red)),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
      body: ListView(
        children: [
          // Email Header
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Subject
                Text(
                  _email.subject,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 16),

                // Sender Info
                Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.blue.shade100,
                      child: Text(
                        _getInitials(_email.sender),
                        style: TextStyle(
                          color: Colors.blue.shade700,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _email.sender,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _email.senderEmail,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Date and actions
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        _formatFullDate(_email.timestamp),
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ),
                    PopupMenuButton(
                      icon: const Icon(Icons.more_vert,
                          color: Colors.grey, size: 20),
                      itemBuilder: (context) => [
                        const PopupMenuItem(
                          child: Row(
                            children: [
                              Icon(Icons.mark_as_unread_outlined, size: 18),
                              SizedBox(width: 8),
                              Text('Marquer comme non lu'),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          child: Row(
                            children: [
                              Icon(Icons.label_outline, size: 18),
                              SizedBox(width: 8),
                              Text('Ajouter un libellé'),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          child: Row(
                            children: [
                              Icon(Icons.block, size: 18),
                              SizedBox(width: 8),
                              Text('Bloquer l\'expéditeur'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),

          Divider(color: Colors.grey.shade300, height: 1),

          // Corps du message
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              '''${_email.preview}

Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.

Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur.

Cordialement,
${_email.sender}''',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade800,
                height: 1.6,
              ),
            ),
          ),

          Divider(color: Colors.grey.shade300, height: 1),

          // Reply section
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (!_isReplying)
                  Row(
                    children: [
                      Expanded(
                        child: TextButton.icon(
                          onPressed: () {
                            setState(() {
                              _isReplying = true;
                            });
                          },
                          icon: const Icon(Icons.reply, size: 18),
                          label: const Text('Répondre'),
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.blue.shade600,
                          ),
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Répondre à tous à venir')),
                          );
                        },
                        icon: const Icon(Icons.reply_all, size: 18),
                        label: const Text('Répondre à tous'),
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.blue.shade600,
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Transférer à venir')),
                          );
                        },
                        icon: const Icon(Icons.forward, size: 18),
                        label: const Text('Transférer'),
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.blue.shade600,
                        ),
                      ),
                    ],
                  ),
                if (_isReplying) ...[
                  const SizedBox(height: 16),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'To: ${_email.senderEmail}',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _replyController,
                          maxLines: 6,
                          minLines: 3,
                          decoration: InputDecoration(
                            hintText: 'Tapez votre réponse ici...',
                            border: InputBorder.none,
                            hintStyle: TextStyle(color: Colors.grey.shade400),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton(
                              onPressed: () {
                                setState(() {
                                  _isReplying = false;
                                  _replyController.clear();
                                });
                              },
                              child: Text(
                                'Annuler',
                                style: TextStyle(color: Colors.grey.shade600),
                              ),
                            ),
                            const SizedBox(width: 8),
                            ElevatedButton.icon(
                              onPressed: _sendReply,
                              icon: const Icon(Icons.send, size: 16),
                              label: const Text('Envoyer'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue.shade600,
                                foregroundColor: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
