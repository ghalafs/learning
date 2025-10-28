import SwiftUI

struct FullCalendarView: View {
    @Environment(\.dismiss) private var dismiss
    @State var selectedDate: Date
    var learnedDates: [Date]
    var frozenDates: [Date]

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                VStack {
                    CalendarView(selectedDate: $selectedDate, learnedDays: learnedDates, frozenDays: frozenDates, scrollDirection: .vertical)
                        .padding(.horizontal, 12)
                }
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: { dismiss() }) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(.white)
                    }
                }
                ToolbarItem(placement: .principal) {
                    Text("All activities")
                        .foregroundColor(.white)
                        .font(.headline.weight(.semibold))
                }
            }
        }
    }
}