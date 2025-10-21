//
//  WelcomeView.swift
//  learning
//
//  Created by Ghala Alsalem on 19/10/2025.
//


import SwiftUI

struct WelcomeView: View {
    @State private var learningTopic = ""
    @State private var selectedTimeframe = "Week"
    @State private var isPressed = false

    let timeframes = ["Week", "Month", "Year"]

    var body: some View {
        NavigationView {
            ZStack {
                Color.black.ignoresSafeArea()
                VStack(spacing: 36) {
                    Spacer(minLength: 28)
                    VStack(spacing: 12) {
                        ZStack {
                            Circle()
                                .fill(Color.clear)
                                .frame(width: 86, height: 86)
                                .background {
                                    Circle()
                                        .fill(Color("orange").opacity(0.12))
                                        .blur(radius: 10)
                                }
                            Image("fireIcon")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 48, height: 48)
                                .foregroundColor(Color("orange"))
                                .frame(width: 86, height: 86)
                                .background {
                                    Circle().fill(Color("cyan").opacity(0.15))
                                }
                                .clipShape(Circle())
                                .shadow(color: Color("orange").opacity(0.14), radius: 10, x: 0, y: 6)
                        }
                        Text("Hello Learner")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        Text("This app will help you learn everyday!")
                            .font(.title3)
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                    }
                    VStack(spacing: 22) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("I want to learn")
                                .font(.headline)
                                .foregroundColor(.white)
                            TextField("Swift", text: $learningTopic)
                                .padding(14)
                                .background(Color("cyan").opacity(0.15))
                                .cornerRadius(10)
                                .foregroundColor(.white)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(Color.white.opacity(0.05), lineWidth: 1)
                                )
                        }
                        VStack(alignment: .leading, spacing: 8) {
                            Text("I want to learn it in a")
                                .font(.headline)
                                .foregroundColor(.white)
                            Picker("", selection: $selectedTimeframe) {
                                ForEach(timeframes, id: \.self) { t in
                                    Text(t).tag(t)
                                }
                            }
                            .pickerStyle(.segmented)
                            .colorScheme(.dark)
                            .padding(6)
                            .background(Color("cyan").opacity(0.15))
                            .cornerRadius(12)
                        }
                    }
                    .padding(.horizontal, 28)
                    Spacer()
                    NavigationLink(
                        destination: ActivityView(learningTopic: learningTopic.isEmpty ? "Swift" : learningTopic)
                    ) {
                        Text("Start Learning")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 50)
                            .background(
                                Capsule()
                                    .fill(.ultraThinMaterial)
                                    .overlay(
                                        Capsule()
                                            .stroke(
                                                LinearGradient(
                                                    colors: [Color("orange"), Color("cyan")],
                                                    startPoint: .topLeading,
                                                    endPoint: .bottomTrailing
                                                ),
                                                lineWidth: 1.2
                                            )
                                            .blur(radius: 0.5)
                                    )
                            )
                            .overlay(
                                Capsule()
                                    .stroke(LinearGradient(
                                        colors: [Color("orange"), Color("cyan")],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    ), lineWidth: 1.2)
                            )
                            .shadow(color: Color("orange").opacity(isPressed ? 0.28 : 0.14), radius: isPressed ? 18 : 8, x: 0, y: 8)
                            .scaleEffect(isPressed ? 0.97 : 1.0)
                            .onLongPressGesture(minimumDuration: 0.01, pressing: { pressing in
                                withAnimation(.spring(response: 0.25, dampingFraction: 0.8)) {
                                    isPressed = pressing
                                }
                            }, perform: {})
                    }
                    .buttonStyle(PlainButtonStyle())
                    .padding(.horizontal, 34)
                    .padding(.bottom, 28)
                }
            }
            .navigationBarHidden(true)
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}
