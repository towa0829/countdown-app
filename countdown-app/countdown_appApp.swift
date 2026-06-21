//
//  countdown_appApp.swift
//  countdown-app
//
//  Created by Takashima Towa on 2026/06/21.
//

import SwiftUI

@main
struct countdown_appApp: App {
    // @StateObjectでアプリ起動中ずっと1つだけ生きるGoalStoreを作り、
    // environmentObjectとして配下の全Viewから参照できるようにする。
    @StateObject private var goalStore = GoalStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(goalStore)
        }
    }
}
