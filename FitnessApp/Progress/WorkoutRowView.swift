//
//  WorkoutRowView.swift
//  FitnessApp
//
//  Created by pranali sanjay shelke on 23/11/26.
//

import SwiftUI

struct WorkoutRowView: View {

    let workout: Workout

    var body: some View {
        HStack(spacing: 12) {

            Image(systemName: "dumbbell.fill")
                .foregroundColor(.orange)
                .frame(width: 40, height: 40)
                .background(Color.orange.opacity(0.1))
                .cornerRadius(10)

            VStack(alignment: .leading, spacing: 5) {
                Text(workout.name)
                    .font(.system(size: 15, weight: .semibold))

                Text("\(workout.date) · \(workout.duration) min")
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
            }

            Spacer()

            Image(systemName: "checkmark")
                .foregroundColor(.orange)
        }
        .padding(12)
        .background(Color.white)
        .cornerRadius(12)
    }
}
