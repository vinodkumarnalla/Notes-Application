//
//  AddNotesScreen.swift
//  Notes
//
//  Created by vinod on 16/08/25.
//

import Foundation
import SwiftUI

struct AddNotesScreen: View{
    @StateObject var notesViewModel = NotesViewModel()
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
                   Text("note_form_title")
                       .font(.largeTitle)
                       .padding(.horizontal)
                       .bold()

                   TextField("note_title_placeholder", text: $notesViewModel.title)
                       .textFieldStyle(RoundedBorderTextFieldStyle())
                       .padding(.horizontal)

                   TextField("note_description_placeholder", text: $notesViewModel.description, axis: .vertical)
                       .lineLimit(3...6)
                       .textFieldStyle(RoundedBorderTextFieldStyle())
                       .padding(.horizontal)

                   Button(action: notesViewModel.saveNotes) {
                       Text("save_button_title")
                           .frame(maxWidth: .infinity)
                           .padding()
                           .background(Color.blue)
                           .foregroundColor(.white)
                           .cornerRadius(10)
                   }
                   .padding(.horizontal)
                   .padding(.top, 10)
                   Spacer()
               }.onReceive(notesViewModel.$didSaveNote) { didSave in
                     if didSave {
                        dismiss()
                    }
                }
               .padding(.top)
        
    }
}
