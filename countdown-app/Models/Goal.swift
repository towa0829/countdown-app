//
//  Goal.swift
//  countdown-app
//
//  アプリが管理する「目標」を表すモデルです。
//  アプリ全体で目標は常に1つだけですが、「まだ登録されていない」状態を
//  表現するため、このGoal自体ではなくGoalを保持する側(GoalStore)で
//  Goal? (オプショナル)として扱います。

import Foundation

struct Goal: Codable, Equatable {
    var title: String
    var targetDate: Date
    /// 進捗計算などで将来使う可能性があるため保持しておく開始日時
    var startDate: Date
    var subtasks: [Subtask]

    /// 完了タスク数 ÷ 全タスク数。
    /// 値として保存せず、必要なときに毎回計算し直すことで
    /// 「subtasksを更新したのにprogressが古い」という不整合を防いでいます。
    var progress: Double {
        guard !subtasks.isEmpty else { return 0 }
        let doneCount = subtasks.filter { $0.isDone }.count
        return Double(doneCount) / Double(subtasks.count)
    }

    /// 目標日時を過ぎているかどうか。
    func isReached(asOf now: Date = Date()) -> Bool {
        now >= targetDate
    }
}
