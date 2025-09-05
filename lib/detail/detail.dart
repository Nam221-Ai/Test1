import 'package:flutter/material.dart';

enum Category {
  al(label: 'ทั้งหมด', icon: Icons.grid_view_rounded),
  ac(label: 'วิชาการ', icon: Icons.school),
  sp(label: 'กีฬา', icon: Icons.sports_soccer),
  re(label: 'จิตอาสา', icon: Icons.volunteer_activism),
  so(label: 'สังคม', icon: Icons.people);

  const Category({required this.label, required this.icon});
  final String label;
  final IconData icon;
}

class ActivityDetail {
  final String imageUrl;
  final String title;
  final String description;
  final String dateTime;
  final String location;
  final Category category; 

  ActivityDetail({
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.dateTime,
    required this.location,
    required this.category,
  });
}

final List<ActivityDetail> activityList = [
  ActivityDetail(
    imageUrl: 'https://picsum.photos/400/200?random=1',
    title: 'สัมมนา AI เพื่อการศึกษา',
    description: 'เรียนรู้การประยุกต์ใช้ AI ในการพัฒนาการเรียนการสอน',
    dateTime: '20 กรกฎาคม 2567, 09:00 น.',
    location: 'ห้องประชุมใหญ่ RMUTR',
    category: Category.ac,
  ),
  ActivityDetail(
    imageUrl: 'https://picsum.photos/400/200?random=2',
    title: 'เชื่อมความสัมพันธ์',
    description: 'กิจกรรมสร้างความสัมพันธ์ระหว่างนักศึกษา',
    dateTime: '25 กรกฎาคม 2567, 13:00 น.',
    location: 'ลานกิจกรรมกลางแจ้ง',
    category: Category.sp,
  ),
];