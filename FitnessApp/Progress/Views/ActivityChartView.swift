//
//  ActivityChartView.swift
//  FitnessApp
//
//  Created by pranali sanjay shelke on 22/11/26.
//

import SwiftUI
import Charts

struct ActivityData: Identifiable {
    let id = UUID()
    let label: String
    let minutes: Int
}

struct ActivityChartView: View {
    
    let selectedPeriod: String
    
    var chartData: [ActivityData] {
        switch selectedPeriod {
        case "Week":
            return [
                ActivityData(label: "Mon", minutes: 35),
                ActivityData(label: "Tue", minutes: 32),
                ActivityData(label: "Wed", minutes: 0),
                ActivityData(label: "Thu", minutes: 0),
                ActivityData(label: "Fri", minutes: 0),
                ActivityData(label: "Sat", minutes: 0),
                ActivityData(label: "Sun", minutes: 0)
            ]
            
        default:
            return []
        }
    }
    
    var body: some View {
        
        VStack(alignment: .leading, spacing: 15) {
            HStack{
                VStack(alignment: .leading){
                    Text("A Week in motion")
                        .font(.headline)
                    Text("Active mins")
                        .foregroundColor(.gray)
                }
                .frame(maxWidth: .infinity,alignment: .leading)
                Spacer()
                
                Text("67 / 150")
                
            }
            
            Chart(chartData) { item in
                BarMark(
                    x: .value("Period", item.label),
                    y: .value("Mins", item.minutes)
                )
                .foregroundStyle(.orange)
                .clipShape(RoundedRectangle(cornerRadius: 5))
            }
            .chartYScale(domain: 0...40)
            .chartYAxis {
                AxisMarks(
                    position: .leading,
                    values: [0, 20, 40]
                ) { _ in
                    AxisGridLine()
                        .foregroundStyle(Color.gray.opacity(0.2))
                    
                    AxisValueLabel()
                        .foregroundStyle(Color.gray)
                }
            }
            .chartXAxis {
                AxisMarks(position: .bottom) { _ in
                    AxisValueLabel()
                }
            } .frame(height: 110)
            
            VStack{
                Text("Keep moving.You're 45 % of the way there.")
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
            }
           
        }
        .padding(18)
        .background(Color.gray.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }
}

// MARK: - Activity Streak View

struct ActivityStreakView: View {

    let streakCount = 5

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {

            HStack(spacing: 10) {
                Image(systemName: "bolt.fill")
                    .foregroundColor(.orange)

                Text("\(streakCount)-day activity streak")
                    .font(.system(size: 17, weight: .semibold))
            }

            Text("A little effort. A lot of momentum.")
                .font(.system(size: 13))
                .foregroundColor(.gray)

            HStack(spacing: 8) {
                ForEach(0..<streakCount, id: \.self) { _ in
                    Image(systemName: "checkmark")
                        .font(.system(size: 10, weight: .bold))
                        .foregroundColor(.white)
                        .frame(width: 22, height: 22)
                        .background(Color.black)
                        .clipShape(Circle())
                }

                Spacer()

                Text("Nov 13–17")
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
            }
        }
        .padding(18)
        .background(Color(red: 0.90, green: 0.93, blue: 0.85))
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }
}
