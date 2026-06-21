//
//  TimeUnitCard.swift
//  countdown-app
//
//  「日」「時間」「分」「秒」それぞれの数字を表示する共通カード。
//  CountdownViewから4回(日/時間/分/秒)呼び出して使う。

import SwiftUI

struct TimeUnitCard: View {
    let value: Int
    let label: String
    /// 秒カードだけ、値が切り替わるたびに小さくアニメさせるためのフラグ
    var animateOnChange: Bool = false

    var body: some View {
        VStack(spacing: 6) {
            Text(String(format: "%02d", value))
                .font(.system(size: 40, weight: .bold, design: .rounded))
                .monospacedDigit()
                .foregroundStyle(Theme.accent)
                .contentTransition(.numericText())
                .animation(animateOnChange ? .spring(response: 0.35, dampingFraction: 0.6) : nil, value: value)
                .minimumScaleFactor(0.8)

            Text(label)
                .font(.system(size: 13, weight: .medium, design: .rounded))
                .foregroundStyle(Theme.textSecondary)
        }
        .frame(width: 74, height: 88)
        .background(
            RoundedRectangle(cornerRadius: Theme.cardCornerRadius)
                .fill(Theme.cardBackground)
                .overlay(
                    RoundedRectangle(cornerRadius: Theme.cardCornerRadius)
                        .stroke(Theme.cardBorder, lineWidth: 1)
                )
                .shadow(color: Theme.accentStrong.opacity(0.08), radius: 6, x: 0, y: 3)
        )
    }
}

#Preview {
    HStack {
        TimeUnitCard(value: 12, label: "日")
        TimeUnitCard(value: 8, label: "時間")
        TimeUnitCard(value: 45, label: "分")
        TimeUnitCard(value: 30, label: "秒", animateOnChange: true)
    }
    .padding()
    .background(Theme.backgroundGradient)
}
