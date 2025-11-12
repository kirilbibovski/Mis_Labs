import 'package:flutter/material.dart';
import '../models/class_exam.dart';
import '../widgets/detalen_ekran.dart';

class ListaNaIspiti extends StatelessWidget{

  const ListaNaIspiti({super.key});

  List<Exam> getExams(){
    return [
      Exam(subjectName:'Мобилни информациски системи', dateTime: DateTime(2025, 12, 15, 12, 30), rooms: ['Лаб. 215']),
      Exam(subjectName:'Структурно програмирање', dateTime: DateTime(2023, 1, 15, 9, 0), rooms: ['Лаб. 138']),
      Exam(subjectName:'Калкулус', dateTime: DateTime(2022, 1, 12, 12, 0), rooms: ['Барака 2.2']),
      // Exam(subjectName:'Компјутерски мрежи', dateTime: DateTime(2023, 1, 15, 10, 0), rooms: ['Лаб. 215']),
      Exam(subjectName:'Оперативни системи', dateTime: DateTime(2025, 12, 3, 8, 30), rooms: ['Лаб. 117']),
      Exam(subjectName:'Бази на податоци', dateTime: DateTime(2025, 11, 19, 11, 0), rooms: ['Лаб. 13']),
      // Exam(subjectName:'Објектно ориентирано програмирање', dateTime: DateTime(2024, 2, 5, 9, 0), rooms: ['Лаб. 200аб']),
      Exam(subjectName:'Основи на теорија на информации', dateTime: DateTime(2025, 11, 24, 13, 0), rooms: ['Амф МФ']),
      Exam(subjectName:'Мрежна безбедност', dateTime: DateTime(2024, 1, 27, 9, 30), rooms: ['Online']),
      Exam(subjectName:'Дистрибуирани системи', dateTime: DateTime(2025, 11, 23, 10, 0), rooms: ['Лаб. 13']),
      Exam(subjectName:'Дискретна математика', dateTime: DateTime(2024, 1, 30, 10, 0), rooms: ['Лаб 215']),
      Exam(subjectName:'Алгоритми и податочни структури', dateTime: DateTime(2025, 1, 29, 14, 0), rooms: ['Лаб. 3']),
      Exam(subjectName:'Информациска безбедност', dateTime: DateTime(2025, 12, 5, 9, 0), rooms: ['Лаб. 12']),
      // Exam(subjectName:'Администрација на мрежи', dateTime: DateTime(2025, 8, 17, 12, 30), rooms: ['Лаб. 215']),
    ]..sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }



  @override
  Widget build(BuildContext context){
    final exams=getExams();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Распоред за испити - 222020'),
      ),
      body: ListView.builder(
        itemCount: exams.length,
        itemBuilder: (context, index) {
          return DetalenEkran(exam: exams[index]);
        },
      ),
      bottomNavigationBar: Container(
        color: Colors.blue,
        padding: const EdgeInsets.all(12),
        child: Text(
          'Вкупен број на испити: ${exams.length}',
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white, fontSize: 16),
        ),
      ),
    );
  }
}