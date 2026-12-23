import 'package:material_ui/material_ui.dart';

class SimpleInterestPage extends StatefulWidget {
  const SimpleInterestPage({super.key});

  @override
  State<SimpleInterestPage> createState() => _SimpleInterestPageState();
}

class _SimpleInterestPageState extends State<SimpleInterestPage> {
  final _principal = TextEditingController();
  final _time = TextEditingController();
  final _rate = TextEditingController();
  String _result = '';

  void _calculate() {
    final p = double.tryParse(_principal.text.trim());
    final t = double.tryParse(_time.text.trim());
    final r = double.tryParse(_rate.text.trim());
    setState(() {
      if (p == null || t == null || r == null || p < 0 || t < 0 || r < 0) {
        _result = 'Enter all three values as 0 or more';
        return;
      }
      final si = p * t * r / 100;
      _result = 'Simple interest = ${si.toStringAsFixed(2)}\n'
          'Total amount = ${(p + si).toStringAsFixed(2)}';
    });
  }

  @override
  void dispose() {
    _principal.dispose();
    _time.dispose();
    _rate.dispose();
    super.dispose();
  }

  Widget _field(TextEditingController c, String label) => Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: TextField(
          controller: c,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(labelText: label),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _field(_principal, 'Principal'),
        _field(_time, 'Time (years)'),
        _field(_rate, 'Rate (% per year)'),
        FilledButton(
            onPressed: _calculate, child: const Text('Calculate interest')),
        const SizedBox(height: 24),
        Text(_result, style: Theme.of(context).textTheme.titleLarge),
      ],
    );
  }
}
