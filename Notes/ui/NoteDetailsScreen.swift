//
//  NoteDetailsScreen.swift
//  Notes
//
//  Created by vinod on 16/08/25.
//

import Foundation
import SwiftUI

struct NoteDetailsScreen: View {
    let note: Note

    @Environment(\.presentationMode) private var presentationMode
    @State private var showDeleteAlert = false
    @StateObject var notesViewModel = NotesViewModel()

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(note.title)
                .font(.title)
                .bold()

            Text(note.description)
                .font(.body)
        }
        .padding([.top, .leading, .trailing], 20)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .navigationTitle("Note Detail")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: {
                    showDeleteAlert = true
                }) {
                    Image(systemName: "trash")
                        .foregroundColor(.red)
                }
            }
        }
        .alert("Delete Note?", isPresented: $showDeleteAlert) {
            Button("Delete", role: .destructive) {
                deleteNote()
            }
            Button("Cancel", role: .cancel) { }
        } message: {
            Text("Are you sure you want to delete this note?")
        }
    }

    private func deleteNote() {
        notesViewModel.delete(note: note)
        presentationMode.wrappedValue.dismiss()
    }
}

