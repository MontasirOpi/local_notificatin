import 'package:flutter/material.dart';
import 'package:local_notificatin/main.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final NotificationService notificationService;

  @override
  void initState() {
    super.initState();
    notificationService = NotificationService();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Local Notification Demo")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                notificationService.showNotification(
                  id: 0,
                  title: "Hello!",
                  body: "This is an instant notification",
                );
              },
              child: const Text("Show Instant Notification"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final scheduledTime = DateTime.now().add(
                  const Duration(seconds: 5),
                );
                notificationService.scheduleNotification(
                  id: 1,
                  title: "Reminder!",
                  body: "This is a scheduled notification (5 sec later)",
                  scheduledTime: scheduledTime,
                );
              },
              child: const Text("Schedule Notification (5 sec)"),
            ),
          ],
        ),
      ),
    );
  }
}
