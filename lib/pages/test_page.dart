import 'dart:math';
import 'package:flutter/material.dart';
import '../models/test_result.dart';

class TestPage extends StatefulWidget {
  final Function(TestResult) onTestComplete;

  const TestPage({Key? key, required this.onTestComplete}) : super(key: key);

  @override
  State<TestPage> createState() => _TestPageState();
}

class _TestPageState extends State<TestPage>
    with SingleTickerProviderStateMixin {
  bool _testing = false;
  double _progress = 0;
  TestResult? _result;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _startTest() async {
    setState(() {
      _testing = true;
      _progress = 0;
      _result = null;
    });

    final random = Random();
    for (int i = 0; i <= 100; i += 2) {
      await Future.delayed(const Duration(milliseconds: 50));
      if (mounted) {
        setState(() => _progress = i / 100);
      }
    }

    final result = TestResult(
      download: random.nextDouble() * 100 + 20,
      upload: random.nextDouble() * 50 + 10,
      ping: random.nextInt(50) + 10,
      dateTime: DateTime.now(),
    );

    if (mounted) {
      setState(() {
        _result = result;
        _testing = false;
      });
      widget.onTestComplete(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0F172A), Color(0xFF7C3AED), Color(0xFF0F172A)],
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white.withOpacity(0.2)),
                ),
                child: const Center(
                  child: Text(
                    'Speed Test',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),

              Container(
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.white.withOpacity(0.2)),
                ),
                child: Column(
                  children: [
                    if (_result != null && !_testing)
                      Column(
                        children: [
                          Text(
                            _result!.download.toStringAsFixed(2),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 64,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Text(
                            'Mbps',
                            style: TextStyle(
                              color: Colors.purpleAccent,
                              fontSize: 20,
                            ),
                          ),
                          const SizedBox(height: 24),
                        ],
                      ),

                    SizedBox(
                      width: 200,
                      height: 200,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          CircularProgressIndicator(
                            value: _progress,
                            strokeWidth: 8,
                            backgroundColor: Colors.white.withOpacity(0.1),
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              Colors.purpleAccent,
                            ),
                          ),
                          InkWell(
                            onTap: _testing ? null : _startTest,
                            borderRadius: BorderRadius.circular(100),
                            child: Container(
                              width: 140,
                              height: 140,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [Colors.purple, Colors.pink],
                                ),
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.purple.withOpacity(0.5),
                                    blurRadius: 20,
                                    spreadRadius: 2,
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Text(
                                  _testing
                                      ? '${(_progress * 100).toInt()}%'
                                      : _result != null
                                      ? 'TEST LAGI'
                                      : 'START TEST',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              if (_result != null)
                Row(
                  children: [
                    _resultCard(
                      Icons.download,
                      _result!.download.toStringAsFixed(2),
                      'Mbps',
                      Colors.green,
                    ),
                    _resultCard(
                      Icons.upload,
                      _result!.upload.toStringAsFixed(2),
                      'Mbps',
                      Colors.blue,
                    ),
                    _resultCard(
                      Icons.speed,
                      _result!.ping.toString(),
                      'ms',
                      Colors.yellow,
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _resultCard(IconData icon, String value, String unit, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(unit, style: TextStyle(color: Colors.grey[400], fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
