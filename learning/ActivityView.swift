//
//  ActivityView.swift
//  learning
//
//  Created by Ghala Alsalem on 19/10/2025.
//


import SwiftUI

extension Color {
    static let appBackground = Color.black
    static let cardGray = Color(red: 0.10, green: 0.10, blue: 0.11)
    static let softGray = Color(.sRGB, white: 0.56, opacity: 1)
    static let orangeAsset = Color("orange")
    static let cyanAsset = Color("cyan")
}

struct ActivityView: View {
    let learningTopic: String
    @State private var learnedDays = 3
    @State private var frozenDays = 1
    @State private var todayLearned = false
    @State private var todayFrozen = false
    @State private var loggedDays: [Int: String] = [:]
    let maxFreezes = 2
    let currentDays = Array(20...26)
    let today = 24
    @State private var bigButtonPressed = false
    @State private var startButtonScale: CGFloat = 1.0

    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()
            VStack(spacing: 18) {
                header
                    .padding(.horizontal, 18)
                    .padding(.top, 10)
                calendarCard
                    .padding(.horizontal, 18)
                statsCard
                    .padding(.horizontal, 18)
                Spacer(minLength: 12)
                VStack(spacing: 18) {
                    Group {
                        if todayLearned {
                            bigCircle(label: "Learned Today", color: .orangeAsset, glow: 0.26)
                                .scaleEffect(bigButtonPressed ? 0.97 : 1.0)
                                .onTapGesture {
                                    withAnimation(.spring(response: 0.22, dampingFraction: 0.8)) { bigButtonPressed = true }
                                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.12) {
                                        withAnimation(.spring(response: 0.28)) { bigButtonPressed = false }
                                    }
                                }
                        } else if todayFrozen {
                            bigCircle(label: "Day Freezed", color: .cyanAsset, glow: 0.20)
                                .scaleEffect(bigButtonPressed ? 0.97 : 1.0)
                                .onTapGesture {
                                    withAnimation(.spring(response: 0.22, dampingFraction: 0.8)) { bigButtonPressed = true }
                                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.12) {
                                        withAnimation(.spring(response: 0.28)) { bigButtonPressed = false }
                                    }
                                }
                        } else {
                            Button(action: {
                                withAnimation(.spring(response: 0.24, dampingFraction: 0.8)) { bigButtonPressed = true }
                                DispatchQueue.main.asyncAfter(deadline: .now() + 0.12) {
                                    logLearned()
                                    withAnimation(.spring(response: 0.28)) { bigButtonPressed = false }
                                }
                            }) {
                                ZStack {
                                    Circle()
                                        .fill(Color.orangeAsset)
                                        .frame(width: 240, height: 240)
                                        .shadow(color: Color.orangeAsset.opacity(bigButtonPressed ? 0.28 : 0.14), radius: bigButtonPressed ? 22 : 12, x: 0, y: 10)
                                    VStack(spacing: 10) {
                                        Image("fireIcon")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 36, height: 36)
                                        Text("Log as\nLearned")
                                            .multilineTextAlignment(.center)
                                            .font(.system(size: 28, weight: .bold))
                                            .foregroundColor(.white)
                                            .scaleEffect(bigButtonPressed ? 0.985 : 1.0)
                                    }
                                }
                            }
                        }
                    }
                    Button(action: {
                        withAnimation(.easeOut(duration: 0.12)) { startButtonScale = 0.97 }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.12) {
                            withAnimation(.easeOut(duration: 0.18)) { startButtonScale = 1.0 }
                            logFrozen()
                        }
                    }) {
                        HStack(spacing: 10) {
                            Image(systemName: "cube.fill")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.white)
                                .padding(.leading, 8)
                            Text("Log as Freezed")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.white)
                                .padding(.vertical, 10)
                                .padding(.trailing, 12)
                        }
                        .frame(maxWidth: .infinity)
                        .background(frozenDays < maxFreezes ? Color.cyanAsset : Color.gray.opacity(0.35))
                        .cornerRadius(24)
                        .overlay(RoundedRectangle(cornerRadius: 24).stroke(Color.white.opacity(0.06), lineWidth: 1))
                    }
                    .disabled(frozenDays >= maxFreezes)
                    .padding(.horizontal, 46)
                    .scaleEffect(startButtonScale)
                }
                Text("\(frozenDays) out of \(maxFreezes) Freezes used")
                    .font(.footnote)
                    .foregroundColor(.softGray)
                    .padding(.top, 6)
                    .padding(.bottom, 22)
            }
        }
        .onAppear { setupSampleData() }
        .navigationBarHidden(true)
    }

    private var header: some View {
        HStack {
            Text("Activity")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(.white)
            Spacer()
            HStack(spacing: 12) {
                CircleIconButton(systemName: "calendar")
                CircleIconButton(systemName: "clock")
            }
        }
    }

    private var calendarCard: some View {
        VStack(spacing: 14) {
            HStack {
                Text("October 2025")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                Spacer()
                HStack(spacing: 10) {
                    Image(systemName: "chevron.left")
                    Image(systemName: "chevron.right")
                }
                .foregroundColor(.orangeAsset)
            }
            HStack {
                ForEach(["SUN","MON","TUE","WED","THU","FRI","SAT"], id: \.self) { d in
                    Text(d)
                        .font(.caption2)
                        .fontWeight(.semibold)
                        .foregroundColor(.gray)
                        .frame(maxWidth: .infinity)
                }
            }
            HStack(spacing: 0) {
                ForEach(currentDays, id: \.self) { day in
                    Button(action: {}) {
                        ZStack {
                            if let status = loggedDays[day] {
                                Circle()
                                    .fill(status == "learned" ? Color.orangeAsset.opacity(0.18) : Color.cyanAsset.opacity(0.18))
                                    .frame(width: 44, height: 44)
                                Circle()
                                    .stroke(status == "learned" ? Color.orangeAsset : Color.cyanAsset, lineWidth: 2)
                                    .frame(width: 44, height: 44)
                            } else if day == today {
                                Circle()
                                    .stroke(Color.white.opacity(0.12), lineWidth: 1)
                                    .frame(width: 44, height: 44)
                            }
                            Text("\(day)")
                                .font(.subheadline)
                                .foregroundColor(.white)
                        }
                        .frame(maxWidth: .infinity)
                    }
                }
            }
        }
        .padding(14)
        .background(RoundedRectangle(cornerRadius: 14).fill(Color.cardGray))
    }

    private var statsCard: some View {
        VStack(spacing: 12) {
            HStack {
                Text("Learning \(learningTopic)")
                    .font(.headline)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                Spacer()
            }
            HStack(spacing: 12) {
                HStack(spacing: 10) {
                    Image("fireIcon")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 20, height: 20)
                        .padding(8)
                        .background(Color.orangeAsset.opacity(0.12))
                        .cornerRadius(10)
                    VStack(alignment: .leading, spacing: 2) {
                        Text("\(learnedDays)")
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        Text("Days Learned")
                            .font(.footnote)
                            .foregroundColor(.softGray)
                    }
                }
                .padding(.vertical, 12)
                .padding(.horizontal, 12)
                .background(RoundedRectangle(cornerRadius: 16).fill(Color.cardGray))
                .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.white.opacity(0.03), lineWidth: 1))
                Spacer()
                HStack(spacing: 10) {
                    Image(systemName: "cube.fill")
                        .foregroundColor(.white)
                        .padding(8)
                        .background(Color.cyanAsset)
                        .cornerRadius(10)
                    VStack(alignment: .leading, spacing: 2) {
                        Text("\(frozenDays)")
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        Text("Days Freezed")
                            .font(.footnote)
                            .foregroundColor(.softGray)
                    }
                }
                .padding(.vertical, 12)
                .padding(.horizontal, 12)
                .background(RoundedRectangle(cornerRadius: 16).fill(Color.cardGray))
                .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.white.opacity(0.03), lineWidth: 1))
                .frame(minWidth: 120)
            }
        }
        .padding(14)
        .background(RoundedRectangle(cornerRadius: 14).fill(Color.cardGray))
    }

    private func bigCircle(label: String, color: Color, glow: Double) -> some View {
        ZStack {
            Circle()
                .fill(color)
                .frame(width: 240, height: 240)
                .shadow(color: color.opacity(glow), radius: 22, x: 0, y: 12)
            Text(label)
                .font(.system(size: 26, weight: .bold))
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 18)
        }
    }

    private func setupSampleData() {
        loggedDays[20] = "learned"
        loggedDays[21] = "learned"
        loggedDays[22] = "learned"
        loggedDays[23] = "frozen"
    }

    private func logLearned() {
        if loggedDays[today] == nil {
            loggedDays[today] = "learned"
            learnedDays += 1
            todayLearned = true
            todayFrozen = false
        }
    }

    private func logFrozen() {
        if frozenDays < maxFreezes && loggedDays[today] == nil {
            loggedDays[today] = "frozen"
            frozenDays += 1
            todayFrozen = true
            todayLearned = false
        }
    }
}

struct CircleIconButton: View {
    var systemName: String
    var body: some View {
        Button(action: {}) {
            ZStack {
                Circle()
                    .fill(Color.cardGray)
                    .frame(width: 38, height: 38)
                Image(systemName: systemName)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.white)
            }
        }
    }
}

struct ActivityView_Previews: PreviewProvider {
    static var previews: some View {
        ActivityView(learningTopic: "Swift")
            .previewDevice("iPhone 14 Pro")
            .preferredColorScheme(.dark)
    }
}
