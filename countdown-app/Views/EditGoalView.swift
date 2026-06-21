//
//  EditGoalView.swift
//  countdown-app
//
//  目標の新規登録・編集を兼用するモーダル。
//  保存時のルール(screen_design.md §3より):
//   - タイトルが空欄なら「イベント」という初期値にする
//
//  画面設計書の「日付が未入力なら保存しない」はHTML試作品のテキスト入力欄を
//  前提にしたルール。SwiftUIのDatePickerは常に具体的な日付を表示する(値が
//  「空」になることがない)ため、ここでは適用せず常に選択中の日時で保存する。

import SwiftUI

struct EditGoalView: View {
    @EnvironmentObject private var store: GoalStore
    @Environment(\.dismiss) private var dismiss

    @State private var title: String
    @State private var date: Date

    init(goal: Goal?) {
        _title = State(initialValue: goal?.title ?? "")
        _date = State(initialValue: goal?.targetDate ?? Date())
    }

    var body: some View {
        VStack(spacing: 20) {
            Text("イベントを編集")
                .font(.system(size: 18, weight: .bold, design: .rounded))
                .foregroundStyle(Theme.accentStrong)

            VStack(alignment: .leading, spacing: 6) {
                Text("タイトル")
                    .font(.system(size: 13, weight: .medium, design: .rounded))
                    .foregroundStyle(Theme.textSecondary)
                TextField("イベント", text: $title)
                    .font(.system(size: 15, design: .rounded))
                    .padding(.horizontal, 12)
                    .padding(.vertical, 10)
                    .background(RoundedRectangle(cornerRadius: 12).fill(Theme.backgroundCenter))
            }

            HStack(spacing: 12) {
                DatePicker("日付", selection: $date, displayedComponents: .date)
                    .labelsHidden()

                DatePicker("時刻", selection: $date, displayedComponents: .hourAndMinute)
                    .labelsHidden()
            }

            HStack(spacing: 12) {
                Button("キャンセル") { dismiss() }
                    .font(.system(size: 15, weight: .semibold, design: .rounded))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(RoundedRectangle(cornerRadius: 14).fill(Theme.cardBorder))
                    .foregroundStyle(Theme.textPrimary)

                Button("保存") { save() }
                    .font(.system(size: 15, weight: .semibold, design: .rounded))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(RoundedRectangle(cornerRadius: 14).fill(Theme.accent))
                    .foregroundStyle(.white)
            }
            .buttonStyle(.plain)
        }
        .padding(24)
        .background(
            RoundedRectangle(cornerRadius: Theme.cardCornerRadius)
                .fill(Theme.cardBackground)
        )
        .padding(24)
    }

    private func save() {
        let resolvedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            ? "イベント"
            : title
        store.saveGoal(title: resolvedTitle, targetDate: date)
        dismiss()
    }
}

#Preview {
    EditGoalView(goal: nil)
        .environmentObject(GoalStore())
        .background(Theme.backgroundGradient)
}
