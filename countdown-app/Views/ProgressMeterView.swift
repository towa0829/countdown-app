//
//  ProgressMeterView.swift
//  countdown-app
//
//  「準備の進みぐあい」を表すブロック。
//  左に月の満ち欠け絵文字、右にパーセント・プログレスバー・ステータス文を出す。

import SwiftUI

struct ProgressMeterView: View {
    let progress: Double
    let doneCount: Int
    let totalCount: Int

    private var percentText: String {
        "\(Int((progress * 100).rounded()))%"
    }

    var body: some View {
        HStack(spacing: 16) {
            // 円形の背景に月の満ち欠け絵文字を載せたヒーロー要素
            ZStack {
                Circle()
                    .fill(Theme.accent.opacity(0.12))
                Text(ProgressPresentation.moonPhase(for: progress))
                    .font(.system(size: 32))
                    .animation(.spring(response: 0.4, dampingFraction: 0.7), value: progress)
            }
            .frame(width: 64, height: 64)

            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text("準備の進みぐあい")
                        .font(.system(size: 13, weight: .semibold, design: .rounded))
                        .foregroundStyle(Theme.textSecondary)
                    Spacer()
                    Text(percentText)
                        .font(.system(size: 15, weight: .bold, design: .rounded))
                        .foregroundStyle(Theme.accentStrong)
                }

                GeometryReader { geometry in
                    ZStack(alignment: .leading) {
                        Capsule()
                            .fill(Theme.cardBorder)
                        Capsule()
                            .fill(Theme.accent)
                            .frame(width: geometry.size.width * progress)
                            .animation(.easeOut(duration: 0.4), value: progress)
                    }
                }
                .frame(height: 8)

                Text(ProgressPresentation.statusText(done: doneCount, total: totalCount))
                    .font(.system(size: 12, weight: .medium, design: .rounded))
                    .foregroundStyle(Theme.textSecondary)
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: Theme.cardCornerRadius)
                .fill(Theme.cardBackground)
                .overlay(
                    RoundedRectangle(cornerRadius: Theme.cardCornerRadius)
                        .stroke(Theme.cardBorder, lineWidth: 1)
                )
        )
    }
}

#Preview {
    VStack(spacing: 12) {
        ProgressMeterView(progress: 0, doneCount: 0, totalCount: 0)
        ProgressMeterView(progress: 0.4, doneCount: 2, totalCount: 5)
        ProgressMeterView(progress: 1, doneCount: 3, totalCount: 3)
    }
    .padding()
    .background(Theme.backgroundGradient)
}
