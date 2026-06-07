import SwiftUI

struct MainTabView: View {
    @StateObject private var doctorVM = DoctorViewModel()
    @StateObject private var appointmentVM = AppointmentViewModel()
    @StateObject private var patientVM = PatientViewModel()

    var body: some View {
        TabView {
            DoctorsListView()
                .environmentObject(doctorVM)
                .environmentObject(appointmentVM)
                .tabItem {
                    Label("Lekarze", systemImage: "stethoscope")
                }

            AppointmentsListView()
                .environmentObject(appointmentVM)
                .tabItem {
                    Label("Wizyty", systemImage: "calendar")
                }

            ProfileView()
                .environmentObject(patientVM)
                .tabItem {
                    Label("Profil", systemImage: "person.fill")
                }
        }
    }
}
