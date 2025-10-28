import SwiftUI

struct GoalCompletionView: View {
    let learningTopic: String
    let learnedDays: Int
    let frozenDays: Int

    @Environment(\.dismiss) private var dismiss
    @State private var showNewGoalSheet = false

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            VStack(spacing: 28) {
                Text("Activity")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 20)
                    .padding(.top, 20)

                VStack(spacing: 16) {
                    Text("Well done!")
                        .font(.system(size: 32, weight: .bold))
                        .foregroundColor(.white)
                    Text("Goal completed! Start learning again or set a new learning goal.")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 40)
                }

                Spacer()

                Image(systemName: "hands.clap.fill")
                    .font(.system(size: 70))
                    .foregroundColor(Color("orange"))
                    .padding(.bottom, 10)

                VStack(spacing: 18) {
                    Button(action: {
                        showNewGoalSheet.toggle()
                    }) {
                        Text("Set new learning goal")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(Color("orange"))
                            .cornerRadius(28)
                            .padding(.horizontal, 48)
                    }

                    Button(action: {
                        dismiss()
                    }) {
                        Text("Set same learning goal and duration")
                            .font(.footnote)
                            .foregroundColor(Color("orange"))
                    }
                }
                Spacer()
            }
        }
        .sheet(isPresented: $showNewGoalSheet) {
            VStack(spacing: 20) {
                Text("Create a New Learning Goal")
                    .font(.title3)
                    .bold()
                Text("Feature under development")
                    .foregroundColor(.gray)
                Button("Close") { showNewGoalSheet = false }
                    .padding()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.black.ignoresSafeArea())
        }
    }
}