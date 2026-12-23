import 'package:material_ui/material_ui.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  final _first = TextEditingController();
  final _second = TextEditingController();
  String _result = '';

  void _calculate(String op) {
    final a = double.tryParse(_first.text.trim());
    final b = double.tryParse(_second.text.trim());
    setState(() {
      if (a == null || b == null) {
        _result = 'Enter both numbers';
      } else if (op == '÷' && b == 0) {
        _result = 'Cannot divide by zero';
      } else {
        final value = switch (op) {
          '+' => a + b,
          '−' => a - b,
          '×' => a * b,
          _ => a / b,
        };
        _result = 'Result = ${value.toStringAsFixed(2)}';
      }
    });
  }

  @override
  void dispose() {
    _first.dispose();
    _second.dispose();
    super.dispose();
  }

  Widget _field(TextEditingController c, String label) => Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: TextField(
          controller: c,
          keyboardType: const TextInputType.numberWithOptions(
              decimal: true, signed: true),
          decoration: InputDecoration(labelText: label),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _field(_first, 'First number'),
        _field(_second, 'Second number'),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            for (final op in ['+', '−', '×', '÷'])
              FilledButton(
                onPressed: () => _calculate(op),
                child: Text(op, style: const TextStyle(fontSize: 22)),
              ),
          ],
        ),
        const SizedBox(height: 24),
        Text(_result, style: Theme.of(context).textTheme.headlineSmall),
      ],
    );
  }
}
