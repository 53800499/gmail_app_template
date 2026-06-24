import 'package:flutter/material.dart';
import 'package:clone_1/models/email.dart';

class ComposeEmailPage extends StatefulWidget {
  final Function(Email)? onEmailSent;

  const ComposeEmailPage({super.key, this.onEmailSent});

  @override
  State<ComposeEmailPage> createState() => _ComposeEmailPageState();
}

class _ComposeEmailPageState extends State<ComposeEmailPage> {
  final _formKey = GlobalKey<FormState>();
  final _toController = TextEditingController();
  final _ccController = TextEditingController();
  final _bccController = TextEditingController();
  final _subjectController = TextEditingController();
  final _bodyController = TextEditingController();

  bool _expandCcBcc = false;
  bool _isSending = false;

  @override
  void dispose() {
    _toController.dispose();
    _ccController.dispose();
    _bccController.dispose();
    _subjectController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  void _sendEmail() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isSending = true;
      });

      // Simuler l'envoi du mail
      Future.delayed(const Duration(seconds: 1), () {
        // Créer un nouvel email
        final newEmail = Email(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          sender: 'Moi',
          senderEmail: 'user@gmail.com',
          subject: _subjectController.text,
          preview: _bodyController.text.substring(
            0,
            _bodyController.text.length > 100
                ? 100
                : _bodyController.text.length,
          ),
          timestamp: DateTime.now(),
          isRead: true,
        );

        if (widget.onEmailSent != null) {
          widget.onEmailSent!(newEmail);
        }

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('Email envoyé avec succès'),
              backgroundColor: Colors.green,
              duration: const Duration(seconds: 2),
            ),
          );

          Navigator.pop(context);
        }
      });
    }
  }

  void _discardDraft() {
    if (_toController.text.isEmpty &&
        _ccController.text.isEmpty &&
        _bccController.text.isEmpty &&
        _subjectController.text.isEmpty &&
        _bodyController.text.isEmpty) {
      Navigator.pop(context);
      return;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Abandonner le brouillon ?'),
        content: const Text('Votre brouillon sera définitivement supprimé.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Conserver le brouillon'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('Abandonner', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 153, 186, 232),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Color.fromARGB(255, 5, 5, 5)),
          onPressed: _discardDraft,
        ),
        title: const Text(
          'Rédiger',
          style: TextStyle(color: Color.fromARGB(255, 11, 11, 11), fontSize: 18),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: _isSending
                  ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Color.fromARGB(255, 11, 11, 11)),
                      ),
                    )
                  : TextButton.icon(
                      onPressed: _sendEmail,
                      icon: const Icon(Icons.send, color: Color.fromARGB(255, 10, 10, 10), size: 20),
                      label: const Text('Envoyer', style: TextStyle(color: Color.fromARGB(255, 11, 11, 11))),
                    ),
            ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          children: [
            // To field
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      SizedBox(
                        width: 80,
                        child: Text(
                          'À',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Expanded(
                        child: TextFormField(
                          controller: _toController,
                          decoration: InputDecoration(
                            hintText: 'Destinataires',
                            border: InputBorder.none,
                            hintStyle: TextStyle(color: Colors.grey.shade400),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Veuillez entrer un destinataire';
                            }
                            if (!value.contains('@')) {
                              return 'Veuillez entrer un e-mail valide';
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                  Divider(color: Colors.grey.shade300, height: 1),
                ],
              ),
            ),

            // CC and BCC toggle
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextButton.icon(
                onPressed: () {
                  setState(() {
                    _expandCcBcc = !_expandCcBcc;
                  });
                },
                icon: Icon(
                  _expandCcBcc ? Icons.expand_less : Icons.add,
                  color: Colors.blue.shade600,
                  size: 18,
                ),
                label: Text(
                  _expandCcBcc ? 'Masquer' : 'Ajouter Cc, Cci',
                  style: TextStyle(
                    color: Colors.blue.shade600,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),

            // CC field
            if (_expandCcBcc)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        SizedBox(
                          width: 80,
                          child: Text(
                            'Cc',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade600,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Expanded(
                          child: TextFormField(
                            controller: _ccController,
                            decoration: InputDecoration(
                              hintText: 'Destinataires',
                              border: InputBorder.none,
                              hintStyle: TextStyle(color: Colors.grey.shade400),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Divider(color: Colors.grey.shade300, height: 1),
                  ],
                ),
              ),

            // BCC field
            if (_expandCcBcc)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        SizedBox(
                          width: 80,
                          child: Text(
                            'Bcc',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade600,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Expanded(
                          child: TextFormField(
                            controller: _bccController,
                            decoration: InputDecoration(
                              hintText: 'Destinataires',
                              border: InputBorder.none,
                              hintStyle: TextStyle(color: Colors.grey.shade400),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Divider(color: Colors.grey.shade300, height: 1),
                  ],
                ),
              ),

            // Subject field
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    controller: _subjectController,
                    decoration: InputDecoration(
                      hintText: 'Objet',
                      border: InputBorder.none,
                      hintStyle: TextStyle(color: Colors.grey.shade400),
                      contentPadding: EdgeInsets.zero,
                    ),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Veuillez ajouter un objet';
                      }
                      return null;
                    },
                  ),
                  Divider(color: Colors.grey.shade300, height: 1),
                ],
              ),
            ),

            // Champ Corps
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextFormField(
                controller: _bodyController,
                maxLines: null,
                minLines: 10,
                decoration: InputDecoration(
                  hintText: 'Rédiger un e-mail',
                  border: InputBorder.none,
                  hintStyle: TextStyle(color: Colors.grey.shade400),
                  contentPadding: EdgeInsets.zero,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez écrire un message';
                  }
                  return null;
                },
              ),
            ),

            // Boutons d'action
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  ElevatedButton.icon(
                    onPressed: _isSending ? null : _sendEmail,
                    icon: const Icon(Icons.send, size: 18),
                    label: const Text('Envoyer'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade600,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      disabledBackgroundColor: Colors.grey.shade300,
                    ),
                  ),
                  const SizedBox(width: 12),
                  TextButton.icon(
                    onPressed: _isSending ? null : _discardDraft,
                    icon: const Icon(Icons.delete_outline, size: 18),
                    label: const Text('Abandonner'),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.red,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
