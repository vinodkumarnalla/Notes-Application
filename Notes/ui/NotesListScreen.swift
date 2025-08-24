//
//  NotesListScreen.swift
//  Notes
//
//  Created by vinod on 16/08/25.
//


import SwiftUI

struct NotesListScreen: View {
    @StateObject var notesViewModel = NotesViewModel()
    @State private var navigateToAddNote = false
    
    
    var body: some View {
        VStack {
            switch notesViewModel.appState {
            case .loading:
                ProgressView("Loading...")
                
            case .success(let notes):
                
                NavigationStack {
                    ZStack(alignment: .bottomTrailing) {
                        List(notes) { note in
                            NavigationLink(destination: NoteDetailsScreen(note: note)) {
                                Text(note.title)
                            }
                        }
                        NavigationLink(destination: AddNotesScreen(), isActive: $navigateToAddNote) {
                            EmptyView()
                        }
                        .hidden()
                        Button(action: {
                            navigateToAddNote = true
                        }) {
                            Image(systemName: "plus")
                                .font(.title)
                                .foregroundColor(.white)
                                .padding()
                                .background(Color.blue)
                                .clipShape(Circle())
                                .shadow(radius: 4)
                        }
                        .padding()
                    }
                }
                
            case .error(let message):
                Text("Error: \(message)")
                    .foregroundColor(.red)
            }
        }
        .onAppear {
            notesViewModel.fetchNotes()
        }
    }
}
