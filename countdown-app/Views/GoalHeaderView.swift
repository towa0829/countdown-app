//
//  GoalHeaderView.swift
//  countdown-app
//
//  目標タイトルと「◯◯まで」の日時ラベルを表示する。

import SwiftUI

struct GoalHeaderView: View {
    let title: String
    let targetDate: Date

    private static let formatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ja_JP")
        formatter.dateFormat = "yyyy年M月d日(E) HH:mm"
        return formatter
    }()

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.system(size: 32, weight: .bold, design: .rounded))
                .foregroundStyle(Theme.accentStrong)
            Text("\(Self.formatter.string(from: targetDate)) まで")
                .font(.system(size: 17, weight: .medium, design: .rounded))
                .foregroundStyle(Theme.textSecondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 5)
    }
}

#Preview {
    GoalHeaderView(title: "夏の花火大会", targetDate: Date().addingTimeInterval(86_400 * 86))
        .padding()
        .background(Theme.backgroundGradient)
}
