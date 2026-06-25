//
//  ContentView.swift
//  TravelQA
//

import SwiftUI

struct ContentView: View {
    @StateObject private var appState = AppState()

    var body: some View {
        TravelQATabView()
            .environmentObject(appState)
    }
}

#Preview {
    ContentView()
}
