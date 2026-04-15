//
//  Task+CoreDataProperties.swift
//  Taskly
//
//  Created by Deepak  on 10/04/26.
//
//

public import Foundation
public import CoreData


public typealias TaskCoreDataPropertiesSet = NSSet

extension Task {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Task> {
        return NSFetchRequest<Task>(entityName: "Task")
    }

    @NSManaged public var date: String?
    @NSManaged public var desc: String?
    @NSManaged public var name: String?
    @NSManaged public var priority: String?
    @NSManaged public var status: String?

}

extension Task : Identifiable {

}
