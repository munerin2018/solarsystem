// ロジック（logic.dart）の自動テストです。

import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:solarsystem/sim/logic.dart';
import 'package:solarsystem/sim/models.dart';

void main() {
  group('重力加速度', () {
    test('太陽（原点）の方向へ向く', () {
      // +x にいる惑星 → 加速度は -x 方向（中心へ）
      final a = gravityAccel(Vec2(100, 0), 9000);
      expect(a.x < 0, isTrue);
      expect(a.y, closeTo(0, 1e-9));
    });

    test('遠いほど弱い（逆2乗）', () {
      final near = gravityAccel(Vec2(100, 0), 9000).x.abs();
      final far = gravityAccel(Vec2(200, 0), 9000).x.abs();
      // 距離2倍で加速度は1/4
      expect(far, closeTo(near / 4, near / 4 * 0.01));
    });

    test('原点では0', () {
      final a = gravityAccel(Vec2(0, 0), 9000);
      expect(a.x, 0);
      expect(a.y, 0);
    });
  });

  group('円軌道速度', () {
    test('v = sqrt(GM/r)', () {
      expect(circularOrbitSpeed(9000, 100), closeTo(sqrt(90), 1e-9));
    });
    test('r=0は0', () {
      expect(circularOrbitSpeed(9000, 0), 0);
    });
  });

  group('運動の更新', () {
    test('円軌道の初速なら半径がほぼ保たれる', () {
      final r0 = 100.0;
      final v = circularOrbitSpeed(9000, r0);
      final body = Body(
        name: 'test',
        pos: Vec2(r0, 0),
        vel: Vec2(0, v),
        radius: 5,
        color: const Color(0xFFFFFFFF),
        orbit: r0,
      );
      // 細かいdtで多数ステップ進める
      for (int i = 0; i < 2000; i++) {
        stepBody(body, 0.01, 9000);
      }
      final r = distanceFromSun(body.pos);
      // おおむね初期半径の±15%以内に収まる（オイラー法の誤差を許容）
      expect((r - r0).abs() < r0 * 0.15, isTrue);
    });
  });
}
