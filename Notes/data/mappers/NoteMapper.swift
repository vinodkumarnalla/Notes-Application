//
//  NoteMapper.swift
//  Notes
//
//  Created by vinod on 23/08/25.
//

import Foundation

extension Note {
    init(from entity: NoteEntity) {
        self.id = entity.id ?? UUID()
        self.title = entity.title ?? ""
        self.description = entity.discription ?? ""
    }
}

extension NoteEntity {
    func update(from model: Note) {
        self.id = model.id
        self.title = model.title
        self.discription = model.description
    }
}
