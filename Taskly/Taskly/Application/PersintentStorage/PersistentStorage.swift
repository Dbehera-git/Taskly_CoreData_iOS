//
//  PersistentStorage.swift
//  Taskly
//
//  Created by Deepak  on 10/04/26.
//

import Foundation
import CoreData

 class PersistentStorage{
    
    static let shared = PersistentStorage()
    
    
    
    lazy var persistentContainer: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "Taskly")
        container.loadPersistentStores(completionHandler: { (storeDescription, error) in
            if let error = error as NSError? {
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        })
        return container
    }()
     
     var context: NSManagedObjectContext {
         return persistentContainer.viewContext
     }


    func saveContext () {
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                let nserror = error as NSError
                fatalError("Unresolved error \(nserror), \(nserror.userInfo)")
            }
        }
    }
     
     
     func delete(_ object: NSManagedObject) {
         context.delete(object)
         saveContext()
     }
     
     func fetch<T: NSManagedObject>(_ type: T.Type, predicate: NSPredicate? = nil, sort: [NSSortDescriptor]? = nil) -> [T] {
         let request = NSFetchRequest<T>(entityName: String(describing: T.self))
         request.predicate = predicate
         request.sortDescriptors = sort
         
         do {
             return try context.fetch(request)
         } catch {
             print("Fetch failed for \(T.self): \(error)")
             return []
         }
     }
}
