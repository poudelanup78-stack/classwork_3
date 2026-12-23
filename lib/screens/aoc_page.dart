import 'dart:math';

import 'package:material_ui/material_ui.dart';

class AocPage extends StatefulWidget {
  const AocPage({super.key});

  @override
  State<AocPage> createState() => _AocPageState();
}

class _AocPageState extends State<AocPage> {
  final _radius = TextEditingController();
  String _result = '';

  void _calculate() {
    final r = double.tryParse(_radius.text.trim());
    setState(() {
      _result = (r == null || r < 0)
          ? 'Enter a radius of 0 or more'
          : 'Area = ${(pi * r * r).toStringAsFixed(2)}';
    });
  }

  @override
  void dispose() {
    _radius.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        TextField(
          controller: _radius,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(labelText: 'Radius'),
        ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: _calculate,
          child: const Text('Calculate area'),
        ),
        const SizedBox(height: 24),
        Text(_result, style: Theme.of(context).textTheme.headlineSmall),
      ],
    );
  }
}
