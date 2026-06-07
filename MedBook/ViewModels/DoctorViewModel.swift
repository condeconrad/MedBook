import Foundation
import Combine

final class DoctorViewModel: ObservableObject {
    @Published var doctors: [Doctor] = Doctor.sampleData
    @Published var selectedSpecialization: Specialization? = nil
    @Published var searchText: String = ""

    var filteredDoctors: [Doctor] {
        doctors.filter { doctor in
            let matchesSpecialization = selectedSpecialization == nil || doctor.specialization == selectedSpecialization
            let matchesSearch = searchText.isEmpty ||
                doctor.fullName.localizedCaseInsensitiveContains(searchText) ||
                doctor.specialization.rawValue.localizedCaseInsensitiveContains(searchText)
            return matchesSpecialization && matchesSearch
        }
    }
}
