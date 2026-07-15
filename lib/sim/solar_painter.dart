// =============================================================
// solar_painter.dart
// 太陽系の描画担当（CustomPainter）。
//   ・宇宙の背景＋星
//   ・各惑星の軌道円（薄い円）
//   ・太陽（中心の光る丸）
//   ・惑星と、その軌跡（トレイル）
// ワールド座標（太陽=原点）を画面中心へ平行移動して描きます。
// =============================================================

import 'package:flutter/material.dart';

import 'models.dart';

class SolarPainter extends CustomPainter {
  final List<Body> bodies;
  final List<List<Offset>> trails; // 各惑星の軌跡（ワールド座標）
  final List<Offset> stars; // 背景の星（割合座標 0〜1）

  SolarPainter({
    required this.bodies,
    required this.trails,
    required this.stars,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // 背景
    canvas.drawRect(Offset.zero & size, Paint()..color = const Color(0xFF05060F));
    final starPaint = Paint()..color = Colors.white24;
    for (final s in stars) {
      canvas.drawCircle(
          Offset(s.dx * size.width, s.dy * size.height), 1.0, starPaint);
    }

    // 画面中心を太陽の位置とする
    final center = Offset(size.width / 2, size.height / 2);

    // 軌道円（薄く）
    final orbitPaint = Paint()
      ..color = Colors.white12
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    for (final b in bodies) {
      canvas.drawCircle(center, b.orbit, orbitPaint);
    }

    // 軌跡（トレイル）
    for (int i = 0; i < trails.length; i++) {
      final pts = trails[i];
      if (pts.length < 2) continue;
      final paint = Paint()
        ..color = bodies[i].color.withValues(alpha: 0.5)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5;
      final path = Path()..moveTo(center.dx + pts[0].dx, center.dy + pts[0].dy);
      for (final p in pts.skip(1)) {
        path.lineTo(center.dx + p.dx, center.dy + p.dy);
      }
      canvas.drawPath(path, paint);
    }

    // 太陽（中心の光）
    canvas.drawCircle(center, 16, Paint()..color = const Color(0xFFFFD54F));
    canvas.drawCircle(
      center,
      24,
      Paint()..color = const Color(0xFFFFD54F).withValues(alpha: 0.3),
    );

    // 惑星
    for (final b in bodies) {
      final p = center + Offset(b.pos.x, b.pos.y);
      canvas.drawCircle(p, b.radius, Paint()..color = b.color);
    }
  }

  @override
  bool shouldRepaint(covariant SolarPainter oldDelegate) => true;
}
