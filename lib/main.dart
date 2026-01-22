import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:vibration/vibration.dart';
import 'dart:async';
import 'dart:math';

void main() {
  runApp(const PotholeApp());
}

class PotholeApp extends StatelessWidget {
  const PotholeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pothole Detector',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        useMaterial3: true,
      ),
      home: const PotholeDetectorScreen(),
    );
  }
}

class PotholeDetectorScreen extends StatefulWidget {
  const PotholeDetectorScreen({super.key});

  @override
  State<PotholeDetectorScreen> createState() => _PotholeDetectorScreenState();
}

class _PotholeDetectorScreenState extends State<PotholeDetectorScreen> {
  StreamSubscription<AccelerometerEvent>? _accelerometerSubscription;
  bool _isDetecting = false;
  int _detectionCount = 0;
  double _lastAcceleration = 0.0;
  DateTime? _lastDetectionTime;

  // Конфигурация
  static const double _accelerationThreshold = 2.5; // g-force праг (2.5g)
  static const int _vibrationDuration = 500; // милисекунди
  static const int _cooldownPeriod = 1000; // милисекунди между детекции

  @override
  void initState() {
    super.initState();
    _startDetection();
  }

  void _startDetection() {
    _accelerometerSubscription = accelerometerEventStream().listen(
      (AccelerometerEvent event) {
        _processAccelerometerData(event);
      },
      onError: (error) {
        print('Accelerometer error: $error');
      },
    );
    setState(() {
      _isDetecting = true;
    });
  }

  void _stopDetection() {
    _accelerometerSubscription?.cancel();
    _accelerometerSubscription = null;
    setState(() {
      _isDetecting = false;
    });
  }

  void _processAccelerometerData(AccelerometerEvent event) {
    // Изчисляваме общото ускорение (magnitude)
    final double acceleration = sqrt(
      event.x * event.x + event.y * event.y + event.z * event.z,
    );

    // Конвертираме от m/s² към g-force (1g ≈ 9.81 m/s²)
    final double gForce = acceleration / 9.81;

    // Проверяваме дали ускорението надвишава прага
    if (gForce > _accelerationThreshold) {
      final now = DateTime.now();

      // Проверка за cooldown период (избягваме множествени детекции за кратко време)
      if (_lastDetectionTime == null ||
          now.difference(_lastDetectionTime!).inMilliseconds >
              _cooldownPeriod) {
        _detectPothole(gForce);
        _lastDetectionTime = now;
      }
    }

    setState(() {
      _lastAcceleration = gForce;
    });
  }

  void _detectPothole(double gForce) async {
    setState(() {
      _detectionCount++;
    });

    // Вибрация
    if (await Vibration.hasVibrator() ?? false) {
      Vibration.vibrate(duration: _vibrationDuration);
    }

    // Показваме визуален индикатор
    _showPotholeAlert(gForce);
  }

  void _showPotholeAlert(double gForce) {
    // Показваме snackbar с информация
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'ДУПКА! (${gForce.toStringAsFixed(2)}g)',
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  void dispose() {
    _stopDetection();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pothole Detector'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Главен индикатор
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: _isDetecting ? Colors.green : Colors.grey,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: const Text(
                'ДУПКА!',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 40),

            // Статус
            Text(
              _isDetecting ? 'Детекция активна' : 'Детекция спряна',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 20),

            // Брой детекции
            Text(
              'Детекции: $_detectionCount',
              style: const TextStyle(
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 20),

            // Текущо ускорение
            Text(
              'Текущо ускорение: ${_lastAcceleration.toStringAsFixed(2)}g',
              style: const TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Праг: ${_accelerationThreshold}g',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 40),

            // Бутони за контрол
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _isDetecting ? _stopDetection : _startDetection,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _isDetecting ? Colors.red : Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 15,
                    ),
                  ),
                  child: Text(
                    _isDetecting ? 'Спри' : 'Старт',
                    style: const TextStyle(fontSize: 18),
                  ),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _detectionCount = 0;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 15,
                    ),
                  ),
                  child: const Text(
                    'Нулирай',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
