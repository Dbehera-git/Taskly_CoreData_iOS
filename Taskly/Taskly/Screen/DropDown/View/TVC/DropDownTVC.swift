//
//  DropDownTVC.swift
//  Taskly
//
//  Created by Deepak  on 08/04/26.
//

import UIKit

class DropDownTVC: UITableViewCell {
    
    @IBOutlet weak var statusName_Lbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    static var identifier = "DropDownTVC"
    static func nib() -> UINib{
        return UINib(nibName: identifier, bundle: nil)
    }
    
}
