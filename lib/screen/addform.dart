import 'package:flutter/material.dart';
import 'package:flutter_application_test/detail/detail.dart';

class AddItemPage extends StatefulWidget {
  const AddItemPage({super.key});

  @override
  State<AddItemPage> createState() => _AddItemPageState();
}

class _AddItemPageState extends State<AddItemPage> {
  final _formKey = GlobalKey<FormState>();

  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _imageUrlCtrl = TextEditingController(
    text: '',
  );
  final _locationCtrl = TextEditingController();
  Category? _category; 

  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      helpText: 'เลือกวันที่',
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
      helpText: 'เลือกเวลา',
    );
    if (picked != null) setState(() => _selectedTime = picked);
  }

  String _formatDateTime() {
    final months = [
      'มกราคม',
      'กุมภาพันธ์',
      'มีนาคม',
      'เมษายน',
      'พฤษภาคม',
      'มิถุนายน',
      'กรกฎาคม',
      'สิงหาคม',
      'กันยายน',
      'ตุลาคม',
      'พฤศจิกายน',
      'ธันวาคม',
    ];
    final d = _selectedDate.day;
    final m = months[_selectedDate.month - 1];
    final beYear = _selectedDate.year + 543;
    final h = _selectedTime.hour.toString().padLeft(2, '0');
    final min = _selectedTime.minute.toString().padLeft(2, '0');
    return '$d $m $beYear, $h:$min น.';
  }

  void _save() {
    if (_formKey.currentState?.validate() != true) return;

    final activity = ActivityDetail(
      imageUrl: _imageUrlCtrl.text.trim(),
      title: _titleCtrl.text.trim(),
      description: _descCtrl.text.trim(),
      dateTime: _formatDateTime(),
      location: _locationCtrl.text.trim(),
      category: _category!,
    );
    Navigator.pop(context, activity);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เพิ่มกิจกรรม')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleCtrl,
                decoration: _input('ชื่อกิจกรรม', Icons.title),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'กรอกชื่อกิจกรรม' : null,
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _descCtrl,
                decoration: _input('รายละเอียด', Icons.description),
                maxLines: 3,
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'กรอกรายละเอียด' : null,
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _imageUrlCtrl,
                decoration: _input('URL รูปภาพ', Icons.image),
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _locationCtrl,
                decoration: _input('สถานที่', Icons.location_on),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'กรอกสถานที่' : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<Category>(
                value: _category,
                decoration: _input('ประเภทกิจกรรม', Icons.category),
                items: Category.values
                    .where((c) => c != Category.al)
                    .map((c) => DropdownMenuItem(
                          value: c,
                          child: Row(
                            children: [
                              Icon(c.icon, size: 20, color: Colors.blueGrey),
                              const SizedBox(width: 8),
                              Text(c.label),
                            ],
                          ),
                        ))
                    .toList(),
                onChanged: (v) => setState(() => _category = v),
                validator: (v) => v == null ? 'กรุณาเลือกประเภทกิจกรรม' : null,
                ),
              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _pickDate,
                      icon: const Icon(Icons.date_range),
                      label: Text(
                        'วันที่: ${_selectedDate.day} / ${_selectedDate.month} / ${_selectedDate.year + 543}',
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _pickTime,
                      icon: const Icon(Icons.access_time),
                      label: Text('เวลา: ${_selectedTime.format(context)}'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: _save,
                  child: const Text('บันทึกกิจกรรม'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _input(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    );
  }
}
