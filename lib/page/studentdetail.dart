import 'package:material_ui/material_ui.dart';

class StudentDetails extends StatefulWidget {
  const StudentDetails({super.key});

  @override
  State<StudentDetails> createState() => _StudentDetailsState();
}

class _StudentDetailsState extends State<StudentDetails> {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();

  String gender = 'Male';
  String department = 'IT';

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Details'),
        backgroundColor: Colors.blue,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text('First Name'),

            TextField(
              controller: firstNameController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Enter first name',
              ),
            ),

            const SizedBox(height: 15),

            const Text('Last Name'),

            TextField(
              controller: lastNameController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Enter last name',
              ),
            ),

            const SizedBox(height: 15),

            const Text('Gender'),

            Row(
              children: [
                Radio<String>(
                  value: 'Male',
                  groupValue: gender,
                  onChanged: (value) {
                    setState(() {
                      gender = value!;
                    });
                  },
                ),

                const Text('Male'),

                Radio<String>(
                  value: 'Female',
                  groupValue: gender,
                  onChanged: (value) {
                    setState(() {
                      gender = value!;
                    });
                  },
                ),

                const Text('Female'),
              ],
            ),

            const SizedBox(height: 15),

            const Text('Department'),

            DropdownButton<String>(
              value: department,
              isExpanded: true,

              items: ['IT', 'SALES', 'Finance'].map((item) {
                return DropdownMenuItem<String>(value: item, child: Text(item));
              }).toList(),

              onChanged: (value) {
                setState(() {
                  department = value!;
                });
              },
            ),

            const SizedBox(height: 25),

            Center(
              child: ElevatedButton(
                onPressed: () {
                  // We will add OutputPage navigation here.
                },
                child: const Text('Display Details'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
