//
//  Workout.swift
//  FitnessApp
//
//  Created by pranali sanjay shelke on 23/11/26.
//
import SwiftUI

struct Workout: Identifiable {
    let id = UUID()
    let name: String
    let duration: Int
    let date: String
}
