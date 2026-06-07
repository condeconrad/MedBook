import Foundation

struct Patient: Codable {
    var firstName: String
    var lastName: String
    var dateOfBirth: Date
    var pesel: String
    var phoneNumber: String
    var email: String
    var address: String

    var fullName: String {
        "\(firstName) \(lastName)"
    }

    var age: Int {
        Calendar.current.dateComponents([.year], from: dateOfBirth, to: Date()).year ?? 0
    }

    static var empty: Patient {
        Patient(
            firstName: "",
            lastName: "",
            dateOfBirth: Calendar.current.date(byAdding: .year, value: -30, to: Date()) ?? Date(),
            pesel: "",
            phoneNumber: "",
            email: "",
            address: ""
        )
    }
}
