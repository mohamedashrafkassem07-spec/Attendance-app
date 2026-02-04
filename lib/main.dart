import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const AttendanceScreen(),
    );
  }
}

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  String status = 'خارج';
  String time = '--:--';

  void _toggle() {
    setState(() {
      if (status == 'خارج') {
        status = 'حاضر';
        time = '${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, '0')}';
      } else {
        status = 'خارج';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('حضوري')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              status == 'حاضر' ? Icons.check_circle : Icons.cancel,
              size: 100,
              color: status == 'حاضر' ? Colors.green : Colors.red,
            ),
            const SizedBox(height: 20),
            Text('الحالة: $status', style: const TextStyle(fontSize: 24)),
            Text('الوقت: $time', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: _toggle,
              style: ElevatedButton.styleFrom(
                backgroundColor: status == 'حاضر' ? Colors.red : Colors.green,
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
              ),
              child: Text(
                status == 'حاضر' ? 'خروج' : 'دخول',
                style: const TextStyle(fontSize: 20, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
