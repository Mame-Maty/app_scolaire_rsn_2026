import 'package:appscolaire_rsn/app_state.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:appscolaire_rsn/viewmodels/auth_viewmodel.dart';
import 'package:appscolaire_rsn/views/menu/menu_view.dart';
import 'package:appscolaire_rsn/views/timetable/timetable_view.dart';
import 'package:appscolaire_rsn/views/devoirs/devoir_view.dart';
import 'package:appscolaire_rsn/views/messages/message_view.dart';
import 'package:appscolaire_rsn/views/paiements/paiement_view.dart';

class HomeView extends StatelessWidget {
  final String studentId;

  const HomeView({super.key, required this.studentId});

  @override
  Widget build(BuildContext context) {
    final authVM = Provider.of<AuthViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Accueil"),
        backgroundColor: Colors.deepPurple,
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: () {
              Provider.of<AppState>(context, listen: false).toggleTheme();
            },
          ),
        ],
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(authVM.user?.nom ?? "Utilisateur"),
              accountEmail: Text("Classe : ${authVM.user?.classe ?? "N/A"}"),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.school, color: Colors.deepPurple, size: 30),
              ),
              decoration: const BoxDecoration(color: Colors.deepPurple),
            ),
            ListTile(
              leading: const Icon(Icons.restaurant_menu, color: Colors.orange),
              title: const Text("Menu cantine"),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => MenuView()),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.schedule, color: Colors.blue),
              title: const Text("Emploi du temps"),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => TimetableView(studentId: studentId),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.book, color: Colors.green),
              title: const Text("Devoirs"),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DevoirView(studentId: studentId),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.message, color: Colors.red),
              title: const Text("Messages"),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => MessageView(studentId: studentId),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.payment, color: Colors.teal),
              title: const Text("Paiements"),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PaiementView(studentId: studentId),
                ),
              ),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.exit_to_app),
              title: const Text("Se déconnecter"),
              onTap: () {
                authVM.logout();
                Navigator.pushReplacementNamed(context, '/login');
              },
            ),
          ],
        ),
      ),

      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.deepPurple.shade100,
            child: Text(
              "Bienvenue ${authVM.user?.nom ?? studentId} ",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              padding: const EdgeInsets.all(16),
              children: [
                _buildCard(
                  context,
                  Icons.restaurant_menu,
                  Colors.orange,
                  "Menu cantine",
                  () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => MenuView()),
                    );
                  },
                ),
                _buildCard(
                  context,
                  Icons.schedule,
                  Colors.blue,
                  "Emploi du temps",
                  () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => TimetableView(studentId: studentId),
                      ),
                    );
                  },
                ),
                _buildCard(context, Icons.book, Colors.green, "Devoirs", () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DevoirView(studentId: studentId),
                    ),
                  );
                }),
                _buildCard(context, Icons.message, Colors.red, "Messages", () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MessageView(studentId: studentId),
                    ),
                  );
                }),
                _buildCard(
                  context,
                  Icons.payment,
                  Colors.teal,
                  "Paiements",
                  () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PaiementView(studentId: studentId),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(
    BuildContext context,
    IconData icon,
    Color color,
    String title,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          color: color.withOpacity(0.9),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 40, color: Colors.white),
                const SizedBox(height: 10),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
