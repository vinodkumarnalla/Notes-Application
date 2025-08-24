//
//  NotesRepositoryImpl.swift
//  Notes
//
//  Created by vinod on 17/08/25.
//

import Foundation
import CoreData

class NotesRepositoryImpl: NotesRepository{
    private let context: NSManagedObjectContext

    init(context: NSManagedObjectContext = PersistenceController.shared.context) {
            self.context = context
        }

    func getNotes() -> [Note] {
            let request: NSFetchRequest<NoteEntity> = NoteEntity.fetchRequest()

            do {
                let notes = try context.fetch(request)
                return notes.map { Note(from: $0) }
            } catch {
                print("Fetch failed: \(error)")
                return []
            }
        }
    
    func createNote(_ model: Note) -> Bool {
           let note = NoteEntity(context: context)
           note.update(from: model)

           do {
               try context.save()
               return true
           } catch {
               print("Save failed: \(error)")
               return false
           }
       }
    
    func deleteNote(_ model: Note) -> Bool {
        let fetchRequest: NSFetchRequest<NoteEntity> = NoteEntity.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "id == %@", model.id as CVarArg)

        do {
            if let entityToDelete = try context.fetch(fetchRequest).first {
                context.delete(entityToDelete)
                try context.save()
                return true
            } else {
                print("Note not found in context.")
                return false
            }
        } catch {
            print("Delete failed: \(error)")
            return false
        }
    }

}
