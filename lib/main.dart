import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// AppState global
import 'package:appscolaire_rsn/app_state.dart';

// ViewModels
import 'package:appscolaire_rsn/viewmodels/auth_viewmodel.dart';
import 'package:appscolaire_rsn/viewmodels/menu_viewmodel.dart';
import 'package:appscolaire_rsn/viewmodels/timetable_viewmodel.dart';
import 'package:appscolaire_rsn/viewmodels/devoir_viewmodel.dart';
import 'package:appscolaire_rsn/viewmodels/message_viewmodel.dart';
import 'package:appscolaire_rsn/viewmodels/paiement_viewmodel.dart';

// Views
import 'package:appscolaire_rsn/views/auth/login_view.dart';
import 'package:appscolaire_rsn/views/home/home_view.dart';
import 'package:appscolaire_rsn/views/menu/menu_view.dart';
import 'package:appscolaire_rsn/views/timetable/timetable_view.dart';
import 'package:appscolaire_rsn/views/devoirs/devoir_view.dart';
import 'package:appscolaire_rsn/views/messages/message_view.dart';
import 'package:appscolaire_rsn/views/paiements/paiement_view.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppState()), //  Fournit AppState
        ChangeNotifierProvider(create: (_) => AuthViewModel()), //  Auth
        ChangeNotifierProvider(create: (_) => MenuViewModel()), //  Menu
        ChangeNotifierProvider(
          create: (_) => TimetableViewModel(),
        ), //  Timetable
        ChangeNotifierProvider(create: (_) => DevoirViewModel()), //  Devoirs
        ChangeNotifierProvider(create: (_) => MessageViewModel()), //  Messages
        ChangeNotifierProvider(
          create: (_) => PaiementViewModel(),
        ), //  Paiements
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'École App',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      darkTheme: ThemeData(
        primarySwatch: Colors.deepPurple,
        brightness: Brightness.dark,
      ),
      themeMode: context
          .watch<AppState>()
          .themeMode, //  utilise AppState pour le thème
      home: Consumer<AuthViewModel>(
        builder: (context, authVM, _) {
          if (authVM.isAuthenticated && authVM.user != null) {
            return HomeView(studentId: authVM.user!.id);
          } else {
            return const LoginView();
          }
        },
      ),
      routes: {
        '/login': (context) => const LoginView(),
        '/home': (context) {
          final authVM = Provider.of<AuthViewModel>(context, listen: false);
          return HomeView(studentId: authVM.user?.id ?? "MATY01");
        },
        '/menu': (context) => MenuView(),
        '/timetable': (context) {
          final authVM = Provider.of<AuthViewModel>(context, listen: false);
          return TimetableView(studentId: authVM.user?.id ?? "MATY01");
        },
        '/devoirs': (context) {
          final authVM = Provider.of<AuthViewModel>(context, listen: false);
          return DevoirView(studentId: authVM.user?.id ?? "MATY01");
        },
        '/messages': (context) {
          final authVM = Provider.of<AuthViewModel>(context, listen: false);
          return MessageView(studentId: authVM.user?.id ?? "MATY01");
        },
        '/paiements': (context) {
          final authVM = Provider.of<AuthViewModel>(context, listen: false);
          return PaiementView(studentId: authVM.user?.id ?? "MATY01");
        },
      },
    );
  }
}
