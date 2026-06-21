//
//  ContentView.swift
//  countdown-app
//
//  Created by Takashima Towa on 2026/06/21.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var store: GoalStore
    @State private var isEditing = false

    var body: some View {
        ZStack {
            Rectangle()
                .fill(Theme.backgroundGradient)
                .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 20) {
                    headerRow

                    if let goal = store.goal {
                        GoalHeaderView(title: goal.title, targetDate: goal.targetDate)
                        CountdownView(targetDate: goal.targetDate)
                        ProgressMeterView(
                            progress: goal.progress,
                            doneCount: goal.subtasks.filter(\.isDone).count,
                            totalCount: goal.subtasks.count
                        )
                        SubtaskListView(subtasks: goal.subtasks)
                    } else {
                        EmptyStateView(onRegister: { isEditing = true })
                            .padding(.top, 60)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 20)
            }
        }
        .sheet(isPresented: $isEditing) {
            EditGoalView(goal: store.goal)
        }
    }

    /// 左に「●その日まで」のバッジ、右に編集ボタン。
    private var headerRow: some View {
        HStack {
            HStack(spacing: 8) {
                Circle()
                    .fill(Theme.accent)
                    .frame(width: 10, height: 10)
                Text("その日まで")
                    .font(.system(size: 17, weight: .semibold, design: .rounded))
                    .foregroundStyle(Theme.textSecondary)
            }
            Spacer()
            if store.goal != nil {
                Button("編集") { isEditing = true }
                    .font(.system(size: 17, weight: .semibold, design: .rounded))
                    .foregroundStyle(Theme.accentStrong)
            }
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(GoalStore())
}
