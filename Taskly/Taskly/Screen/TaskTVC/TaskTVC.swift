//
//  TaskTVC.swift
//  Taskly
//
//  Created by Deepak  on 09/04/26.
//

import UIKit

class TaskTVC: UITableViewCell {
    
    //MARK: - IBOutlets
    
    @IBOutlet weak var taskName_Lbl: UILabel!
    @IBOutlet weak var taskDesc_Lbl: UILabel!
    @IBOutlet weak var taskPriority_Lbl: UILabel!
    @IBOutlet weak var taskStatus_Lbl: UILabel!
    @IBOutlet weak var taskDueDate_Lbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
    }
}

extension TaskTVC{
    static let identifier = "TaskTVC"
    static func nib() -> UINib{
        return UINib(nibName: identifier, bundle: nil)
    }
}
