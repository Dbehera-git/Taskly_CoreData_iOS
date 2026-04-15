//
//  DropdownDataModels.swift
//  Taskly
//
//  Created by Deepak  on 08/04/26.
//

import Foundation

struct DropdownDataModels{
    var statusName: String?
    var statusId: Int?
    
    init(statusName: String? = nil, statusId: Int? = nil) {
        self.statusName = statusName
        self.statusId = statusId
    }
}


enum DropdownMenuOptions{
    case taskPriority
    case taskStatus
}
