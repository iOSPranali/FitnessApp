//
//  RecentWorkoutList.swift
//  FitnessApp
//
//  Created by pranali sanjay shelke on 23/11/26.
//
import SwiftUI

struct RecentWorkoutsView: View {

    let workouts: [Workout] = [
        Workout(name: "Core essentials", duration: 20, date: "Today"),
        Workout(name: "Lower body strength", duration: 35, date: "Yesterday"),
        Workout(name: "Morning yoga", duration: 30, date: "Monday")
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {

            Text("Recent Workouts")
                .font(.headline)

            LazyVStack(spacing: 8) {
                ForEach(workouts) { workout in
                    WorkoutRowView(workout: workout)
                }
            }
        }
    }
}
