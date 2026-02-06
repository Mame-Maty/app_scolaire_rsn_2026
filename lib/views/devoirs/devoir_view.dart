import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:appscolaire_rsn/viewmodels/devoir_viewmodel.dart';

class DevoirView extends StatelessWidget {
  final String studentId;

  DevoirView({required this.studentId});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<DevoirViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Devoirs")),
      body: vm.devoirs.isEmpty
          ? Center(
              child: ElevatedButton(
                onPressed: () => vm.loadDevoirs(studentId),
                child: Text("Charger les devoirs"),
              ),
            )
          : ListView.builder(
              itemCount: vm.devoirs.length,
              itemBuilder: (context, index) {
                final d = vm.devoirs[index];
                return Card(
                  margin: EdgeInsets.all(8),
                  child: ListTile(
                    title: Text(d.matiere),
                    subtitle: Text("${d.consigne}\nDate: ${d.date}"),
                  ),
                );
              },
            ),
    );
  }
}
