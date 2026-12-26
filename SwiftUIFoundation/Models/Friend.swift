import Foundation

enum FoodIllustration: String, Codable, CaseIterable, Identifiable {
    case wings
    case burrito
    case salad
    case pita
    case coffee
    case dinner

    var id: String { rawValue }

    var emoji: String {
        switch self {
        case .wings: return "🍗"
        case .burrito: return "🌯"
        case .salad: return "🥗"
        case .pita: return "🧆"
        case .coffee: return "☕"
        case .dinner: return "🍽️"
        }
    }

    var name: String {
        switch self {
        case .wings: return "Wings"
        case .burrito: return "Burritos"
        case .salad: return "Salads"
        case .pita: return "Mediterranean"
        case .coffee: return "Coffee"
        case .dinner: return "Dinner"
        }
    }
}

struct Friend: Identifiable, Codable, Equatable {
    let id: UUID
    var name: String
    var favoriteFood: FoodIllustration
    var birthday: DateComponents?

    init(
        id: UUID = UUID(),
        name: String,
        favoriteFood: FoodIllustration,
        birthdayMonth: Int? = nil,
        birthdayDay: Int? = nil
    ) {
        self.id = id
        self.name = name
        self.favoriteFood = favoriteFood

        if let birthdayMonth, let birthdayDay {
            self.birthday = DateComponents(month: birthdayMonth, day: birthdayDay)
        } else {
            self.birthday = nil
        }
    }

    func birthdayLabel(relativeTo date: Date = .now, calendar: Calendar = .current) -> String? {
        guard let birthday,
              let month = birthday.month,
              let day = birthday.day else {
            return nil
        }

        let today = calendar.startOfDay(for: date)
        var components = calendar.dateComponents([.year], from: today)
        components.month = month
        components.day = day

        guard var birthdayDate = calendar.date(from: components) else {
            return nil
        }

        if birthdayDate < today,
           let nextYear = calendar.date(byAdding: .year, value: 1, to: birthdayDate) {
            birthdayDate = nextYear
        }

        guard let distance = calendar.dateComponents([.day], from: today, to: birthdayDate).day else {
            return nil
        }

        switch distance {
        case 0: return "Birthday today"
        case 1: return "Birthday tomorrow"
        case 2...7: return "Birthday in \(distance) days"
        default: return nil
        }
    }
}
