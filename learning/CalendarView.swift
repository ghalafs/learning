//
//  CalendarView.swift
//  learning
//
//  Created by Ghala Alsalem on 26/10/2025.
//


import SwiftUI
import FSCalendar

struct CalendarView: UIViewRepresentable {
    @Binding var selectedDate: Date
    var learnedDays: [Date]
    var frozenDays: [Date]

    func makeUIView(context: Context) -> FSCalendar {
        let calendar = FSCalendar()
        calendar.delegate = context.coordinator
        calendar.dataSource = context.coordinator
        calendar.appearance.headerTitleColor = .white
        calendar.appearance.weekdayTextColor = .lightGray
        calendar.appearance.titleDefaultColor = .white
        calendar.appearance.selectionColor = UIColor(named: "orange")
        calendar.backgroundColor = .clear
        calendar.appearance.borderRadius = 0.25
        calendar.appearance.todayColor = UIColor(named: "cyan")
        calendar.scrollEnabled = false
        calendar.scope = .month
        calendar.appearance.headerMinimumDissolvedAlpha = 0
        return calendar
    }

    func updateUIView(_ uiView: FSCalendar, context: Context) {
        uiView.select(selectedDate)
        uiView.reloadData()
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    class Coordinator: NSObject, FSCalendarDelegate, FSCalendarDataSource, FSCalendarDelegateAppearance {
        var parent: CalendarView
        let formatter: DateFormatter

        init(_ parent: CalendarView) {
            self.parent = parent
            formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd"
        }

        func calendar(_ calendar: FSCalendar, didSelect date: Date, at monthPosition: FSCalendarMonthPosition) {
            parent.selectedDate = date
        }

        func calendar(_ calendar: FSCalendar, appearance: FSCalendarAppearance, fillDefaultColorFor date: Date) -> UIColor? {
            if parent.learnedDays.contains(where: { Calendar.current.isDate($0, inSameDayAs: date) }) {
                return UIColor(named: "orange")?.withAlphaComponent(0.25)
            } else if parent.frozenDays.contains(where: { Calendar.current.isDate($0, inSameDayAs: date) }) {
                return UIColor(named: "cyan")?.withAlphaComponent(0.25)
            }
            return nil
        }

        func calendar(_ calendar: FSCalendar, appearance: FSCalendarAppearance, titleDefaultColorFor date: Date) -> UIColor? {
            if parent.learnedDays.contains(where: { Calendar.current.isDate($0, inSameDayAs: date) }) {
                return UIColor(named: "orange")
            } else if parent.frozenDays.contains(where: { Calendar.current.isDate($0, inSameDayAs: date) }) {
                return UIColor(named: "cyan")
            }
            return .white
        }
    }
}
