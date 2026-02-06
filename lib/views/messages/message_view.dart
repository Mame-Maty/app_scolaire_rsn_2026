import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:appscolaire_rsn/viewmodels/message_viewmodel.dart';
import 'package:appscolaire_rsn/viewmodels/auth_viewmodel.dart';

class MessageView extends StatefulWidget {
  final String studentId;

  const MessageView({super.key, required this.studentId});

  @override
  State<MessageView> createState() => _MessageViewState();
}

class _MessageViewState extends State<MessageView> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<MessageViewModel>(context);
    final authVM = Provider.of<AuthViewModel>(context);

    return Scaffold(
      resizeToAvoidBottomInset:
          true, // remonte le contenu quand le clavier apparaît
      appBar: AppBar(
        title: Text(
          "Boîte de Messagerie\n${authVM.user?.nom ?? "Utilisateur"}",
          style: const TextStyle(fontSize: 16),
        ),
        backgroundColor: Colors.deepPurple,
      ),
      body: Column(
        children: [
          Expanded(
            child: vm.messages.isEmpty
                ? Center(
                    child: ElevatedButton(
                      onPressed: () => vm.loadMessages(widget.studentId),
                      child: const Text("Charger les messages"),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(8),
                    itemCount: vm.messages.length,
                    itemBuilder: (context, index) {
                      final msg = vm.messages[index];
                      final isMe = msg.expediteur == authVM.user?.nom;

                      return Align(
                        alignment: isMe
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Container(
                          margin: const EdgeInsets.symmetric(
                            vertical: 4,
                            horizontal: 8,
                          ),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isMe
                                ? Colors.deepPurple.shade100
                                : Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                msg.contenu,
                                style: const TextStyle(fontSize: 16),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                msg.dateMessage,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
          SafeArea(
            child: Container(
              padding: const EdgeInsets.fromLTRB(
                8,
                4,
                8,
                12,
              ), 
              color: Colors.grey.shade200,
              child: Row(
                children: [
                  IconButton(icon: const Icon(Icons.edit), onPressed: () {}),
                  IconButton(
                    icon: const Icon(Icons.attach_file),
                    onPressed: () {},
                  ),
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      decoration: const InputDecoration(
                        hintText: "Taper un message",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.send, color: Colors.deepPurple),
                    onPressed: () {
                      if (_controller.text.isNotEmpty) {
                        vm.sendMessage(widget.studentId, _controller.text);
                        _controller.clear();
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
