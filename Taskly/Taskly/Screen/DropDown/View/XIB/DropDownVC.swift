//
//  DropDownVC.swift
//  Taskly
//
//  Created by Deepak  on 08/04/26.
//

import UIKit

protocol DropDownDelegate: AnyObject{
    func selectedDropdownData(statusName: String?,statusId: Int?)
}

class DropDownVC: UIViewController {
    
    //MARK: - IBOutlets
    @IBOutlet weak var dropDown_TV: UITableView!
    @IBOutlet weak var noDataFound_Lbl: UILabel!
    @IBOutlet weak var tableViewheight: NSLayoutConstraint!
    
    //MARK: - Properties
    var dropdownDataArray = [DropdownDataModels]()
    var tempArray = [DropdownDataModels]()
    weak var delegate: DropDownDelegate?

    override func viewDidLoad() {
        super.viewDidLoad()
        pageConfigure()
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        if touches.first?.view == self.view{
            dismiss(animated: true)
        }
    }
    
}

extension DropDownVC{
    func pageConfigure(){
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            /*
             here tempArray is taken special  for the searchBar user type on searchbar
            then it wil filter and return the contained/ matched data and
             update the dropdownDataArrawy so there new data will display on TV
            tempArray has all the data
            */
            self.tempArray = self.dropdownDataArray
            self.noDataFound_Lbl.isHidden = true
            dropDown_TV.register(DropDownTVC.nib(), forCellReuseIdentifier: DropDownTVC.identifier)
            dropDown_TV.delegate = self
            dropDown_TV.dataSource = self
            
            if self.dropdownDataArray.count > 0 {
                let height = dropdownDataArray.count * 40
                height > 450 ? (self.tableViewheight.constant =  CGFloat(450)) : (self.tableViewheight.constant =  CGFloat(height))
                self.noDataFound_Lbl.isHidden = true
            }else{
                self.tableViewheight.constant = CGFloat(0)
                self.noDataFound_Lbl.isHidden = false
            }
            self.dropDown_TV.reloadData()
        }
    }
}

//MARK:  - TableView Delegate Methods
extension DropDownVC: UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return dropdownDataArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: DropDownTVC.identifier, for: indexPath) as? DropDownTVC else
                         { return UITableViewCell()}
        cell.selectionStyle = .none
        let data = self.dropdownDataArray[indexPath.row]
        cell.statusName_Lbl.text = data.statusName ?? ""
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let selectedData = self.dropdownDataArray[indexPath.row]
        DispatchQueue.main.async { [weak self] in
            guard let self = self else {return}
            self.delegate?.selectedDropdownData(
                statusName: selectedData.statusName,
                statusId: selectedData.statusId
            )
            self.dismiss(animated: true)
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 40
    }
}
