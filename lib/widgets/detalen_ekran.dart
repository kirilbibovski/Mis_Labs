import 'package:flutter/material.dart';
import '../models/class_exam.dart';
import '../screens/info_za_ispit.dart';


class DetalenEkran extends StatelessWidget{
  final Exam exam;
  const DetalenEkran({super.key, required this.exam});

  @override
  Widget build(BuildContext context){
    bool isPast= exam.dateTime.isBefore(DateTime.now());
    return Card(
      color: isPast ? Colors.grey[300] : Colors.lightBlue[100],
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
      child: ListTile(
        title: Text(
          exam.subjectName,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.calendar_today, size: 16),
                const SizedBox(width: 4),
                Text(
                  '${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year} - '
                      '${exam.dateTime.hour.toString().padLeft(2, '0')}:${exam.dateTime.minute.toString().padLeft(2, '0')}',
                ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.room, size: 16),
                const SizedBox(width: 4),
                Text(exam.rooms.join(', ')),
              ],
            ),
          ],
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 18),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => DetaliZaIspit(exam: exam)),
          );
        },
      ),
    );
  }
}