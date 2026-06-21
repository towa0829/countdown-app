//
//  SubtaskListView.swift
//  countdown-app
//
//  チェックリスト全体。ヘッダー(件数表示) + 一覧 + 追加欄。
//  Viewからはstoreの操作メソッドを呼ぶだけで、保存まで自動で行われる。

import SwiftUI

struct SubtaskListView: View {
    @EnvironmentObject private var store: GoalStore
    let subtasks: [Subtask]

    @State private var newTaskText: String = ""

    private var doneCount: Int { subtasks.filter(\.isDone).count }

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text("チェックリスト")
                    .font(.system(size: 15, weight: .bold, design: .rounded))
                    .foregroundStyle(Theme.textPrimary)
                Spacer()
                Text("\(doneCount) / \(subtasks.count) 完了")
                    .font(.system(size: 13, weight: .medium, design: .rounded))
                    .foregroundStyle(Theme.textSecondary)
            }
            .padding(.bottom, 4)

            ForEach(subtasks) { subtask in
                SubtaskRow(
                    subtask: subtask,
                    onToggle: { store.toggleSubtask(subtask) },
                    onDelete: { withAnimation { store.deleteSubtask(subtask) } }
                )
                if subtask.id != subtasks.last?.id {
                    Divider().overlay(Theme.cardBorder)
                }
            }

            HStack(spacing: 8) {
                TextField("やることを追加", text: $newTaskText)
                    .font(.system(size: 14, design: .rounded))
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Theme.backgroundCenter)
                    )
                    .onSubmit(addTask)

                Button("追加", action: addTask)
                    .font(.system(size: 14, weight: .semibold, design: .rounded))
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(RoundedRectangle(cornerRadius: 12).fill(Theme.accent))
                    .foregroundStyle(.white)
            }
            .padding(.top, 8)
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

    private func addTask() {
        guard !newTaskText.trimmingCharacters(in: .whitespaces).isEmpty else { return }
        withAnimation {
            store.addSubtask(text: newTaskText)
        }
        newTaskText = ""
    }
}

#Preview {
    SubtaskListView(subtasks: [
        Subtask(text: "浴衣を準備する", isDone: true),
        Subtask(text: "うちわを買う"),
    ])
    .environmentObject(GoalStore())
    .padding()
    .background(Theme.backgroundGradient)
}
