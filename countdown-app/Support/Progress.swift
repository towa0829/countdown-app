//
//  Progress.swift
//  countdown-app
//
//  進捗(%)から「月の満ち欠け絵文字」とステータス文を作るロジックを
//  一箇所に集約したファイルです。ProgressMeterViewなど複数のViewから
//  使われる可能性があるため、ここに置いて重複を避けています。

import Foundation

enum ProgressPresentation {
    /// 0%に近いほど🌑、100%に近いほど🌕になるように、5段階で割り当てる。
    static func moonPhase(for progress: Double) -> String {
        let phases = ["🌑", "🌒", "🌓", "🌔", "🌕"]
        let clamped = min(max(progress, 0), 1)
        // 0...1 を 5段階のインデックス(0...4)に割り振る
        let index = Int(clamped * Double(phases.count - 1) + 0.5)
        return phases[index]
    }

    /// チェックリストの完了状況に応じたステータス文。
    static func statusText(done: Int, total: Int) -> String {
        if total == 0 {
            return "項目を追加してね"
        } else if done == total {
            return "準備かんりょう!"
        } else {
            return "あと\(total - done)項目"
        }
    }
}
