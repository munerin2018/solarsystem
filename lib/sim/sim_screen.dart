// =============================================================
// sim_screen.dart
// 惑星シミュレーション本体（画面・ループ・パラメータUI）。
//   ・太陽の重力で公転する惑星をシミュレート
//   ・再生/停止、速度（時間の進み方）調整、リセット
//   ・各惑星の軌跡を描画
// 計算は logic.dart、描画は solar_painter.dart に分けています。
// =============================================================

import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

import 'logic.dart';
import 'models.dart';
import 'solar_painter.dart';

class SimScreen extends StatefulWidget {
  const SimScreen({super.key});

  @override
  State<SimScreen> createState() => _SimScreenState();
}

class _SimScreenState extends State<SimScreen> {
  final Random _random = Random();
  late final List<Offset> _stars =
      List.generate(80, (_) => Offset(_random.nextDouble(), _random.nextDouble()));

  final List<Body> _bodies = [];
  final List<List<Offset>> _trails = [];

  bool _running = true; // 再生中か
  double _speed = 1.0; // 時間の進み方（倍率）

  Timer? _timer;
  static const int _trailMax = 120; // 軌跡として残す点の数

  @override
  void initState() {
    super.initState();
    _reset();
    _timer = Timer.periodic(const Duration(milliseconds: 16), (_) => _tick());
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  // 惑星を初期配置に戻す（右方向に並べ、円軌道の初速を与える）
  void _reset() {
    _bodies.clear();
    _trails.clear();
    for (final def in planetDefs) {
      final speed = circularOrbitSpeed(Sim.gm, def.distance);
      _bodies.add(Body(
        name: def.name,
        pos: Vec2(def.distance, 0),
        // 円軌道：位置が +x なら速度は +y 方向（反時計回り）
        vel: Vec2(0, speed),
        radius: def.radius,
        color: Color(def.colorValue),
        orbit: def.distance,
      ));
      _trails.add(<Offset>[]);
    }
    setState(() {});
  }

  void _tick() {
    if (!_running) return;

    // 速度倍率に応じて細かく刻んで更新（大きいdtで一気に進めると軌道が崩れるため）
    final steps = (_speed * 3).clamp(1, 12).toInt();
    final dt = 0.016 * _speed / steps;
    for (int s = 0; s < steps; s++) {
      for (final b in _bodies) {
        stepBody(b, dt, Sim.gm);
      }
    }

    // 軌跡を記録
    for (int i = 0; i < _bodies.length; i++) {
      final t = _trails[i];
      t.add(Offset(_bodies[i].pos.x, _bodies[i].pos.y));
      if (t.length > _trailMax) t.removeAt(0);
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF05060F),
      appBar: AppBar(
        title: const Text('ソーラー惑星'),
        backgroundColor: const Color(0xFF1A237E),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: _reset,
            icon: const Icon(Icons.restart_alt),
            tooltip: 'リセット',
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(child: _buildView()),
            _buildControls(),
          ],
        ),
      ),
    );
  }

  Widget _buildView() {
    return AspectRatio(
      aspectRatio: 1,
      child: CustomPaint(
        painter: SolarPainter(
          bodies: _bodies,
          trails: _trails,
          stars: _stars,
        ),
        child: const SizedBox.expand(),
      ),
    );
  }

  Widget _buildControls() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Row(
            children: [
              // 再生/停止ボタン
              ElevatedButton.icon(
                onPressed: () => setState(() => _running = !_running),
                icon: Icon(_running ? Icons.pause : Icons.play_arrow),
                label: Text(_running ? '停止' : '再生'),
              ),
              const SizedBox(width: 16),
              const Text('速さ', style: TextStyle(color: Colors.white)),
              Expanded(
                child: Slider(
                  value: _speed,
                  min: 0.2,
                  max: 4.0,
                  divisions: 38,
                  label: '${_speed.toStringAsFixed(1)}x',
                  onChanged: (v) => setState(() => _speed = v),
                ),
              ),
              SizedBox(
                width: 44,
                child: Text('${_speed.toStringAsFixed(1)}x',
                    style: const TextStyle(color: Colors.white)),
              ),
            ],
          ),
          const Text('太陽の重力で公転する様子をシミュレーションしています',
              style: TextStyle(color: Colors.white54, fontSize: 12)),
        ],
      ),
    );
  }
}
