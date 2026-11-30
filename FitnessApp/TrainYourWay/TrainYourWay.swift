//
//  TrainYourWay.swift
//  FitnessApp
//
//  Created by Prachi Vikas Raut  on 27/11/26.
//



import SwiftUI

struct TrainView: View {

    @State private var selectedCategory = "All"
    @State private var searchText = ""
    @State private var isBookmarked = false
    @State private var selectedTab = "Train"

    private let categories = [
        "All", "Strength", "HIIT", "Mobility", "Core"
    ]

    var body: some View {

        VStack(spacing: 0) {

            ScrollView(showsIndicators: false) {

                VStack(alignment: .leading, spacing: 24) {

                    // MARK: Header
                    headerSection

                    // MARK: Search Bar
                    searchBar

                    // MARK: Categories
                    categorySection

                    // MARK: Featured Workout
                    featuredSection

                    // MARK: Short Workouts
                    shortWorkoutsSection

                    // MARK: Explore All
                    exploreButton
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)
                .padding(.bottom, 24)
            }
        }
        .background(Color.screenBackground)
        .safeAreaInset(edge: .bottom, spacing: 0) {
            bottomTabBar
        }
        .preferredColorScheme(.light)
    }

    // MARK: Header

    private var headerSection: some View {

        VStack(alignment: .leading, spacing: 12) {

            HStack {

                Text("FIND YOUR NEXT CHALLENGE")
                    .font(.system(size: 12, weight: .bold))
                    .tracking(2)
                    .foregroundStyle(Color.secondaryText)

                Spacer()

                Button {
                    isBookmarked.toggle()
                } label: {
                    Image(systemName: isBookmarked
                          ? "bookmark.fill"
                          : "bookmark")
                        .font(.system(size: 22))
                        .foregroundStyle(Color.primaryText)
                        .frame(width: 56, height: 56)
                        .background(Color.screenBackground)
                        .clipShape(Circle())
                        .overlay {
                            Circle()
                                .stroke(Color.borderColor, lineWidth: 1)
                        }
                }
            }

            Text("Train your way.")
                .font(.system(size: 36, weight: .bold))
                .foregroundStyle(Color.primaryText)
        }
    }

    // MARK: Search Bar

    private var searchBar: some View {

        HStack(spacing: 12) {

            Image(systemName: "magnifyingglass")
                .font(.system(size: 20, weight: .medium))
                .foregroundStyle(Color.secondaryText)

            TextField(
                "Search workouts, plans, and more",
                text: $searchText
            )
            .font(.system(size: 15))
            .tint(Color.primaryText)
        }
        .padding(.horizontal, 18)
        .frame(height: 56)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }

    // MARK: Categories

    private var categorySection: some View {

        ScrollView(.horizontal, showsIndicators: false) {

            HStack(spacing: 8) {

                ForEach(categories, id: \.self) { category in

                    Button {
                        selectedCategory = category
                    } label: {

                        Text(category)
                            .font(.system(size: 14, weight: .medium))
                            .foregroundStyle(
                                selectedCategory == category
                                ? Color.white
                                : Color.secondaryText
                            )
                            .padding(.horizontal, 22)
                            .frame(height: 42)
                            .background(
                                selectedCategory == category
                                ? Color.primaryText
                                : Color.categoryBackground
                            )
                            .clipShape(Capsule())
                    }
                }
            }
        }
    }

    // MARK: Featured Workout

