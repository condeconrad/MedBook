import SwiftUI

struct AppointmentsListView: View {
    @EnvironmentObject private var appointmentVM: AppointmentViewModel
    @State private var selectedSegment = 0

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                Picker("Wizyty", selection: $selectedSegment) {
                    Text("Nadchodzące").tag(0)
                    Text("Historia").tag(1)
                }
                .pickerStyle(.segmented)
                .padding()

                if selectedSegment == 0 {
                    appointmentsList(appointments: appointmentVM.upcomingAppointments, isEmpty: appointmentVM.upcomingAppointments.isEmpty, emptyMessage: "Brak zaplanowanych wizyt", emptyIcon: "calendar.badge.plus")
                } else {
                    appointmentsList(appointments: appointmentVM.pastAppointments, isEmpty: appointmentVM.pastAppointments.isEmpty, emptyMessage: "Brak historii wizyt", emptyIcon: "clock.arrow.circlepath")
                }
            }
            .navigationTitle("Moje wizyty")
        }
    }

    @ViewBuilder
    private func appointmentsList(appointments: [Appointment], isEmpty: Bool, emptyMessage: String, emptyIcon: String) -> some View {
        if isEmpty {
            VStack(spacing: 16) {
                Spacer()
                Image(systemName: emptyIcon)
                    .font(.system(size: 48))
                    .foregroundStyle(.secondary)
                Text(emptyMessage)
                    .font(.title3)
                    .fontWeight(.semibold)
                    .foregroundStyle(.secondary)
                Spacer()
            }
        } else {
            List {
                ForEach(appointments) { appointment in
                    AppointmentRowView(appointment: appointment)
                        .listRowSeparator(.hidden)
                        .listRowInsets(EdgeInsets(top: 4, leading: 16, bottom: 4, trailing: 16))
                        .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                            if appointment.status == .upcoming {
                                Button(role: .destructive) {
                                    appointmentVM.cancel(appointment)
                                } label: {
                                    Label("Anuluj", systemImage: "xmark.circle")
                                }
                            } else {
                                Button(role: .destructive) {
                                    appointmentVM.delete(appointment)
                                } label: {
                                    Label("Usuń", systemImage: "trash")
                                }
                            }
                        }
                }
            }
            .listStyle(.plain)
        }
    }
}

struct AppointmentRowView: View {
    let appointment: Appointment

    var statusColor: Color {
        switch appointment.status {
        case .upcoming: return .accentColor
        case .completed: return .green
        case .cancelled: return .red
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text(appointment.doctorName)
                        .font(.headline)
                    Text(appointment.doctorSpecialization)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                statusBadge
            }

            Divider()

            HStack(spacing: 16) {
                Label(appointment.formattedDate, systemImage: "calendar")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Label(appointment.hour, systemImage: "clock")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            if !appointment.notes.isEmpty {
                Text(appointment.notes)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }
        }
        .padding(14)
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .shadow(color: .black.opacity(0.06), radius: 4, x: 0, y: 2)
    }

    private var statusBadge: some View {
        HStack(spacing: 4) {
            Image(systemName: appointment.status.systemImage)
            Text(appointment.status.rawValue)
                .font(.caption2)
                .fontWeight(.semibold)
        }
        .font(.caption)
        .foregroundStyle(statusColor)
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .background(statusColor.opacity(0.1))
        .clipShape(Capsule())
    }
}
