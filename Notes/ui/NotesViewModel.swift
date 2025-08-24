//
//  NotesViewModel.swift
//  Notes
//
//  Created by vinod on 16/08/25.
//

import Foundation
import UIKit

class NotesViewModel: ObservableObject {
       private let repository: NotesRepository = NotesRepositoryImpl()
        private let getNotesUseCase: GetNotesUseCase
        private let createNoteUseCase: CreateNoteUseCase
    private let deleteNoteUseCase: DeleteNoteUseCase

        init() {
            self.getNotesUseCase = GetNotesUseCase(notesRepository: repository)
            self.createNoteUseCase = CreateNoteUseCase(notesRepository: repository)
            self.deleteNoteUseCase = DeleteNoteUseCase(notesRepository: repository)
        }
    
    @Published var appState: AppState<[Note]> = .loading
    
    @Published var title: String = ""
    @Published var description: String = ""
    @Published var didSaveNote = false

    
    func fetchNotes() {
        let notes = getNotesUseCase.execute(())
        DispatchQueue.main.async {
            self.appState = .success(notes)
        }
    }
    
    func saveNotes(){
        let note = Note(title :  self.title, description:  self.description)
        let result = createNoteUseCase.execute(note)
        if result {
         didSaveNote = true
        }
        
    }
    
    func delete(note:Note){
        deleteNoteUseCase.execute(note)
    }
}

