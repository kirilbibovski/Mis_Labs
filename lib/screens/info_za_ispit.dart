import 'package:flutter/material.dart';
import '../models/class_exam.dart';

class DetaliZaIspit extends StatelessWidget{

  final Exam exam;
  const DetaliZaIspit({super.key, required this.exam});


  String timeUntilExam(){
    final now=DateTime.now();
    final diff=exam.dateTime.difference(now);
    if (diff.isNegative) return 'Испитот е веќе одржан!';
    final days=diff.inDays;
    final hours=diff.inHours % 24;
    return 'Преостануваат уште $days дена, $hours часа!';
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text(exam.subjectName)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  exam.subjectName,
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Icon(Icons.calendar_today),
                    const SizedBox(width: 8),
                    Text(
                      '${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year} '
                          'во ${exam.dateTime.hour}:${exam.dateTime.minute.toString().padLeft(2, '0')}',
                      style: const TextStyle(fontSize: 16),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Icon(Icons.room),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        exam.rooms.join(', '),
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Text(
                  timeUntilExam(),
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: Colors.blue),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}