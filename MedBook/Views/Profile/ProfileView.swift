import SwiftUI

struct ProfileView: View {
    @EnvironmentObject private var patientVM: PatientViewModel
    @State private var isEditing = false

    var body: some View {
        NavigationStack {
            Form {
                profileHeader

                Section("Dane osobowe") {
                    profileField(label: "Imię", value: patientVM.patient.firstName, icon: "person")
                    profileField(label: "Nazwisko", value: patientVM.patient.lastName, icon: "person")
                    profileField(label: "PESEL", value: patientVM.patient.pesel.isEmpty ? "—" : patientVM.patient.pesel, icon: "creditcard")
                    HStack {
                        Label("Data urodzenia", systemImage: "calendar")
                            .foregroundStyle(.secondary)
                            .font(.subheadline)
                        Spacer()
                        Text(formattedDOB)
                            .font(.subheadline)
                    }
                }

                Section("Kontakt") {
                    profileField(label: "Telefon", value: patientVM.patient.phoneNumber.isEmpty ? "—" : patientVM.patient.phoneNumber, icon: "phone")
                    profileField(label: "Email", value: patientVM.patient.email.isEmpty ? "—" : patientVM.patient.email, icon: "envelope")
                    profileField(label: "Adres", value: patientVM.patient.address.isEmpty ? "—" : patientVM.patient.address, icon: "house")
                }
            }
            .navigationTitle("Mój profil")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button("Edytuj") {
                        isEditing = true
                    }
                }
            }
            .sheet(isPresented: $isEditing) {
                EditProfileView()
                    .environmentObject(patientVM)
            }
        }
    }

    private var profileHeader: some View {
        Section {
            HStack(spacing: 14) {
                ZStack {
                    Circle()
                        .fill(Color.accentColor.opacity(0.12))
                        .frame(width: 60, height: 60)
                    Text(initials)
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundStyle(Color.accentColor)
                }
                VStack(alignment: .leading, spacing: 4) {
                    if patientVM.isProfileComplete {
                        Text(patientVM.patient.fullName)
                            .font(.headline)
                        Text("Wiek: \(patientVM.patient.age) lat")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    } else {
                        Text("Uzupełnij profil")
                            .font(.headline)
                            .foregroundStyle(.secondary)
                        Text("Naciśnij \"Edytuj\" aby dodać dane")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .padding(.vertical, 6)
        }
    }

    private func profileField(label: String, value: String, icon: String) -> some View {
        HStack {
            Label(label, systemImage: icon)
                .foregroundStyle(.secondary)
                .font(.subheadline)
            Spacer()
            Text(value)
                .font(.subheadline)
        }
    }

    private var initials: String {
        let first = patientVM.patient.firstName.first.map(String.init) ?? "?"
        let last = patientVM.patient.lastName.first.map(String.init) ?? ""
        return first + last
    }

    private var formattedDOB: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.locale = Locale(identifier: "pl_PL")
        return formatter.string(from: patientVM.patient.dateOfBirth)
    }
}

struct EditProfileView: View {
    @EnvironmentObject private var patientVM: PatientViewModel
    @Environment(\.dismiss) private var dismiss

    @State private var firstName: String = ""
    @State private var lastName: String = ""
    @State private var dateOfBirth: Date = Date()
    @State private var pesel: String = ""
    @State private var phoneNumber: String = ""
    @State private var email: String = ""
    @State private var address: String = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("Dane osobowe") {
                    TextField("Imię", text: $firstName)
                    TextField("Nazwisko", text: $lastName)
                    TextField("PESEL", text: $pesel)
                        .keyboardType(.numberPad)
                    DatePicker("Data urodzenia", selection: $dateOfBirth, displayedComponents: .date)
                        .environment(\.locale, Locale(identifier: "pl_PL"))
                }

                Section("Kontakt") {
                    TextField("Numer telefonu", text: $phoneNumber)
                        .keyboardType(.phonePad)
                    TextField("Adres e-mail", text: $email)
                        .keyboardType(.emailAddress)
                        .autocapitalization(.none)
                    TextField("Adres zamieszkania", text: $address)
                }
            }
            .navigationTitle("Edytuj profil")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Anuluj") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Zapisz") {
                        saveProfile()
                        dismiss()
                    }
                    .fontWeight(.semibold)
                    .disabled(firstName.isEmpty || lastName.isEmpty)
                }
            }
        }
        .onAppear { loadCurrentData() }
    }

    private func loadCurrentData() {
        firstName = patientVM.patient.firstName
        lastName = patientVM.patient.lastName
        dateOfBirth = patientVM.patient.dateOfBirth
        pesel = patientVM.patient.pesel
        phoneNumber = patientVM.patient.phoneNumber
        email = patientVM.patient.email
        address = patientVM.patient.address
    }

    private func saveProfile() {
        patientVM.patient = Patient(
            firstName: firstName,
            lastName: lastName,
            dateOfBirth: dateOfBirth,
            pesel: pesel,
            phoneNumber: phoneNumber,
            email: email,
            address: address
        )
        patientVM.save()
    }
}
