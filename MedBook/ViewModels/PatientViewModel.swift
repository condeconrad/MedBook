import Foundation
import Combine

final class PatientViewModel: ObservableObject {
    @Published var patient: Patient = .empty
    @Published var isProfileComplete: Bool = false

    private let storageKey = "medbook_patient"

    init() {
        load()
        updateCompletionStatus()
    }

    func save() {
        guard let data = try? JSONEncoder().encode(patient) else { return }
        UserDefaults.standard.set(data, forKey: storageKey)
        updateCompletionStatus()
    }

    private func load() {
        guard
            let data = UserDefaults.standard.data(forKey: storageKey),
            let decoded = try? JSONDecoder().decode(Patient.self, from: data)
        else { return }
        patient = decoded
    }

    private func updateCompletionStatus() {
        isProfileComplete = !patient.firstName.isEmpty && !patient.lastName.isEmpty
    }
}
