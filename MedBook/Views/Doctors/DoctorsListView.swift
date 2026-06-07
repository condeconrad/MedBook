import SwiftUI

struct DoctorsListView: View {
    @EnvironmentObject private var doctorVM: DoctorViewModel
    @EnvironmentObject private var appointmentVM: AppointmentViewModel

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                specializationFilter
                    .padding(.horizontal)
                    .padding(.vertical, 8)

                if doctorVM.filteredDoctors.isEmpty {
                    emptyState
                } else {
                    doctorList
                }
            }
            .navigationTitle("MedBook")
            .navigationBarTitleDisplayMode(.large)
            .searchable(text: $doctorVM.searchText, prompt: "Szukaj lekarza...")
        }
    }

    private var specializationFilter: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                FilterChip(
                    title: "Wszyscy",
                    isSelected: doctorVM.selectedSpecialization == nil
                ) {
                    doctorVM.selectedSpecialization = nil
                }

                ForEach(Specialization.allCases) { spec in
                    FilterChip(
                        title: spec.rawValue,
                        isSelected: doctorVM.selectedSpecialization == spec
                    ) {
                        doctorVM.selectedSpecialization = doctorVM.selectedSpecialization == spec ? nil : spec
                    }
                }
            }
        }
    }

    private var doctorList: some View {
        List {
            ForEach(doctorVM.filteredDoctors) { doctor in
                NavigationLink(destination: DoctorDetailView(doctor: doctor)
                    .environmentObject(appointmentVM)) {
                    DoctorRowView(doctor: doctor)
                }
                .listRowSeparator(.hidden)
                .listRowInsets(EdgeInsets(top: 4, leading: 16, bottom: 4, trailing: 16))
            }
        }
        .listStyle(.plain)
    }

    private var emptyState: some View {
        VStack(spacing: 16) {
            Spacer()
            Image(systemName: "magnifyingglass")
                .font(.system(size: 48))
                .foregroundStyle(.secondary)
            Text("Brak wyników")
                .font(.title3)
                .fontWeight(.semibold)
            Text("Spróbuj zmienić filtry lub wyszukiwaną frazę.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            Spacer()
        }
        .padding()
    }
}

struct FilterChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.caption)
                .fontWeight(.medium)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(isSelected ? Color.accentColor : Color(.systemGray6))
                .foregroundStyle(isSelected ? .white : .primary)
                .clipShape(Capsule())
        }
        .buttonStyle(.plain)
    }
}

struct DoctorRowView: View {
    let doctor: Doctor

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                Circle()
                    .fill(Color.accentColor.opacity(0.12))
                    .frame(width: 52, height: 52)
                Image(systemName: doctor.specialization.systemImage)
                    .font(.system(size: 22))
                    .foregroundStyle(Color.accentColor)
            }

            VStack(alignment: .leading, spacing: 3) {
                Text(doctor.fullName)
                    .font(.headline)
                Text(doctor.specialization.rawValue)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .font(.caption2)
                        .foregroundStyle(.yellow)
                    Text(String(format: "%.1f", doctor.rating))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            Spacer()
        }
        .padding(.vertical, 6)
        .padding(.horizontal, 12)
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .shadow(color: .black.opacity(0.06), radius: 4, x: 0, y: 2)
    }
}
