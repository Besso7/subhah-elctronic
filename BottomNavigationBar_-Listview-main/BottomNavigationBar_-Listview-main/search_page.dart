import 'package:flutter/material.dart';
import '../main.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {

  @override
  Widget build(BuildContext context) {
    return storedTexts.isEmpty
        ? const Center(child: Text("لا يوجد نصوص محفوظة"))
        : ListView.builder(
      itemCount: storedTexts.length,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(storedTexts[index]),
          trailing: IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () {
              setState(() => storedTexts.removeAt(index));
            },
          ),
        );
      },
    );
  }
}
