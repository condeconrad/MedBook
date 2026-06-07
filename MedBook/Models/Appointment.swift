import Foundation

enum AppointmentStatus: String, Codable, CaseIterable {
    case upcoming = "Nadchodząca"
    case completed = "Odbyta"
    case cancelled = "Anulowana"

    var systemImage: String {
        switch self {
        case .upcoming: return "clock.fill"
        case .completed: return "checkmark.circle.fill"
        case .cancelled: return "xmark.circle.fill"
        }
    }
}

struct Appointment: Identifiable, Codable {
    let id: UUID
    var doctorId: UUID
    var doctorName: String
    var doctorSpecialization: String
    var date: Date
    var hour: String
    var status: AppointmentStatus
    var notes: String

    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .long
        formatter.locale = Locale(identifier: "pl_PL")
        return formatter.string(from: date)
    }

    var formattedDateTime: String {
        "\(formattedDate), \(hour)"
    }
}
