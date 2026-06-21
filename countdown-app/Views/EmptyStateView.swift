//
//  EmptyStateView.swift
//  countdown-app
//
//  まだ目標が1つも登録されていないときの画面。
//  ボタンを押すと編集モーダル(新規登録兼用)を開く。

import SwiftUI

struct EmptyStateView: View {
    let onRegister: () -> Void

    var body: some View {
        VStack(spacing: 16) {
            Text("🎯")
                .font(.system(size: 48))
            Text("目標を登録してください")
                .font(.system(size: 18, weight: .bold, design: .rounded))
                .foregroundStyle(Theme.textPrimary)

            Button(action: onRegister) {
                Text("目標を登録する")
                    .font(.system(size: 15, weight: .semibold, design: .rounded))
                    .padding(.horizontal, 24)
                    .padding(.vertical, 12)
                    .background(Capsule().fill(Theme.accent))
                    .foregroundStyle(.white)
            }
            .buttonStyle(.plain)
        }
        .padding(32)
    }
}

#Preview {
    EmptyStateView(onRegister: {})
        .background(Theme.backgroundGradient)
}
