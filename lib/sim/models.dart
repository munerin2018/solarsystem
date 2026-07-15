// =============================================================
// models.dart
// 惑星シミュレーションのデータと固定値。
//   ・重力や軌道速度の計算 は logic.dart
//   ・画面（再生/停止・速度UI）は sim_screen.dart
//   ・描画は solar_painter.dart
// に分けています。
//
// 座標は太陽を原点(0,0)とした「ワールド座標」。画面中心へ平行移動して描きます。
// =============================================================

import 'dart:ui';

// 2次元ベクトル（位置・速度に使う簡単な値）。
class Vec2 {
  double x;
  double y;
  Vec2(this.x, this.y);
}

// 物理定数など
class Sim {
  // 重力定数×太陽質量（G×M）をまとめた係数。
  // 大きいほど引力が強く、公転が速くなる。
  static const double gm = 9000;
}

// 惑星（または太陽）。
//   name   … 名前
//   pos    … 位置（太陽中心からの座標）
//   vel    … 速度
//   radius … 見た目の半径
//   color  … 表示色
//   orbit  … 初期の公転半径（軌道円の描画に使う）
class Body {
  final String name;
  Vec2 pos;
  Vec2 vel;
  final double radius;
  final Color color;
  final double orbit;

  Body({
    required this.name,
    required this.pos,
    required this.vel,
    required this.radius,
    required this.color,
    required this.orbit,
  });
}

// 惑星の定義（距離・見た目）。実際の縮尺ではなく観察しやすい値。
class PlanetDef {
  final String name;
  final double distance; // 太陽からの距離
  final double radius; // 見た目の半径
  final int colorValue; // 色
  const PlanetDef(this.name, this.distance, this.radius, this.colorValue);
}

const List<PlanetDef> planetDefs = [
  PlanetDef('水星', 55, 3, 0xFFB0BEC5),
  PlanetDef('金星', 80, 5, 0xFFFFCC80),
  PlanetDef('地球', 110, 6, 0xFF42A5F5),
  PlanetDef('火星', 145, 5, 0xFFEF5350),
  PlanetDef('木星', 195, 11, 0xFFD7A86E),
  PlanetDef('土星', 245, 9, 0xFFE0C68A),
];
