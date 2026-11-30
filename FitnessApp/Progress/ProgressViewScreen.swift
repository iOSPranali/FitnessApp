//
//  ProgressViewScreen.swift
//  FitnessApp
//
//  Created by pranali sanjay shelke on 20/11/26.
//

import SwiftUI

struct ProgressViewScreen: View {
    @State private var selectedPeriod = "Week"
    let periods = ["Week", "Month", "Year"]
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack{
                VStack(alignment: .leading){
                    Text("SMALL STEPS , REAL CHANGE")
                        .foregroundColor(.gray)
                    Text("Look how far.")
                        .font(.system(size: 25))
                        .fontWeight(.bold)
                        .padding(5)
                    
                    
                } .frame(maxWidth: .infinity, alignment: .leading)
                
                VStack(spacing: 20) {
                    
                    Picker("Select Period", selection: $selectedPeriod) {
                        ForEach(periods, id: \.self) { period in
                            Text(period)
                                .tag(period)
                        }
                    }
                    .pickerStyle(.segmented)
                    
                }
                .padding(.top, 5)
                VStack(alignment: .leading){
                    Text("Nov 16-22,2026")
                        .foregroundColor(.gray)
                    
                    HStack(spacing: 30){
                        VStack(spacing: 10){
                            Text("2")
                                .font(.system(size: 25))
                            Text("Workouts")
                                .font(.system(size: 15))
                                .foregroundColor(.gray)
                        }
                        VStack(spacing: 10){
                            Text("67")
                                .font(.system(size: 25))
                            Text("Active min")
                                .font(.system(size: 15))
                                .foregroundColor(.gray)
                        }
                        VStack(spacing: 10){
                            Text("612")
                                .font(.system(size: 25))
                            Text("kcal burn")
                                .font(.system(size: 15))
                                .foregroundColor(.gray)
                        }
                        
                    }
                    .padding(10)
                    .frame(maxWidth: .infinity)
                    .background(Color.gray.opacity(0.15))
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    
                    VStack(spacing: 20){
                        ActivityChartView(selectedPeriod: selectedPeriod)
                    }
                    .padding(.vertical,10)
                    
                    ActivityStreakView()
                    
                    VStack(spacing: 20){
                        HStack{
                            Text("Recent Workouts")
                                .font(.system(size: 20))
                                .fontWeight(.bold)
                            
                            Spacer()
                            Button("View all"){
                                
                            }.font(.system(size: 15))
                                .foregroundColor(.gray)
                            
                        }
                        
                        RecentWorkoutsView()
                    }
                    
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                
            }
            .frame(maxWidth: .infinity,maxHeight: .infinity ,alignment: .topLeading)
            .padding(18)
            
            
        }
        .background(Color(red: 0.96, green: 0.96, blue: 0.95))
    }
    
}

#Preview {
    ProgressViewScreen()
}
