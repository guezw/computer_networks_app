import 'package:flutter/material.dart';
import '../models/term.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final term = ModalRoute.of(context)!.settings.arguments as Term;

    return Scaffold(
      appBar: AppBar(title: Text(term.title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(term.fullDescription, style: const TextStyle(fontSize: 16)),
      ),
    );
  }
}