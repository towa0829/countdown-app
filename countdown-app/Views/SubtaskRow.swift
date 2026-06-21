//
//  SubtaskRow.swift
//  countdown-app
//
//  チェックリストの1行。
//  丸ボタン(完了切替) + テキスト(完了時は取り消し線) + ×ボタン(削除)

import SwiftUI

struct SubtaskRow: View {
    let subtask: Subtask
    let onToggle: () -> Void
    let onDelete: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            Button(action: { withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) { onToggle() } }) {
                ZStack {
                    Circle()
                        .fill(subtask.isDone ? Theme.accent : Theme.cardBackground)
                        .overlay(Circle().stroke(Theme.accent, lineWidth: 1.5))
                    if subtask.isDone {
                        Image(systemName: "checkmark")
                            .font(.system(size: 11, weight: .bold))
                            .foregroundStyle(.white)
                    }
                }
                .frame(width: 22, height: 22)
            }
            .buttonStyle(.plain)

            Text(subtask.text)
                .font(.system(size: 15, design: .rounded))
                .foregroundStyle(subtask.isDone ? Theme.textSecondary : Theme.textPrimary)
                .strikethrough(subtask.isDone, color: Theme.textSecondary)

            Spacer()

            Button(action: onDelete) {
                Image(systemName: "xmark")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(Theme.textSecondary)
            }
            .buttonStyle(.plain)
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    VStack {
        SubtaskRow(subtask: Subtask(text: "浴衣を準備する", isDone: true), onToggle: {}, onDelete: {})
        SubtaskRow(subtask: Subtask(text: "うちわを買う"), onToggle: {}, onDelete: {})
    }
    .padding()
    .background(Theme.backgroundGradient)
}
