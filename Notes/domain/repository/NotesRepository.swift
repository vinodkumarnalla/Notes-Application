//
//  NotesRepository.swift
//  Notes
//
//  Created by vinod on 17/08/25.
//

import Foundation

protocol NotesRepository{
    
    func getNotes()-> [Note]
    
    func createNote(_ model: Note) -> Bool
    
    func deleteNote(_ model: Note )-> Bool
}
