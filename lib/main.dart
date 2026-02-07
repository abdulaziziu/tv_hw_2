import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            bottom: const TabBar(
              tabs: [
                Tab(text: "Список"),
                Tab(text: "Фото"),
              ],
            ),
          ),

          body: TabBarView(
            children: [
              ListView(
                children: [
                  Column(
                    children: const [
                      Icon(Icons.star),
                      Text("Заголовок 1"),
                      Text("Описание элемента"),
                    ],
                  ),
                  Container(height: 1, color: Colors.grey),

                  Column(
                    children: const [
                      Icon(Icons.favorite),
                      Text("Заголовок 2"),
                      Text("Описание элемента"),
                    ],
                  ),
                  Container(height: 1, color: Colors.grey),

                  Column(
                    children: const [
                      Icon(Icons.settings),
                      Text("Заголовок 3"),
                      Text("Описание элемента"),
                    ],
                  ),
                  Container(height: 1, color: Colors.grey),
                  Column(
                    children: const [
                      Icon(Icons.car_crash),
                      Text("Заголовок 4"),
                      Text("Описание элемента"),
                    ],
                  ),
                  Container(height: 1, color: Colors.grey),
                  Column(
                    children: const [
                      Icon(Icons.android),
                      Text("Заголовок 5"),
                      Text("Описание элемента"),
                    ],
                  ),
                  Container(height: 1, color: Colors.grey),
                ],
              ),
              Column(
                children: [
                  DropdownButton(
                    items: const [
                      DropdownMenuItem(value: "1", child: Text("Вариант 1")),
                      DropdownMenuItem(value: "2", child: Text("Вариант 2")),
                      DropdownMenuItem(value: "3", child: Text("Вариант 3")),
                    ],
                    onChanged: null,
                  ),

                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.notifications),
                  ),

                  Expanded(
                    child: Stack(
                      children: [
                        Image.network(
                          "data:image/jpeg;base64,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",
                          width: double.infinity,
                          height: double.infinity,
                          fit: BoxFit.cover,
                        ),

                        const Center(
                          child: Text(
                            "Это фото сделано вручную без ии",
                            style: TextStyle(fontSize: 20, color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