    private var featuredSection: some View {

        VStack(alignment: .leading, spacing: 16) {

            Text("Your next session")
                .font(.system(size: 24, weight: .bold))
                .foregroundStyle(Color.primaryText)

            ZStack(alignment: .leading) {

                // Replace this image with your own workout image.
                Image("workoutHero")
                    .resizable()
                    .scaledToFill()
                    .frame(height: 245)
                    .frame(maxWidth: .infinity)
                    .clipped()

                LinearGradient(
                    colors: [
                        .black.opacity(0.75),
                        .clear,
                        .black.opacity(0.25)
                    ],
                    startPoint: .leading,
                    endPoint: .trailing
                )

                VStack(alignment: .leading, spacing: 0) {

                    Text("YOUR DAILY PICK")
                        .font(.system(size: 11, weight: .bold))
                        .foregroundStyle(Color.primaryText)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 8)
                        .background(Color.labelBackground)
                        .clipShape(RoundedRectangle(cornerRadius: 8))

                    Spacer()

                    Text("Full body.\nFull energy.")
                        .font(.system(size: 34, weight: .bold))
                        .foregroundStyle(.white)
                        .fixedSize(horizontal: false, vertical: true)

                    Text("35 min · Intermediate")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(.white)
                        .padding(.top, 6)

                    Button {

                        // Open workout details here.

                    } label: {

                        HStack(spacing: 20) {

                            Text("View workout")
                                .font(.system(size: 14, weight: .bold))

                            Image(systemName: "arrow.right")
                                .font(.system(size: 16, weight: .bold))
                        }
                        .foregroundStyle(.white)
                        .padding(.horizontal, 18)
                        .frame(height: 40)
                        .background(Color.accentOrange)
                        .clipShape(Capsule())
                    }
                    .padding(.top, 12)
                }
                .padding(20)
            }
            .frame(height: 245)
            .clipShape(RoundedRectangle(cornerRadius: 28))
        }
    }

    // MARK: Short Workouts

    private var shortWorkoutsSection: some View {

        VStack(alignment: .leading, spacing: 16) {

            HStack {

                Text("Short on time?")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(Color.primaryText)

                Spacer()

                Text("Under 20 min")
                    .font(.system(size: 14))
                    .foregroundStyle(Color.secondaryText)
            }

            HStack(spacing: 16) {

                workoutCard(
                    image: "quickHIIT",
                    title: "Quick HIIT",
                    subtitle: "15 min · Cardio"
                )

                workoutCard(
                    image: "dailyMobility",
                    title: "Daily mobility",
                    subtitle: "12 min · Recovery"
                )
            }
        }
    }

    // MARK: Workout Card

    private func workoutCard(
        image: String,
        title: String,
        subtitle: String
    ) -> some View {

        VStack(alignment: .leading, spacing: 0) {

            Image(image)
                .resizable()
                .scaledToFill()
                .frame(height: 136)
                .frame(maxWidth: .infinity)
                .clipped()

            VStack(alignment: .leading, spacing: 8) {

                Text(title)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(Color.primaryText)
                    .lineLimit(1)

                Text(subtitle)
                    .font(.system(size: 13))
                    .foregroundStyle(Color.secondaryText)
                    .lineLimit(1)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 14)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 22))
        .frame(maxWidth: .infinity)
    }

    // MARK: Explore Button

    private var exploreButton: some View {

        Button {

            // Navigate to all workouts here.

        } label: {

            HStack {

                Text("Explore all 48 workouts")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(Color.primaryText)

                Spacer()

                Image(systemName: "arrow.right")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(Color.primaryText)
            }
            .padding(.horizontal, 18)
            .frame(height: 44)
            .background(Color.categoryBackground)
            .clipShape(RoundedRectangle(cornerRadius: 16))
        }
    }

    // MARK: Bottom Tab Bar

    private var bottomTabBar: some View {

        HStack(spacing: 0) {

            tabItem(
                title: "Today",
                icon: "house",
                tab: "Today"
            )

            tabItem(
                title: "Train",
                icon: "dumbbell.fill",
                tab: "Train"
            )

            tabItem(
                title: "Progress",
                icon: "chart.bar",
                tab: "Progress"
            )

            tabItem(
                title: "You",
                icon: "person",
                tab: "You"
            )
             
            
        }
        .padding(.top, 12)
        .padding(.bottom, 8)
        .background(Color.screenBackground)
        .overlay(alignment: .top) {
            Rectangle()
                .fill(Color.borderColor)
                .frame(height: 1)
        }
    }

    private func tabItem(
        title: String,
        icon: String,
        tab: String
    ) -> some View {

        Button {

            selectedTab = tab

        } label: {

            VStack(spacing: 8) {

                Image(systemName: icon)
                    .font(.system(size: 23, weight: .medium))
                    .frame(width: 62, height: 40)
                    .background(
                        selectedTab == tab
                        ? Color.accentOrange.opacity(0.12)
                        : Color.clear
                    )
                    .clipShape(Capsule())

                Text(title)
                    .font(.system(size: 13, weight: .medium))
            }
            .foregroundStyle(
                selectedTab == tab
                ? Color.accentOrange
                : Color.secondaryText
            )
            .frame(maxWidth: .infinity)
        }
    }
}

// MARK: Colors

extension Color {

    static let screenBackground = Color(
        red: 0.965,
        green: 0.961,
        blue: 0.937
    )

    static let primaryText = Color(
        red: 0.12,
        green: 0.13,
        blue: 0.11
    )

    static let secondaryText = Color(
        red: 0.45,
        green: 0.46,
        blue: 0.42
    )

    static let categoryBackground = Color(
        red: 0.92,
        green: 0.92,
        blue: 0.88
    )

    static let borderColor = Color(
        red: 0.85,
        green: 0.85,
        blue: 0.81
    )

    static let labelBackground = Color(
        red: 0.88,
        green: 0.94,
        blue: 0.78
    )

    static let accentOrange = Color(
        red: 0.89,
        green: 0.25,
        blue: 0.12
    )
}

#Preview {
    TrainView()
}
