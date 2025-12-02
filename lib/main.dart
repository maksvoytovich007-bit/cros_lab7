import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// 1. StatelessWidget для кореня додатку
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Corner Radius Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const CornerRadiusControlScreen(),
    );
  }
}

// 2. StatefulWidget для керування станом
class CornerRadiusControlScreen extends StatefulWidget {
  const CornerRadiusControlScreen({super.key});

  @override
  State<CornerRadiusControlScreen> createState() => _CornerRadiusControlScreenState();
}

class _CornerRadiusControlScreenState extends State<CornerRadiusControlScreen> {
  // Стан для 4-х радіусів, діапазон від 0.0 до 75.0 (половина розміру контейнера 150x150)
  double _topLeftRadius = 25.0;
  double _topRightRadius = 0.0;
  double _bottomLeftRadius = 50.0;
  double _bottomRightRadius = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue.shade50, // Дуже світло-синій

      appBar: AppBar(
        // --- ЗМІНА 2: Темно-синій колір AppBar ---
        backgroundColor: Colors.indigo, // Темно-синій колір
        title: const Text('Lab07'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // Контейнер, радіуси якого контролюються станом
            Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: Colors.blue, // Синій колір
                // Використання BorderRadius.only для індивідуального керування
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(_topLeftRadius),
                  topRight: Radius.circular(_topRightRadius),
                  bottomLeft: Radius.circular(_bottomLeftRadius),
                  bottomRight: Radius.circular(_bottomRightRadius),
                ),
              ),
            ),

            const SizedBox(height: 40),

            // Рядок для повзунків Top-Left та Top-Right
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Stateless віджет повзунка для Top-Left
                RadiusSlider(
                  label: 'TL',
                  currentValue: _topLeftRadius,
                  onChanged: (newValue) {
                    setState(() {
                      _topLeftRadius = newValue;
                    });
                  },
                ),
                // Stateless віджет повзунка для Top-Right
                RadiusSlider(
                  label: 'TR',
                  currentValue: _topRightRadius,
                  onChanged: (newValue) {
                    setState(() {
                      _topRightRadius = newValue;
                    });
                  },
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Рядок для повзунків Bottom-Left та Bottom-Right
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Stateless віджет повзунка для Bottom-Left
                RadiusSlider(
                  label: 'BL',
                  currentValue: _bottomLeftRadius,
                  onChanged: (newValue) {
                    setState(() {
                      _bottomLeftRadius = newValue;
                    });
                  },
                ),
                // Stateless віджет повзунка для Bottom-Right
                RadiusSlider(
                  label: 'BR',
                  currentValue: _bottomRightRadius,
                  onChanged: (newValue) {
                    setState(() {
                      _bottomRightRadius = newValue;
                    });
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// 3. StatelessWidget для перевикористовуваного повзунка
class RadiusSlider extends StatelessWidget {
  final String label;
  final double currentValue;
  final ValueChanged<double> onChanged; // Функція зворотного виклику

  const RadiusSlider({
    super.key,
    required this.label,
    required this.currentValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('$label: ${currentValue.toStringAsFixed(2)}'), // Відображення значення
        SizedBox(
          width: 150, // Обмеження ширини повзунка
          child: Slider(
            value: currentValue,
            min: 0.0,
            max: 75.0, // Максимальний радіус, щоб не виходити за межі контейнера 150x150
            divisions: 150, // Крок 0.5
            label: currentValue.toStringAsFixed(1),
            onChanged: onChanged, // Виклик функції оновлення стану в батьківському віджеті
          ),
        ),
      ],
    );
  }
}