# タスク管理：ソーラー惑星

## 完了
- [x] データ定義（Vec2・Body・惑星定義・定数）（models.dart）
- [x] 純粋ロジック（重力・円軌道速度・運動更新）（logic.dart）
- [x] 描画（背景・軌道・太陽・惑星・軌跡）（solar_painter.dart）
- [x] シミュレーション進行・再生/停止・速度UI（sim_screen.dart）
- [x] エントリポイント（main.dart）
- [x] 自動テスト（logic_test.dart / widget_test.dart）
- [x] 起動バッチ（run.bat）
- [x] flutter analyze / test / build web 確認

## 今後の拡張候補
- [ ] より精度の高い積分法（リープフロッグ/RK4）
- [ ] 惑星をタップして情報表示
- [ ] 惑星の追加・質量変更などパラメータ編集
- [ ] 衛星（月）や楕円軌道の初期条件
- [ ] ズーム・パン操作
