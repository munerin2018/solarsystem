// =============================================================
// logic.dart
// 惑星シミュレーションの計算部分（純粋なロジック）。
//   ・太陽の重力による加速度
//   ・円軌道を保つための初速度
//   ・1ステップぶんの運動更新（オイラー法）
// Flutter に依存しないので、test/logic_test.dart で検証できます。
//
// 太陽は原点(0,0)に固定しているものとして計算します。
// =============================================================

import 'dart:math';

import 'models.dart';

// 太陽（原点）からの重力で生じる加速度を返す。
//   a = -GM * pos / |pos|^3   （太陽の方向へ引かれる）
Vec2 gravityAccel(Vec2 pos, double gm) {
  final r = sqrt(pos.x * pos.x + pos.y * pos.y);
  if (r == 0) return Vec2(0, 0); // 原点では計算できないので0
  final factor = -gm / (r * r * r);
  return Vec2(pos.x * factor, pos.y * factor);
}

// 距離 r の円軌道を保つための速さ： v = sqrt(GM / r)
double circularOrbitSpeed(double gm, double r) {
  if (r <= 0) return 0;
  return sqrt(gm / r);
}

// 1ステップぶん運動を進める（準陰的オイラー法：先に速度、次に位置）。
// body を直接書き換える。
void stepBody(Body body, double dt, double gm) {
  final a = gravityAccel(body.pos, gm);
  // 速度を更新
  body.vel.x += a.x * dt;
  body.vel.y += a.y * dt;
  // 位置を更新
  body.pos.x += body.vel.x * dt;
  body.pos.y += body.vel.y * dt;
}

// 中心からの距離。
double distanceFromSun(Vec2 pos) => sqrt(pos.x * pos.x + pos.y * pos.y);
