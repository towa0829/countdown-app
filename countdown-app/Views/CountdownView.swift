//
//  CountdownView.swift
//  countdown-app
//
//  目標日時までの残り時間を「日・時間・分・秒」のカードで表示する。
//  TimelineViewが1秒ごとに新しい現在時刻を渡してくれるので、
//  毎回そこから残り時間を計算し直すだけで自動更新が実現できる。
//  目標日時を過ぎていたら、カードの代わりに達成メッセージを出す。

import SwiftUI

struct CountdownView: View {
    let targetDate: Date

    var body: some View {
        TimelineView(.periodic(from: .now, by: 1)) { context in
            let remaining = targetDate.timeIntervalSince(context.date)

            if remaining <= 0 {
                AchievedMessageView()
            } else {
                let components = Self.breakDown(remaining)
                HStack(spacing: 10) {
                    TimeUnitCard(value: components.days, label: "日")
                    colon
                    TimeUnitCard(value: components.hours, label: "時間")
                    colon
                    TimeUnitCard(value: components.minutes, label: "分")
                    colon
                    TimeUnitCard(value: components.seconds, label: "秒", animateOnChange: true)
                }
            }
        }
    }

    private var colon: some View {
        Text(":")
            .font(.system(size: 24, weight: .bold, design: .rounded))
            .foregroundStyle(Theme.textSecondary.opacity(0.6))
    }

    /// 残り秒数を 日/時間/分/秒 に分解する。
    private static func breakDown(_ remaining: TimeInterval) -> (days: Int, hours: Int, minutes: Int, seconds: Int) {
        let total = Int(remaining)
        let days = total / 86_400
        let hours = (total % 86_400) / 3_600
        let minutes = (total % 3_600) / 60
        let seconds = total % 60
        return (days, hours, minutes, seconds)
    }
}

/// 目標日時に到達した後に表示する達成メッセージ。
private struct AchievedMessageView: View {
    var body: some View {
        VStack(spacing: 8) {
            Text("🎉")
                .font(.system(size: 40))
            Text("目標達成!")
                .font(.system(size: 22, weight: .bold, design: .rounded))
                .foregroundStyle(Theme.accentStrong)
            Text("おつかれさまでした")
                .font(.system(size: 14, weight: .medium, design: .rounded))
                .foregroundStyle(Theme.textSecondary)
        }
        .padding(.vertical, 12)
        .transition(.opacity.combined(with: .scale(scale: 0.95)))
    }
}

#Preview("カウント中") {
    CountdownView(targetDate: Date().addingTimeInterval(86_400 * 3 + 3_700))
        .padding()
        .background(Theme.backgroundGradient)
}

#Preview("達成後") {
    CountdownView(targetDate: Date().addingTimeInterval(-10))
        .padding()
        .background(Theme.backgroundGradient)
}
