//
//  Theme.swift
//  countdown-app
//
//  画面設計書(screen_design.md §4)のカラーパレットを、
//  アプリ全体で使い回せる定数としてまとめたファイルです。
//  色をここに集約しておくことで、見た目を変えたいときに
//  各Viewを探し回らずこのファイルだけ直せばよくなります。

import SwiftUI

extension Color {
    /// "#fbf3e7" のような16進カラーコードからColorを作るための拡張。
    /// SwiftUI標準にはこの初期化方法が無いため自前で用意しています。
    init(hex: String) {
        let scanner = Scanner(string: hex.trimmingCharacters(in: CharacterSet(charactersIn: "#")))
        var rgb: UInt64 = 0
        scanner.scanHexInt64(&rgb)

        let r = Double((rgb & 0xFF0000) >> 16) / 255
        let g = Double((rgb & 0x00FF00) >> 8) / 255
        let b = Double(rgb & 0x0000FF) / 255

        self.init(red: r, green: g, blue: b)
    }
}

/// アプリ全体の配色。暖色系(ベージュ×テラコッタ)で統一する。
enum Theme {
    /// 背景グラデーションの中心側
    static let backgroundCenter = Color(hex: "#fbf3e7")
    /// 背景グラデーションの外側
    static let backgroundEdge = Color(hex: "#ecdcc4")
    /// メインアクセント(数字・ボタンなど)
    static let accent = Color(hex: "#d97a3f")
    /// アクセント濃いめ(タイトル文字など)
    static let accentStrong = Color(hex: "#c2693c")
    /// 本文の文字色
    static let textPrimary = Color(hex: "#4a3f35")
    /// サブの文字色
    static let textSecondary = Color(hex: "#a08d78")
    /// カードの背景
    static let cardBackground = Color(hex: "#fdf6ea")
    /// カードの枠線
    static let cardBorder = Color(hex: "#f1e6d2")

    /// 画面全体の背景。中心から外側へ広がるやわらかいグラデーション。
    static var backgroundGradient: some ShapeStyle {
        RadialGradient(
            colors: [backgroundCenter, backgroundEdge],
            center: .center,
            startRadius: 0,
            endRadius: 600
        )
    }

    /// カード共通の角丸サイズ
    static let cardCornerRadius: CGFloat = 18
}
