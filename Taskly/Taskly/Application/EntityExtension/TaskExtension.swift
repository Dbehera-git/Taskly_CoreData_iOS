//
//  TaskExtension.swift
//  Taskly
//
//  Created by Deepak  on 10/04/26.
//

import Foundation
import CoreData

//MARK: Task logic for coreData like Create,Read,update and Delete
extension Task{
    
    //MARK: - Create
    static func create(name: String,desc: String,priority: String,status: String,date: String){
        let context = PersistentStorage.shared.context
        let task = Task(context: context)
        task.name = name
        task.desc = desc
        task.priority = priority
        task.status = status
        task.date = date
        PersistentStorage.shared.saveContext()
    }
    
    //MARK: - Read
    static func fetch() -> [Task]{
        return PersistentStorage.shared.fetch(Task.self)
    }
    
    //MARK: - Update
    static func update(_ task: Task, name: String? = nil,desc: String? = nil,priority: String? = nil,status: String? = nil,date: String? = nil){
        if let name     = name { task.name = name }
        if let desc     = desc { task.desc = desc }
        if let priority = priority { task.priority = priority }
        if let status   = status { task.status = status }
        if let date     = date { task.date = date }
        PersistentStorage.shared.saveContext()
    }
    
    //MARK: - Delete
    static func delete(_ task: Task){
        PersistentStorage.shared.delete(task)
    }
    
    static func deleteAll(){
        let context = PersistentStorage.shared.context
        let request: NSFetchRequest<NSFetchRequestResult> = Task.fetchRequest()
        let deleteRequest = NSBatchDeleteRequest(fetchRequest: request)
        do{
            try context.execute(deleteRequest)
            PersistentStorage.shared.saveContext()
        }catch{
            print("Failed to delete Task data: \(error)")
        }
    }
    
}
