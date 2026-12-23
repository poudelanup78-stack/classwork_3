import 'package:material_ui/material_ui.dart';

class Student {
  const Student(this.name, this.roll, this.course, this.address);
  final String name, roll, course, address;
}

class StudentPage extends StatefulWidget {
  const StudentPage({super.key});

  @override
  State<StudentPage> createState() => _StudentPageState();
}

class _StudentPageState extends State<StudentPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _roll = TextEditingController();
  final _course = TextEditingController();
  final _address = TextEditingController();
  final List<Student> _students = [];

  List<TextEditingController> get _all => [_name, _roll, _course, _address];

  void _add() {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _students.add(Student(_name.text.trim(), _roll.text.trim(),
        _course.text.trim(), _address.text.trim())));
    for (final c in _all) {
      c.clear();
    }
  }

  @override
  void dispose() {
    for (final c in _all) {
      c.dispose();
    }
    super.dispose();
  }

  Widget _field(TextEditingController c, String label) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: TextFormField(
          controller: c,
          decoration: InputDecoration(labelText: label),
          validator: (v) =>
              (v == null || v.trim().isEmpty) ? '$label is required' : null,
        ),
      );

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _field(_name, 'Name'),
            _field(_roll, 'Roll number'),
            _field(_course, 'Course'),
            _field(_address, 'Address'),
            FilledButton(onPressed: _add, child: const Text('Add student')),
            const SizedBox(height: 16),
            if (_students.isEmpty) const Text('No students added yet.'),
            for (final s in _students)
              Card(
                child: ListTile(
                  title: Text(s.name),
                  subtitle: Text(
                      'Roll: ${s.roll}\nCourse: ${s.course}\nAddress: ${s.address}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    tooltip: 'Delete student',
                    onPressed: () => setState(() => _students.remove(s)),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
