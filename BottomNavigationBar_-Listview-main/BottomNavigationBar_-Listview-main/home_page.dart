import 'package:flutter/material.dart';
import '../main.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController textController1 = TextEditingController();
  final TextEditingController textController2 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [

          TextField(
            controller: textController1,
            decoration: InputDecoration(
              labelText: "أدخل نص",
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  textController2.text = textController1.text;
                });
              },
              icon: const Icon(Icons.print),
              label: const Text("طباعة"),
            ),
          ),

          const SizedBox(height: 20),

          TextField(
            controller: textController2,
            readOnly: true,
            decoration: InputDecoration(
              labelText: "النص الناتج",
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),

          const SizedBox(height: 25),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: () {
                  if (textController2.text.trim().isEmpty) return;
                  storedTexts.add(textController2.text);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("تم حفظ النص ✔")),
                  );
                },
                icon: const Icon(Icons.save),
                label: const Text("حفظ"),
              ),

              const SizedBox(width: 20),

              ElevatedButton.icon(
                onPressed: () {
                  textController1.clear();
                  textController2.clear();
                },
                icon: const Icon(Icons.delete),
                label: const Text("مسح"),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
