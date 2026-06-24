import 'package:flutter/material.dart';
import 'package:clone_1/models/email.dart';
import 'package:clone_1/widgets/email_tile.dart';
import 'package:clone_1/pages/compose_email.dart';
import 'package:clone_1/pages/email_details.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> with SingleTickerProviderStateMixin {
  int currentNavIndex = 0;
  int currentTabIndex = 0;
  late TabController _tabController;

  final List<Email> allEmails = [
    Email(
      id: '1',
      sender: 'Jean Dupont',
      senderEmail: 'jean.dupont@example.com',
      subject: 'Réunion demain à 15h',
      preview: 'Salut, je voulais confirmer notre réunion demain à 15h dans la salle de conférence...',
      timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
      isRead: false,
    ),
    Email(
      id: '2',
      sender: 'Marie Martin',
      senderEmail: 'marie.martin@example.com',
      subject: 'Mise à jour du projet - Résultats Q1',
      preview: 'Les résultats du Q1 sont disponibles. Nous avons dépassé nos objectifs de 15%. Voici le détail...',
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      isRead: false,
    ),
    Email(
      id: '3',
      sender: 'Chef d\'équipe',
      senderEmail: 'chef@company.com',
      subject: 'Intégration d\'un nouveau membre',
      preview: 'Bienvenue à Sarah dans l\'équipe ! Elle rejoindra notre équipe en tant que Développeuse Senior...',
      timestamp: DateTime.now().subtract(const Duration(hours: 5)),
      isRead: true,
    ),
    Email(
      id: '4',
      sender: 'Département RH',
      senderEmail: 'rh@company.com',
      subject: 'Inscription aux avantages sociaux - Ouverture',
      preview: 'L\'inscription aux avantages sociaux pour 2024 est maintenant ouverte. Veuillez examiner les options et...',
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      isRead: true,
    ),
    Email(
      id: '5',
      sender: 'Support Client',
      senderEmail: 'support@client.com',
      subject: 'Rép : Votre ticket de support #12345',
      preview: 'Merci de nous avoir contactés. Nous avons examiné votre demande et...',
      timestamp: DateTime.now().subtract(const Duration(days: 2)),
      isRead: true,
      isStarred: true,
    ),
    Email(
      id: '6',
      sender: 'Équipe Marketing',
      senderEmail: 'marketing@company.com',
      subject: 'Résultats de la campagne - Août',
      preview: 'Notre campagne d\'août a atteint 50K impressions ! Taux de clic...',
      timestamp: DateTime.now().subtract(const Duration(days: 3)),
      isRead: true,
    ),
    Email(
      id: '7',
      sender: 'Mises à jour Produit',
      senderEmail: 'product@company.com',
      subject: 'Nouvelle version : Analyse Avancée',
      preview: 'Nous sommes ravis d\'annoncer la sortie du module Analyse Avancée...',
      timestamp: DateTime.now().subtract(const Duration(days: 5)),
      isRead: true,
    ),
  ];

  late List<Email> _emails;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _emails = List.from(allEmails);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _toggleStar(int index) {
    setState(() {
      _emails[index] = _emails[index].copyWith(isStarred: !_emails[index].isStarred);
    });
  }

  void _markAsRead(int index) {
    setState(() {
      _emails[index] = _emails[index].copyWith(isRead: true);
    });
  }

  List<Email> _getFilteredEmails() {
    switch (currentNavIndex) {
      case 0: // Inbox
        return _emails;
      case 1: // Starred
        return _emails.where((e) => e.isStarred).toList();
      case 2: // Sent
        return _emails.take(3).toList();
      case 3: // Drafts
        return _emails.skip(5).take(2).toList();
      default:
        return _emails;
    }
  }

  String _getNavLabel() {
    switch (currentNavIndex) {
      case 0:
        return 'Boîte de réception';
      case 1:
        return 'Favorites';
      case 2:
        return 'Envoyés';
      case 3:
        return 'Brouillons';
      default:
        return 'Gmail';
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredEmails = _getFilteredEmails();
    final unreadCount =
        _emails.where((e) => !e.isRead).length;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 153, 186, 232),
        elevation: 0,
        leadingWidth: 70,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16, top: 8, bottom: 8),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              color: const Color.fromARGB(60, 100, 192, 226),
            ),
            child: Builder(
              builder: (context) {
                return IconButton(
                  icon: const Icon(Icons.menu, color: Color.fromARGB(255, 10, 10, 10),
                  ),
                  onPressed: () {
                    Scaffold.of(context).openDrawer();
                  },
                );
              },
            )
          ),
        ),
        title: Text(
          _getNavLabel(),
          style: const TextStyle(
            color: Color.fromARGB(255, 10, 10, 10),
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              color: Colors.white24,
            ),
            child: IconButton(
              icon: const Icon(Icons.search, color: Color.fromARGB(255, 10, 10, 10),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Fonction de recherche à venir')),
                );
              },
            ),
          ),
          Stack(
            children: [
              Container(
                margin: const EdgeInsets.only(right: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  color: Colors.white24,
                ),
                child: IconButton(
                  icon: const Icon(Icons.notifications_none, color: Color.fromARGB(255, 10, 10, 10),
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Pas de nouvelles notifications')),
                    );
                  },
                ),
              ),
              if (unreadCount > 0)
                Positioned(
                  right: 12,
                  top: 4,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
                    child: Text(
                      unreadCount.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: filteredEmails.length,
        itemBuilder: (context, index) {
          return EmailTile(
            email: filteredEmails[index],
            onTap: () {
              _markAsRead(index);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => EmailDetailsPage(
                    email: filteredEmails[index],
                    onEmailUpdated: (updatedEmail) {
                      setState(() {
                        final emailIndex =
                            _emails.indexWhere((e) => e.id == updatedEmail.id);
                        if (emailIndex != -1) {
                          _emails[emailIndex] = updatedEmail;
                        }
                      });
                    },
                  ),
                ),
              );
            },
            onStarred: (isStarred) {
              _toggleStar(_emails.indexWhere((e) => e.id == filteredEmails[index].id));
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue.shade600,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ComposeEmailPage(
                onEmailSent: (email) {
                  setState(() {
                    allEmails.insert(0, email);
                    _emails.insert(0, email);
                  });
                },
              ),
            ),
          );
        },
        child: const Icon(Icons.edit, color: Colors.white),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: Colors.grey.shade200, width: 1)),
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8)],
        ),
        child: NavigationBar(
          selectedIndex: currentNavIndex,
          onDestinationSelected: (int index) {
            setState(() {
              currentNavIndex = index;
            });
          },
          indicatorColor: Colors.blue.shade100,
          backgroundColor: Colors.white,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.inbox),
              label: 'Boîte de réception',
            ),
            NavigationDestination(
              icon: Icon(Icons.star_border),
              label: 'Favoris',
            ),
            NavigationDestination(
              icon: Icon(Icons.send),
              label: 'Envoyés',
            ),
            NavigationDestination(
              icon: Icon(Icons.drafts),
              label: 'Brouillons',
            ),
          ],
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue.shade600,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center, 
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    alignment: Alignment.center,
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: Center(
                      child: Text(
                        'U',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'user@gmail.com',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.inbox),
              title: const Text('Boîte de réception'),
              onTap: () {
                Navigator.pop(context);
                setState(() => currentNavIndex = 0);
              },
            ),
            ListTile(
              leading: const Icon(Icons.star_border),
              title: const Text('Favoris'),
              onTap: () {
                Navigator.pop(context);
                setState(() => currentNavIndex = 1);
              },
            ),
            ListTile(
              leading: const Icon(Icons.send),
              title: const Text('Envoyés'),
              onTap: () {
                Navigator.pop(context);
                setState(() => currentNavIndex = 2);
              },
            ),
            ListTile(
              leading: const Icon(Icons.drafts),
              title: const Text('Brouillons'),
              onTap: () {
                Navigator.pop(context);
                setState(() => currentNavIndex = 3);
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Paramètres'),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Paramètres a venir')),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.help),
              title: const Text('Aide et feedback'),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Aide a venir')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
