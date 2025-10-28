import SwiftUI

struct UpdateGoalView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var learningTopic: String = ""
    @State private var selectedTimeframe = "Week"
    @State private var showConfirmation = false
    @State private var fromCompletionPage = false // toggle this true if opened from goal completion

    let timeframes = ["Week", "Month", "Year"]

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            VStack(spacing: 36) {
                VStack(alignment: .leading, spacing: 22) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("I want to learn")
                            .font(.headline)
                            .foregroundColor(.white)

                        TextField("Swift", text: $learningTopic)
                            .foregroundColor(.white)
                            .padding(.vertical, 6)
                            .overlay(Rectangle().frame(height: 1).foregroundColor(.white.opacity(0.1)), alignment: .bottom)
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        Text("I want to learn it in a")
                            .font(.headline)
                            .foregroundColor(.white)

                        HStack(spacing: 12) {
                            ForEach(timeframes, id: \.self) { frame in
                                Text(frame)
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(selectedTimeframe == frame ? .white : .gray)
                                    .padding(.vertical, 10)
                                    .frame(maxWidth: .infinity)
                                    .background(
                                        Capsule()
                                            .fill(selectedTimeframe == frame ? Color("orange") : Color.white.opacity(0.1))
                                    )
                                    .onTapGesture {
                                        withAnimation(.easeOut(duration: 0.2)) {
                                            selectedTimeframe = frame
                                        }
                                    }
                            }
                        }
                    }
                }
                .padding(.horizontal, 24)

                Spacer()

                Button {
                    if fromCompletionPage {
                        // Directly apply new goal
                        dismiss()
                    } else {
                        showConfirmation = true
                    }
                } label: {
                    Text("Update Learning Goal")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(Color("orange"))
                        .cornerRadius(28)
                        .padding(.horizontal, 36)
                }
                .padding(.bottom, 40)
            }
        }
        .navigationTitle("Learning Goal")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button(action: { dismiss() }) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(.white)
                }
            }
        }
        .alert("Update Learning goal", isPresented: $showConfirmation) {
            Button("Dismiss", role: .cancel) {}
            Button("Update", role: .destructive) {
                dismiss()
            }
        } message: {
            Text("If you update now, your streak will start over.")
        }
    }
}

#Preview {
    UpdateGoalView()
}
