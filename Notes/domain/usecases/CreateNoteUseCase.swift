//
//  CreateNoteUseCase.swift
//  Notes
//
//  Created by vinod on 23/08/25.
//

import Foundation


class CreateNoteUseCase : BaseUseCase<Note, Bool>{
    private let notesRepository: NotesRepository

        init(notesRepository: NotesRepository) {
            self.notesRepository = notesRepository
        }
    override func execute(_ input: Note) -> Bool {
        return notesRepository.createNote(input)
    }
}
