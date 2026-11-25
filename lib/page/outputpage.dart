import 'package:material_ui/material_ui.dart';

class OutputPage extends StatelessWidget {
  final String firstName;
  final String lastName;
  final String gender;
  final String department;

  const OutputPage({
    super.key,
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.department,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Output Page'),
        backgroundColor: Colors.blue,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text(
              'Student Information',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            Text('First Name: $firstName'),

            const SizedBox(height: 10),

            Text('Last Name: $lastName'),

            const SizedBox(height: 10),

            Text('Gender: $gender'),

            const SizedBox(height: 10),

            Text('Department: $department'),
          ],
        ),
      ),
    );
  }
}
