
import 'package:flutter/material.dart';
import 'package:flutter_application_test/detail/detail.dart';

class DetailPage extends StatelessWidget {
  final ActivityDetail activity;

  const DetailPage({super.key, required this.activity});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('รายละเอียดกิจกรรม'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                activity.imageUrl,
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
                errorBuilder: (c, e, s) => Container(
                  height: 200,
                  color: Colors.grey[300],
                  alignment: Alignment.center,
                  child: const Icon(Icons.image_not_supported, size: 50),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    activity.title,
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 16),
                  Divider(thickness: 1, color: Colors.black,),
                  const SizedBox(height: 16),

                  const Text(
                    'รายละเอียดกิจกรรม',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 0, 0, 0),
                    ),
                  ),
                  const SizedBox(height: 4),
                  
                  Text(
                    activity.description,
                    style: const TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 20),

                  Row(
                    children: [
                      const Icon(Icons.category, size: 20, color: Color.fromARGB(255, 33, 82, 243)),
                      const SizedBox(width: 8),
                      Text(
                        'ประเภท: ${activity.category.label}',
                        style: const TextStyle(fontSize: 15),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  Row(
                    children: [
                      const Icon(Icons.calendar_today, size: 20, color: Color.fromARGB(255, 33, 82, 243)),
                      const SizedBox(width: 8),
                      Text(
                        'วันที่และเวลา: ${activity.dateTime}',
                        style: const TextStyle(fontSize: 15),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  Row(
                    children: [
                      const Icon(Icons.location_on, size: 20, color: Color.fromARGB(255, 33, 82, 243)),
                      const SizedBox(width: 8),
                      Text(
                        'สถานที่: ${activity.location}',
                        style: const TextStyle(fontSize: 15),
                      ),
                    ],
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