import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:appscolaire_rsn/viewmodels/paiement_viewmodel.dart';
import 'package:appscolaire_rsn/viewmodels/auth_viewmodel.dart';

class PaiementView extends StatelessWidget {
  final String studentId;

  const PaiementView({super.key, required this.studentId});

  @override
  Widget build(BuildContext context) {
    final authVM = Provider.of<AuthViewModel>(context);
    final vm = Provider.of<PaiementViewModel>(context);

    //  Charger les paiements de l'utilisateur connecté
    if (vm.paiements.isEmpty && !vm.isLoading && authVM.user != null) {
      vm.loadPaiements(authVM.user!.id);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Statut du paiement"),
        backgroundColor: Colors.deepPurple,
      ),
      body: vm.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                const SizedBox(height: 10),
                //  Nom de l'élève connecté
                Text(
                  authVM.user?.nom ?? "Élève inconnu",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
                const SizedBox(height: 20),

                //  Liste des paiements
                Expanded(
                  child: vm.paiements.isEmpty
                      ? Center(
                          child: Text(
                            "Aucun paiement trouvé pour cet utilisateur",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey.shade700,
                            ),
                          ),
                        )
                      : ListView.builder(
                          itemCount: vm.paiements.length,
                          itemBuilder: (context, index) {
                            final paiement = vm.paiements[index];
                            return Card(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              child: ListTile(
                                title: Text(paiement.libelle),
                                subtitle: Text(
                                  paiement.statut,
                                  style: TextStyle(
                                    color: paiement.statut.contains("100 %")
                                        ? Colors.green
                                        : Colors.red,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                trailing: TextButton(
                                  onPressed: () {
                                    // 👉 ouvrir détails
                                    showDialog(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        title: const Text("Détails"),
                                        content: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: const [
                                            ListTile(
                                              leading: Icon(Icons.school),
                                              title: Text(
                                                "Frais d'inscription (Collège & Lycée)",
                                              ),
                                            ),
                                            ListTile(
                                              leading: Icon(Icons.checkroom),
                                              title: Text(
                                                "Frais d'uniforme (Primaire, Collège/Lycée)",
                                              ),
                                            ),
                                          ],
                                        ),
                                        actions: [
                                          TextButton(
                                            child: const Text("Fermer"),
                                            onPressed: () =>
                                                Navigator.pop(context),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                  child: const Text("Détails"),
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),

      //  Navigation en bas
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.payment),
            label: "État des paiements",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance),
            label: "Infos bancaires",
          ),
        ],
        onTap: (index) {
          if (index == 1) {
            Navigator.pushNamed(context, '/infos-bancaires');
          }
        },
      ),
    );
  }
}
