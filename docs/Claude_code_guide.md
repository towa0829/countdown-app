# その日まで Claude Code 実装ガイド

## 1. このドキュメントについて

このファイルは、Claude Codeに実装を依頼するときに読んでもらうための指示書です。
実装を始める前に、必ず以下の2つのドキュメントも読んでください。

- `requirements.md` — 何を作るか(機能要件・データモデル方針)
- `screen_design.md` — 画面の見た目・状態・配色

## 2. 技術方針

- フレームワーク: SwiftUI
- 対象OS: iOS 17以降を想定(プロジェクト作成時の環境に合わせて調整してOK)
- データ保存: UserDefaults + Codable(SwiftDataは使わない。理由はrequirements.md参照)
- 外部ライブラリ: 使用しない(標準フレームワークのみで完結させる)

## 3. データモデルの方針

- 目標は「0個または1個」(`Goal?`)として扱う。常に1つ存在する前提にしない
- サブタスクは `Goal` の中に配列として持つ
- `Subtask` は `Identifiable`(一覧表示のときに、各要素を区別するための仕組み)と `Codable`(保存のための仕組み)に準拠させる
- 進捗(`progress`)は値として保存せず、必要なときに毎回計算し直す(computed property)

## 4. 実装の進め方(おすすめの順番)

小さく動く状態を積み重ねていくと、途中で迷子になりにくいです。

1. データモデル定義(`Goal`, `Subtask`)
2. 保存・読み込みの仕組み(UserDefaultsへの保存/復元をまとめる、例: `GoalStore` というクラス)
3. メイン画面の「3状態」の出し分け(未登録 / カウント中 / 達成後)を、まず文字だけで表示
4. 1秒ごとに更新するカウントダウン処理
5. 進捗メーター(パーセント + 月の満ち欠け絵文字)
6. チェックリスト(追加・完了切替・削除)
7. 目標の登録・編集モーダル(新規登録と編集を同じ画面で兼用する)
8. 配色・フォントなど見た目の仕上げ(screen_design.mdのカラーパレットを反映)

## 5. フォルダ構成(案)

```
CountdownApp/
├─ Models/
│   ├─ Goal.swift
│   └─ Subtask.swift
├─ Stores/
│   └─ GoalStore.swift        … 保存・読み込みをまとめる
├─ Views/
│   ├─ ContentView.swift       … ルート(3状態の出し分け)
│   ├─ EmptyStateView.swift
│   ├─ CountdownView.swift
│   ├─ TimeUnitCard.swift
│   ├─ ProgressMeterView.swift
│   ├─ SubtaskListView.swift
│   ├─ SubtaskRow.swift
│   └─ EditGoalView.swift      … 新規登録と編集の両方に使う
└─ CountdownAppApp.swift       … アプリのエントリーポイント
```

## 6. やらないこと(対象外)

requirements.mdの「4. 今回は対象外にする機能」を厳守してください。

- 通知機能
- ウィジェット
- テーマ切り替え
- 複数目標の管理

## 7. 進め方についてのお願い

実装は一気に全部出力するのではなく、上記「4. 実装の進め方」の順番で1ステップずつ進めてください。各ステップごとに、書いたコードが何をしているか簡単な説明を添えてもらえると、理解しながら進められるので助かります。
