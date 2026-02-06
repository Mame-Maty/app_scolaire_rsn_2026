import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:appscolaire_rsn/viewmodels/menu_viewmodel.dart';

class MenuView extends StatelessWidget {
  const MenuView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<MenuViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Menu de la cantine"),
        backgroundColor: Colors.deepPurple,
      ),
      body: vm.isLoading
          ? const Center(child: CircularProgressIndicator())
          : vm.menu.isEmpty
              ? Center(
                  child: ElevatedButton(
                    onPressed: () => vm.loadMenu(),
                    child: const Text("Charger le menu"),
                  ),
                )
              : Column(
                  children: [
                    //  Bandeau de dates
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      color: Colors.deepPurple.shade100,
                      child: Text(
                        "Du ${vm.startDate} Au ${vm.endDate}",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepPurple,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Liste des repas
                    Expanded(
                      child: ListView.builder(
                        itemCount: vm.menu.length,
                        itemBuilder: (context, index) {
                          final repas = vm.menu[index];
                          return Card(
                            margin: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            child: ListTile(
                              leading: const Icon(Icons.restaurant_menu,
                                  color: Colors.deepPurple),
                              title: Text("PLAT : ${repas.plat}"),
                              subtitle: Text("DESSERT : ${repas.dessert}"),
                              trailing: Text(
                                repas.jour,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
    );
  }
}
