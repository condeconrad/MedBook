import Foundation
import Combine

final class AppointmentViewModel: ObservableObject {
    @Published var appointments: [Appointment] = []

    private let storageKey = "medbook_appointments"

    init() {
        load()
    }

    var upcomingAppointments: [Appointment] {
        appointments
            .filter { $0.status == .upcoming }
            .sorted { $0.date < $1.date }
    }

    var pastAppointments: [Appointment] {
        appointments
            .filter { $0.status != .upcoming }
            .sorted { $0.date > $1.date }
    }

    func book(doctor: Doctor, date: Date, hour: String, notes: String) {
        let appointment = Appointment(
            id: UUID(),
            doctorId: doctor.id,
            doctorName: doctor.fullName,
            doctorSpecialization: doctor.specialization.rawValue,
            date: date,
            hour: hour,
            status: .upcoming,
            notes: notes
        )
        appointments.append(appointment)
        save()
    }

    func cancel(_ appointment: Appointment) {
        guard let index = appointments.firstIndex(where: { $0.id == appointment.id }) else { return }
        appointments[index].status = .cancelled
        save()
    }

    func markCompleted(_ appointment: Appointment) {
        guard let index = appointments.firstIndex(where: { $0.id == appointment.id }) else { return }
        appointments[index].status = .completed
        save()
    }

    func delete(_ appointment: Appointment) {
        appointments.removeAll { $0.id == appointment.id }
        save()
    }

    private func save() {
        guard let data = try? JSONEncoder().encode(appointments) else { return }
        UserDefaults.standard.set(data, forKey: storageKey)
    }

    private func load() {
        guard
            let data = UserDefaults.standard.data(forKey: storageKey),
            let decoded = try? JSONDecoder().decode([Appointment].self, from: data)
        else { return }
        appointments = decoded
    }
}
