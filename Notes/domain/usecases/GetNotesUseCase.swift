//
//  GetNotesUseCase.swift
//  Notes
//
//  Created by vinod on 17/08/25.
//

import Foundation

class GetNotesUseCase : BaseUseCase<Void, [Note]>{
    private let notesRepository: NotesRepository

        init(notesRepository: NotesRepository) {
            self.notesRepository = notesRepository
        }
    override func execute(_ input: Void) -> [Note] {
        return notesRepository.getNotes()
    }
}
