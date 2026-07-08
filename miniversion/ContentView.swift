//
//  ContentView.swift
//  miniversion
//
//  Created by Vu Cao Nguyen on 9/7/26.
//

import SwiftUI


struct SavingGoal: Identifiable {
    let id = UUID()
    var name: String
    var current: Double
    var totalMoney: Double
}

struct ContentView: View {
    
    @State private var goals: [SavingGoal] = [
        SavingGoal(
            name: "Mua MacBook",
            current: 15000000,
            totalMoney: 40000000
        ),
        SavingGoal(
            name: "Du lịch Đà Lạt",
            current: 3000000,
            totalMoney: 10000000
        ),
        SavingGoal(
            name: "iPhone mới",
            current: 12000000,
            totalMoney: 30000000
        )
    ]
    var body: some View {
        List {
            ForEach(goals) { goal in
                Text(goal.name)
                Text("\(goal.current)")
            }
        }
    }
}

#Preview {
    ContentView()
}
