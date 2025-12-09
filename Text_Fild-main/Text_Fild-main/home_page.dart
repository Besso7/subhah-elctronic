import 'package:flutter/material.dart';
import 'second_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController txt1 = TextEditingController();
  TextEditingController txt2 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(" صفحة الإدخال :")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: txt1,
              decoration: const InputDecoration(
                labelText: "ادخل النص ",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: txt2,
              readOnly: true,
              decoration: const InputDecoration(
                labelText: "الناتج",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  txt2.text = txt1.text;
                });
              },
              child: const Text("ادخال"),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SecondPage(data: txt1.text),
                  ),
                );
              },
              child: const Text("الأنتقال "),
            ),

            const SizedBox(height: 10),

            IconButton(
              onPressed: () {
                setState(() {
                  txt1.clear();
                  txt2.clear();
                });
              },
              icon: const Icon(Icons.delete, color: Colors.red),
              iconSize: 30,
            )

          ],
        ),
      ),
    );
  }
}
