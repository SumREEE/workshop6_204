import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:workshop6_204/models/note.dart';
import '../../../screens/add_note/add_note_screen.dart'; // import หน้าสำหรับแก้ไข Note

class ItemNote extends StatelessWidget {
  final Note note;

  const ItemNote({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        // เปิดหน้า AddNoteScreen เพื่อแก้ไข Note และรอผลลัพธ์
        final result = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AddNoteScreen(note: note),
          ),
        );

        // ถ้ามีการแก้ไขข้อมูลแล้ว ต้องรีเฟรชหน้าหลัก
        if (result == true) {
          // เนื่องจาก StatelessWidget ไม่มี setState
          // ให้เรียก setState ใน HomeScreen ผ่าน FutureBuilder เมื่อกลับมา
          (context as Element).markNeedsBuild();
        }
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            // กล่องสีแดงแสดงวัน เดือน ปี
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Text(
                    DateFormat.MMM().format(note.createdAt),
                    style: const TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    DateFormat.d().format(note.createdAt),
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    note.createdAt.year.toString(),
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 15),
            // ส่วน title, description และเวลา
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          note.title,
                          style: Theme.of(context).textTheme.titleMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        DateFormat.Hm().format(note.createdAt),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    note.description,
                    style: const TextStyle(
                      fontWeight: FontWeight.w300,
                      height: 1.5,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
