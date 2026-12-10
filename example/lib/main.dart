import 'package:flutter_horizontal_date_picker/flutter_horizontal_date_picker.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Example',
      theme: ThemeData(colorSchemeSeed: Colors.blue),
      home: const ExamplePage(),
    );
  }
}

class ExamplePage extends StatefulWidget {
  const ExamplePage({super.key});

  @override
  State<ExamplePage> createState() => _ExamplePageState();
}

class _Sample {
  const _Sample(this.name, this.duration, this.itemCount);

  final String name;
  final Duration duration;
  final int itemCount;
}

const _samples = [
  _Sample('Days', Duration(days: 40), 40),
  _Sample('Hours', Duration(hours: 30), 40),
  _Sample('Minutes', Duration(minutes: 100), 50),
  _Sample('Seconds', Duration(seconds: 120), 60),
];

class _ExamplePageState extends State<ExamplePage> {
  late final List<DateTime?> _selected = List.filled(_samples.length, null);
  bool _skipTime = false;

  DateTime get _now => _skipTime ? DateTime.now().to000000 : DateTime.now();

  @override
  void initState() {
    super.initState();
    _selected[0] = _now.add(const Duration(days: 5));
  }

  @override
  Widget build(BuildContext context) {
    final begin = _now;
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Horizontal Date Picker')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Skip current HH:mm:ss'),
                Checkbox(
                  value: _skipTime,
                  onChanged: (value) =>
                      setState(() => _skipTime = value ?? false),
                ),
              ],
            ),
            const SizedBox(height: 20),
            for (var i = 0; i < _samples.length; i++) ...[
              FittedBox(
                child: Text(
                  '${_samples[i].name}:\n'
                  '$begin to ${begin.add(_samples[i].duration)}\n'
                  '${_samples[i].itemCount} items',
                  textAlign: TextAlign.center,
                ),
              ),
              HorizontalDatePicker(
                begin: begin,
                end: begin.add(_samples[i].duration),
                selected: _selected[i],
                onSelected: (item) => setState(() => _selected[i] = item),
                itemBuilder: (DateTime itemValue, DateTime? selected) {
                  final isSelected =
                      selected?.difference(itemValue).inMilliseconds == 0;
                  return Text(
                    itemValue.formatted(pattern: 'EEE\ndd/MM\nHH:mm:ss'),
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.black54,
                      fontSize: 12,
                    ),
                    textAlign: TextAlign.center,
                  );
                },
                itemCount: _samples[i].itemCount,
                itemSpacing: 12,
              ),
              const Divider(height: 12),
            ],
          ],
        ),
      ),
    );
  }
}
