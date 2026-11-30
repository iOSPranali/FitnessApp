//
//  ProfileView.swift
//  FitnessApp
//
//  Created by pranali sanjay shelke on 27/11/26.
//

import SwiftUI

struct ProfileViewScreen: View {
    var body: some View {
        VStack{
            VStack(alignment: .leading){
                Text("YOUR JOURNEY , YOUR TEMPO")
                    .foregroundColor(.gray)
                Text("Made for you.")
                    .font(.system(size: 25))
                    .fontWeight(.bold)
                    .padding(5)
                
                
            } .frame(maxWidth: .infinity, alignment: .leading)
            
            HStack{
                Image("profilePicture")
                    .resizable()
                          .scaledToFill()
                          .frame(width: 70, height: 70)
                          .clipShape(Circle())
                VStack(alignment: .leading, spacing:5){
                    Text("Pranali Shelke")
                        .font(.system(size: 25))
                        .fontWeight(.bold)
                        .padding(5)
                       
                    Text("Member since October 2026")
                        .foregroundColor(.gray)
                }.padding(10)
                
            }.frame(maxWidth: .infinity ,alignment: .topLeading)
            
            HStack{
                Text("24")
                    .font(.system(size: 25))
                    .fontWeight(.semibold)
                Text("Workout completed")
                    .font(.system(size: 15))
                    .foregroundColor(.gray)
                Text("|")
                
                Text("8")
                    .font(.system(size: 25))
                    .fontWeight(.semibold)
                Text("day best streak")
                    .font(.system(size: 15))
                    .foregroundColor(.gray)
                
            }
            
            VStack{
                
            }
            
            
        }
        .frame(maxWidth: .infinity,maxHeight: .infinity ,alignment: .topLeading)
        .padding(18)
        .background(Color(red: 0.96, green: 0.96, blue: 0.95))
    }
}

#Preview {
    ProfileViewScreen()
}
