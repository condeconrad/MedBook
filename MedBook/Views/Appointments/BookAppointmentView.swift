import SwiftUI

struct BookAppointmentView: View {
    let doctor: Doctor
    @EnvironmentObject private var appointmentVM: AppointmentViewModel
    @Environment(\.dismiss) private var dismiss

    @State private var selectedDate = Date()
    @State private var selectedHour: String = ""
    @State private var notes: String = ""
    @State private var showingConfirmation = false

    private var minimumDate: Date { Date() }

    private var isFormValid: Bool {
        !selectedHour.isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    doctorInfoRow
                } header: {
                    Text("Lekarz")
                }

                Section {
                    DatePicker(
                        "Data wizyty",
                        selection: $selectedDate,
                        in: minimumDate...,
                        displayedComponents: .date
                    )
                    .datePickerStyle(.graphical)
                    .environment(\.locale, Locale(identifier: "pl_PL"))
                    .onChange(of: selectedDate) {
                        selectedHour = ""
                    }
                } header: {
                    Text("Wybierz datę")
                }

                Section {
                    hoursGrid
                } header: {
                    Text("Wybierz godzinę")
                }

                Section {
                    TextField("Opcjonalne uwagi dla lekarza...", text: $notes, axis: .vertical)
                        .lineLimit(3...6)
                } header: {
                    Text("Uwagi")
                }
            }
            .navigationTitle("Rejestracja wizyty")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Anuluj") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Zarejestruj") {
                        showingConfirmation = true
                    }
                    .fontWeight(.semibold)
                    .disabled(!isFormValid)
                }
            }
            .alert("Potwierdź wizytę", isPresented: $showingConfirmation) {
                Button("Anuluj", role: .cancel) {}
                Button("Zarejestruj") {
                    appointmentVM.book(
                        doctor: doctor,
                        date: selectedDate,
                        hour: selectedHour,
                        notes: notes
                    )
                    dismiss()
                }
            } message: {
                Text("Rejestrujesz wizytę do \(doctor.fullName) (\(doctor.specialization.rawValue)) w dniu \(formattedSelectedDate) o godz. \(selectedHour).")
            }
        }
    }

    private var doctorInfoRow: some View {
        HStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(Color.accentColor.opacity(0.12))
                    .frame(width: 44, height: 44)
                Image(systemName: doctor.specialization.systemImage)
                    .foregroundStyle(Color.accentColor)
            }
            VStack(alignment: .leading, spacing: 2) {
                Text(doctor.fullName)
                    .font(.headline)
                Text(doctor.specialization.rawValue)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 4)
    }

    private var hoursGrid: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 70))], spacing: 8) {
            ForEach(doctor.availableHours, id: \.self) { hour in
                Button {
                    selectedHour = hour
                } label: {
                    Text(hour)
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                        .background(selectedHour == hour ? Color.accentColor : Color(.systemGray6))
                        .foregroundStyle(selectedHour == hour ? .white : .primary)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.vertical, 4)
    }

    private var formattedSelectedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .long
        formatter.locale = Locale(identifier: "pl_PL")
        return formatter.string(from: selectedDate)
    }
}
