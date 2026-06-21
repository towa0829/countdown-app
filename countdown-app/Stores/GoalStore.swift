//
//  GoalStore.swift
//  countdown-app
//
//  Goalの保存・読み込みをまとめるクラスです。
//  ObservableObjectにすることで、@Published var goal が変わるたびに
//  これを参照している全Viewが自動で再描画されます。
//  Viewからは直接 goal を書き換えず、ここに用意した操作メソッド経由で
//  変更することで、「変更したら必ず保存される」を保証しています。

import Foundation
import Combine

final class GoalStore: ObservableObject {
    @Published var goal: Goal? {
        didSet { save() }
    }

    private let defaults: UserDefaults
    private let storageKey = "goal"

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        self.goal = Self.load(from: defaults, key: storageKey)
    }

    // MARK: - 目標そのものの登録・編集

    /// 新規登録・編集モーダルの保存ボタンから呼ばれる。
    /// 既存のsubtasksは保ったまま、タイトルと日時だけ書き換える。
    func saveGoal(title: String, targetDate: Date) {
        if var current = goal {
            current.title = title
            current.targetDate = targetDate
            goal = current
        } else {
            goal = Goal(title: title, targetDate: targetDate, startDate: Date(), subtasks: [])
        }
    }

    // MARK: - サブタスクの操作

    func addSubtask(text: String) {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty, var current = goal else { return }
        current.subtasks.append(Subtask(text: trimmed))
        goal = current
    }

    func toggleSubtask(_ subtask: Subtask) {
        guard var current = goal,
              let index = current.subtasks.firstIndex(where: { $0.id == subtask.id }) else { return }
        current.subtasks[index].isDone.toggle()
        goal = current
    }

    func deleteSubtask(_ subtask: Subtask) {
        guard var current = goal else { return }
        current.subtasks.removeAll { $0.id == subtask.id }
        goal = current
    }

    // MARK: - 永続化

    private func save() {
        guard let goal else {
            defaults.removeObject(forKey: storageKey)
            return
        }
        if let data = try? JSONEncoder().encode(goal) {
            defaults.set(data, forKey: storageKey)
        }
    }

    private static func load(from defaults: UserDefaults, key: String) -> Goal? {
        guard let data = defaults.data(forKey: key) else { return nil }
        return try? JSONDecoder().decode(Goal.self, from: data)
    }
}
