//
//  ContentView.swift
//  Notes
//
//  Created by vinod on 16/08/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
            NavigationStack {
                VStack {
                    NotesListScreen()
                }
            }
        }
}

#Preview {
    ContentView()
}
