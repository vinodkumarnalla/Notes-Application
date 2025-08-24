//
//  DeleteNoteUseCase.swift
//  Notes
//
//  Created by vinod on 24/08/25.
//

import Foundation

class DeleteNoteUseCase : BaseUseCase<Note, Bool>{
    private let notesRepository: NotesRepository

        init(notesRepository: NotesRepository) {
            self.notesRepository = notesRepository
        }
    override func execute(_ input: Note) -> Bool {
        return notesRepository.deleteNote(input)
    }
}
