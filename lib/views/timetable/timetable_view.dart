import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:appscolaire_rsn/viewmodels/timetable_viewmodel.dart';

class TimetableView extends StatelessWidget {
  final String studentId;

  const TimetableView({super.key, required this.studentId});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<TimetableViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Emploi du temps"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Column(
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

          const SizedBox(height: 10),

          //  Barre des jours
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                Text("L", style: TextStyle(fontWeight: FontWeight.bold)),
                Text("M", style: TextStyle(fontWeight: FontWeight.bold)),
                Text("M", style: TextStyle(fontWeight: FontWeight.bold)),
                Text("J", style: TextStyle(fontWeight: FontWeight.bold)),
                Text("V", style: TextStyle(fontWeight: FontWeight.bold)),
                Text("S", style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),

          const SizedBox(height: 20),

          //  Contenu dynamique
          Expanded(
            child: vm.isLoading
                ? const Center(child: CircularProgressIndicator())
                : vm.timetable.isEmpty
                    ? Center(
                        child: Text(
                          "L'emploi du temps de votre enfant\nsera bientôt renseigné par l'administration",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey.shade700,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      )
                    : ListView.builder(
                        itemCount: vm.timetable.length,
                        itemBuilder: (context, index) {
                          final cours = vm.timetable[index];
                          return Card(
                            margin: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            child: ListTile(
                              leading: const Icon(Icons.book,
                                  color: Colors.deepPurple),
                              title: Text(cours.matiere),
                              subtitle: Text("${cours.jour} - ${cours.heure}"),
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
        type: BottomNavigationBarType.fixed, // labels visibles
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month), // calendrier
            label: "Emploi du temps",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.access_time), // horloge
            label: "Absences & Retards",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.grade), // notes
            label: "Évaluations & notes",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.rule), // discipline
            label: "Discipline",
          ),
        ],
        onTap: (index) {
          //  Navigation vers les autres pages si besoin
          switch (index) {
            case 0:
              // déjà sur emploi du temps
              break;
            case 1:
              Navigator.pushNamed(context, '/absences');
              break;
            case 2:
              Navigator.pushNamed(context, '/evaluations');
              break;
            case 3:
              Navigator.pushNamed(context, '/discipline');
              break;
          }
        },
      ),
    );
  }
}
