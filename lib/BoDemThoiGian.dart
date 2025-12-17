import 'dart:async';
import 'package:flutter/material.dart';

class RunTime extends StatefulWidget {
  const RunTime({super.key});

  @override
  State<RunTime> createState() => _RunTimeState();
}

class _RunTimeState extends State<RunTime> {
  int _seconds = 0;
  Timer? _timer;

  final TextEditingController _mController = TextEditingController();
  final TextEditingController _sController = TextEditingController();

  void initState() {
  super.initState();
  _mController.text = "00";
  _sController.text = "00";
  }

  void _startTimer() {
    // Lấy thời gian nhập lúc bấm Start
    int m = int.tryParse(_mController.text) ?? 0;
    int s = int.tryParse(_sController.text) ?? 0;

    // Nếu đang chạy thì không reset lại thời gian
    if (_seconds == 0) {
      setState(() {
        _seconds = m * 60 + s;
      });
    }

    if (_seconds <= 0) return;

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_seconds > 0) {
          _seconds--;
        } else {
          timer.cancel();
        }
      });
    });
  }

  void _resetTimer() {
    _timer?.cancel();
    setState(() {
      _seconds = 0;
    });
  }

  String _formatTime(int seconds) {
    int m = seconds ~/ 60;
    int s = seconds % 60;
    return "${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text("Bộ Đếm Thời Gian"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Nhập số giây cần đếm: "),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildTimeInput(_mController, "Phút"),
                const SizedBox(width: 10),
                _buildTimeInput(_sController, "Giây"),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              _formatTime(_seconds),
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 154, 255, 59),
              ),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: _startTimer,
                  icon: const Icon(Icons.play_arrow),
                  label: const Text("Bắt đầu"),
                  style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 182, 187, 182)),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: _resetTimer,
                  icon: const Icon(Icons.restart_alt),
                  label: const Text("Đặt lại"),
                  style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 85, 84, 84)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeInput(TextEditingController c, String hint) {
    return SizedBox(
      width: 70,
      child: TextField(
        controller: c,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        decoration: InputDecoration(
          labelText: hint,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }
}
