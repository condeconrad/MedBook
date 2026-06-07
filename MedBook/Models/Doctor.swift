import Foundation

enum Specialization: String, CaseIterable, Codable, Identifiable {
    case generalPractitioner = "Lekarz pierwszego kontaktu"
    case cardiologist = "Kardiolog"
    case dermatologist = "Dermatolog"
    case neurologist = "Neurolog"
    case orthopedist = "Ortopeda"
    case ophthalmologist = "Okulista"
    case pediatrician = "Pediatra"
    case psychiatrist = "Psychiatra"

    var id: String { rawValue }

    var systemImage: String {
        switch self {
        case .generalPractitioner: return "stethoscope"
        case .cardiologist: return "heart.fill"
        case .dermatologist: return "allergens"
        case .neurologist: return "brain.head.profile"
        case .orthopedist: return "figure.walk"
        case .ophthalmologist: return "eye.fill"
        case .pediatrician: return "figure.and.child.holdinghands"
        case .psychiatrist: return "brain"
        }
    }
}

struct Doctor: Identifiable, Codable, Hashable {
    let id: UUID
    var firstName: String
    var lastName: String
    var specialization: Specialization
    var rating: Double
    var bio: String
    var availableHours: [String]

    var fullName: String {
        "dr \(firstName) \(lastName)"
    }

    static let sampleData: [Doctor] = [
        Doctor(
            id: UUID(),
            firstName: "Anna",
            lastName: "Kowalska",
            specialization: .generalPractitioner,
            rating: 4.8,
            bio: "Specjalista medycyny rodzinnej z 15-letnim doświadczeniem. Ukończyła Akademię Medyczną w Poznaniu.",
            availableHours: ["08:00", "09:00", "10:00", "11:00", "14:00", "15:00", "16:00"]
        ),
        Doctor(
            id: UUID(),
            firstName: "Marek",
            lastName: "Nowak",
            specialization: .cardiologist,
            rating: 4.9,
            bio: "Kardiolog interwencyjny z doświadczeniem w diagnostyce i leczeniu chorób serca.",
            availableHours: ["09:00", "10:00", "13:00", "14:00", "15:00"]
        ),
        Doctor(
            id: UUID(),
            firstName: "Katarzyna",
            lastName: "Wiśniewska",
            specialization: .dermatologist,
            rating: 4.7,
            bio: "Dermatolog i wenerolog. Specjalizuje się w leczeniu chorób skóry i alergologii.",
            availableHours: ["08:00", "09:30", "11:00", "12:30", "16:00"]
        ),
        Doctor(
            id: UUID(),
            firstName: "Piotr",
            lastName: "Zając",
            specialization: .neurologist,
            rating: 4.6,
            bio: "Neurolog z 10-letnim stażem. Specjalizuje się w diagnostyce i leczeniu migren oraz chorób układu nerwowego.",
            availableHours: ["10:00", "11:00", "12:00", "15:00", "16:00"]
        ),
        Doctor(
            id: UUID(),
            firstName: "Monika",
            lastName: "Lewandowska",
            specialization: .ophthalmologist,
            rating: 4.8,
            bio: "Okulista z certyfikatem w chirurgii oka. Wykonuje badania wzroku i dopasowuje soczewki kontaktowe.",
            availableHours: ["08:30", "10:00", "11:30", "14:00", "15:30"]
        ),
        Doctor(
            id: UUID(),
            firstName: "Tomasz",
            lastName: "Dąbrowski",
            specialization: .orthopedist,
            rating: 4.5,
            bio: "Ortopeda traumatolog. Specjalizuje się w leczeniu urazów sportowych i schorzeń kręgosłupa.",
            availableHours: ["09:00", "10:30", "12:00", "13:30", "15:00"]
        ),
        Doctor(
            id: UUID(),
            firstName: "Ewa",
            lastName: "Szymańska",
            specialization: .pediatrician,
            rating: 4.9,
            bio: "Pediatra z 20-letnim doświadczeniem w pracy z dziećmi w wieku 0–18 lat.",
            availableHours: ["08:00", "09:00", "10:00", "11:00", "12:00", "14:00"]
        ),
        Doctor(
            id: UUID(),
            firstName: "Rafał",
            lastName: "Kaczmarek",
            specialization: .psychiatrist,
            rating: 4.7,
            bio: "Psychiatra i psychoterapeuta. Przyjmuje pacjentów dorosłych i młodzież.",
            availableHours: ["10:00", "11:00", "13:00", "14:00", "16:00"]
        )
    ]
}
