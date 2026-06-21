//
//  Subtask.swift
//  countdown-app
//
//  「やることリスト」の1項目を表すモデルです。
//  Identifiable: 一覧表示(ForEach)のときに各項目を区別するための仕組み
//  Codable: UserDefaultsへ保存/復元するための仕組み

import Foundation

struct Subtask: Identifiable, Codable, Equatable {
    let id: UUID
    var text: String
    var isDone: Bool

    init(id: UUID = UUID(), text: String, isDone: Bool = false) {
        self.id = id
        self.text = text
        self.isDone = isDone
    }
}
