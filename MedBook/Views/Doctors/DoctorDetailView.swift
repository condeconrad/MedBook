import SwiftUI

struct DoctorDetailView: View {
    let doctor: Doctor
    @EnvironmentObject private var appointmentVM: AppointmentViewModel
    @State private var showingBooking = false

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                doctorHeader
                    .padding(.bottom, 24)

                VStack(alignment: .leading, spacing: 20) {
                    aboutSection
                    availabilitySection
                }
                .padding(.horizontal)
            }
            .padding(.bottom, 100)
        }
        .navigationTitle(doctor.fullName)
        .navigationBarTitleDisplayMode(.inline)
        .safeAreaInset(edge: .bottom) {
            bookButton
        }
        .sheet(isPresented: $showingBooking) {
            BookAppointmentView(doctor: doctor)
                .environmentObject(appointmentVM)
        }
    }

    private var doctorHeader: some View {
        VStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(Color.accentColor.opacity(0.12))
                    .frame(width: 90, height: 90)
                Image(systemName: doctor.specialization.systemImage)
                    .font(.system(size: 38))
                    .foregroundStyle(Color.accentColor)
            }
            .padding(.top, 20)

            Text(doctor.fullName)
                .font(.title2)
                .fontWeight(.bold)

            Text(doctor.specialization.rawValue)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .padding(.horizontal, 12)
                .padding(.vertical, 5)
                .background(Color(.systemGray6))
                .clipShape(Capsule())

            HStack(spacing: 4) {
                Image(systemName: "star.fill")
                    .foregroundStyle(.yellow)
                Text(String(format: "%.1f", doctor.rating))
                    .fontWeight(.semibold)
            }
            .font(.subheadline)
        }
        .frame(maxWidth: .infinity)
    }

    private var aboutSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("O lekarzu")
                .font(.headline)
            Text(doctor.bio)
                .font(.body)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private var availabilitySection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Dostępne godziny")
                .font(.headline)
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 70))], spacing: 8) {
                ForEach(doctor.availableHours, id: \.self) { hour in
                    Text(hour)
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                        .background(Color.accentColor.opacity(0.08))
                        .foregroundStyle(Color.accentColor)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }
            }
        }
    }

    private var bookButton: some View {
        Button {
            showingBooking = true
        } label: {
            Label("Zarejestruj wizytę", systemImage: "calendar.badge.plus")
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.accentColor)
                .foregroundStyle(.white)
                .clipShape(RoundedRectangle(cornerRadius: 14))
                .padding(.horizontal)
                .padding(.bottom, 8)
        }
        .background(.regularMaterial)
    }
}
