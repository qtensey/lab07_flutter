import 'package:flutter/material.dart';

// Головна точка входу, використовує StatelessWidget
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Radius Configurator Demo',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        useMaterial3: false, // Використовуємо старіший дизайн для відповідності прикладу
      ),
      home: const HomePage(), // Ваш Stateful віджет
    );
  }
}

// Stateful віджет для зберігання та оновлення стану радіусів
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Змінні стану (радіуси для чотирьох кутів)
  double _topLeftRadius = 56.02;
  double _topRightRadius = 40.28;
  double _bottomLeftRadius = 54.17;
  double _bottomRightRadius = 34.49;

  // Максимальне значення для Slider. Оскільки контейнер 150x150, 75 – це
  // максимальний радіус для повного кола, але 100 дає більше простору для експериментів.
  static const double _maxRadius = 100.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter lab 7'),
        backgroundColor: Colors.deepPurple[100],
        foregroundColor: Colors.black87,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const SizedBox(height: 50),
              // Центральний контейнер із динамічним заокругленням
              Center(
                child: Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    color: Colors.deepPurpleAccent,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(_topLeftRadius),
                      topRight: Radius.circular(_topRightRadius),
                      bottomLeft: Radius.circular(_bottomLeftRadius),
                      bottomRight: Radius.circular(_bottomRightRadius),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 80),

              // ----------------------------------------------------
              // Рядок контролів (Top Left та Top Right)
              // ----------------------------------------------------
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: _buildSliderControl(
                      label: 'TL',
                      currentValue: _topLeftRadius,
                      onChanged: (newValue) {
                        setState(() {
                          _topLeftRadius = newValue;
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: _buildSliderControl(
                      label: 'TR',
                      currentValue: _topRightRadius,
                      onChanged: (newValue) {
                        setState(() {
                          _topRightRadius = newValue;
                        });
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // ----------------------------------------------------
              // Рядок контролів (Bottom Left та Bottom Right)
              // ----------------------------------------------------
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: _buildSliderControl(
                      label: 'BL',
                      currentValue: _bottomLeftRadius,
                      onChanged: (newValue) {
                        setState(() {
                          _bottomLeftRadius = newValue;
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: _buildSliderControl(
                      label: 'BR',
                      currentValue: _bottomRightRadius,
                      onChanged: (newValue) {
                        setState(() {
                          _bottomRightRadius = newValue;
                        });
                      },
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

  // Допоміжний метод для створення одного елемента управління повзунком
  Widget _buildSliderControl({
    required String label,
    required double currentValue,
    required ValueChanged<double> onChanged,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Текст, що відображає поточне значення
        Text(
          '$label: ${currentValue.toStringAsFixed(2)}',
          style: const TextStyle(fontSize: 16),
        ),
        // Віджет Slider
        Slider(
          value: currentValue,
          min: 0.0,
          max: _maxRadius,
          divisions: (_maxRadius * 2).toInt(), // Робить крок 0.5
          onChanged: onChanged, // Викликає setState в батьківському віджеті
          activeColor: Colors.deepPurple,
          inactiveColor: Colors.deepPurple[200],
        ),
      ],
    );
  }
}