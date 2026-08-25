import 'dart:async';

import 'package:flutter/material.dart';

import '../data/app_data.dart';

class TimeTrackerScreen extends StatefulWidget {
  const TimeTrackerScreen({super.key});

  @override
  State<TimeTrackerScreen> createState() => _TimeTrackerScreenState();
}

class _TimeTrackerScreenState extends State<TimeTrackerScreen> {
  int seconds = 0;

  Timer? timer;

  bool running = false;

  void _toggleTimer() {
    if (running) {
      timer?.cancel();
    } else {
      timer = Timer.periodic(
        const Duration(seconds: 1),
        (_) {
          setState(() {
            seconds++;
            secondsTrackedToday++;
          });
        },
      );
    }

    setState(() {
      running = !running;
    });
  }

  String get _formattedTime {
    final hours = seconds ~/ 3600;

    final minutes = (seconds % 3600) ~/ 60;

    final remainingSeconds = seconds % 60;

    return '${hours.toString().padLeft(2, '0')}:'
        '${minutes.toString().padLeft(2, '0')}:'
        '${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    timer?.cancel();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Time Tracker'),
      ),

      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.timer,
              size: 70,
            ),

            const SizedBox(height: 20),

            Text(
              _formattedTime,
              style: const TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 24),

            ElevatedButton.icon(
              onPressed: _toggleTimer,
              icon: Icon(
                running ? Icons.pause : Icons.play_arrow,
              ),
              label: Text(
                running ? 'Pause' : 'Start',
              ),
            ),

            const SizedBox(height: 16),

            Text(
              running
                  ? 'Time tracking is running'
                  : 'Time tracking is paused',
              style: const TextStyle(
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}