//
//  ContentView.swift
//  LearnNavigation
//
//  Created by Weerawut Chaiyasomboon on 03/08/2568.
//

import SwiftUI

enum AppScreen: Hashable, Identifiable, CaseIterable {
    case patients
    case doctors
    
    var id: AppScreen { self }
}

extension AppScreen {
    @ViewBuilder
    var label: some View {
        switch self {
        case .patients:
            Label("Patients", systemImage: "heart")
        case .doctors:
            Label("Doctors", systemImage: "star")
        }
    }
    
    @ViewBuilder
    var destination: some View {
        switch self {
        case .patients:
            PatientNavigationStack()
        case .doctors:
            DoctorNavigationStack()
        }
    }
}

struct PatientDashboardScreen: View {
    @Environment(\.navigate) var navigate
    
    var body: some View {
        Button("Go to Patient List") {
            navigate(.patient(.list))
        }
    }
}

struct PatientNavigationStack: View {
    @State private var routes: [PatientRoute] = []
    
    var body: some View {
        NavigationStack(path: $routes) {
            PatientDashboardScreen()
                .navigationDestination(for: PatientRoute.self) { route in
                    route.destination
                }
        }
        .environment(\.navigate, NavigateAction(action: { route in
            if case let .patient(patientRoute) = route {
                routes.append(patientRoute)
            }
        }))
    }
}

struct DoctorDashboardScreen: View {
    @Environment(\.navigate) var navigate
    
    var body: some View {
        Button("Go to Doctor List") {
            navigate(.doctor(.list))
        }
    }
}

struct DoctorNavigationStack: View {
    @State private var routes: [DoctorRoute] = []
    
    var body: some View {
        NavigationStack(path: $routes) {
            DoctorDashboardScreen()
                .navigationDestination(for: DoctorRoute.self) { route in
                    route.destination
                }
        }
        .environment(\.navigate, NavigateAction(action: { route in
            if case let .doctor(doctorRoute) = route {
                routes.append(doctorRoute)
            }
        }))
    }
}

struct Patient: Hashable {
    let name: String
}

struct Doctor: Hashable {
    let name: String
}

enum PatientRoute: Hashable {
    case list
    case create
    case detail(Patient)
    
    @ViewBuilder
    var destination: some View {
        switch self {
        case .list:
            Text("List of Patients")
        case .create:
            Text("Create a Patient")
        case .detail(let patient):
            Text("Detail of Patient: \(patient.name)")
        }
    }
}

enum DoctorRoute: Hashable {
    case list
    case create
    case detail(Doctor)
    
    @ViewBuilder
    var destination: some View {
        switch self {
        case .list:
            Text("List of Doctors")
        case .create:
            Text("Create a Doctor")
        case .detail(let doctor):
            Text("Detail of Doctor: \(doctor.name)")
        }
    }
}

enum Route: Hashable {
    case patient(PatientRoute)
    case doctor(DoctorRoute)
    
    @ViewBuilder
    var destination: some View {
        switch self {
        case .patient(let patientRoute):
            patientRoute.destination
        case .doctor(let doctorRoute):
            doctorRoute.destination
        }
    }
}

struct NavigateAction {
    typealias Action = (Route) -> Void
    let action: Action
    func callAsFunction(_ route: Route) {
        action(route)
    }
}

struct NavigationEnvironmentKey: EnvironmentKey {
    static var defaultValue: NavigateAction = NavigateAction { _ in }
}

extension EnvironmentValues {
    var navigate: (NavigateAction) {
        get { self[NavigationEnvironmentKey.self] }
        set { self[NavigationEnvironmentKey.self] = newValue }
    }
}

struct ContentView: View {
    @Binding var selection: AppScreen?
    
    var body: some View {
        TabView(selection: $selection) {
            ForEach(AppScreen.allCases) { screen in
                screen.destination
                    .tag(screen as AppScreen?)
                    .tabItem { screen.label }
            }
        }
    }
}

//For Preview Only
struct ContentViewContainer: View {
    @State var selection: AppScreen?
    
    var body: some View {
        ContentView(selection: $selection)
    }
}

#Preview {
    ContentViewContainer()
}
