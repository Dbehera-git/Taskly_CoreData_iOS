//
//  TaskFilterVC.swift
//  Taskly
//
//  Created by Deepak  on 14/04/26.
//

import UIKit

protocol TaskFilterVCDelegate: AnyObject{
    func filterTask(item: TaskFilterVC)
    func resetTask(item: TaskFilterVC)
}

class TaskFilterVC: UIViewController {
    
    //MARK: - IBOutlets
    @IBOutlet weak var filter_View: UIView!
    @IBOutlet weak var taskPriority_TF: UITextField!
    @IBOutlet weak var taskDueDate_TF: UITextField!
    @IBOutlet weak var taskStatus_TF: UITextField!
    
    //MARK: - Properties
    private var dropdownData = [DropdownDataModels]()
    var dropdownSelection: DropdownMenuOptions = .taskPriority
    weak var delegate: TaskFilterVCDelegate?
    var taskPriority: String?
    var taskDueDate: String?
    var taskStatus: String?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    //MARK: - Button Action
    @IBAction func didTapCancelBtn(_ sender: UIButton) {
        self.dismiss(animated: true)
    }
    
    @IBAction func didTapTaskPriorityBtn(_ sender: UIButton) {
        priorityBtn_Config()
    }
    
    @IBAction func didTapTaskDueDateBtn(_ sender: UIButton) {
        dueDateBtn_Config()
    }
    
    @IBAction func didTapTaskStatusBtn(_ sender: UIButton) {
        statusBtn_Config()
    }
    
    @IBAction func didTapResetBtn(_ sender: UIButton) {
        resetBtn_Config()
    }
    
    @IBAction func didTapFilterBtn(_ sender: UIButton) {
        filterBtn_Config()
    }
    
}

//MARK: - UI Setup
extension TaskFilterVC{
    func setupUI(){
        filter_View.layer.cornerRadius = 20
        filter_View.layer.maskedCorners = [.layerMinXMinYCorner,.layerMaxXMinYCorner]
    }
}

//MARK: - Btn Action Method
extension TaskFilterVC{
    func priorityBtn_Config(){
        dropdownSelection = .taskPriority
        PriorityTaskList()
    }
    
    func dueDateBtn_Config(){
        routeToDatePicker(itscomefromdate: .futureDate)
    }
    
    func statusBtn_Config(){
        dropdownSelection = .taskStatus
        taskStatusList()
    }
    
    func resetBtn_Config(){
        self.dismiss(animated: true) {
            self.delegate?.filterTask(item: self)
        }
    }
    
    func filterBtn_Config(){
        guard let priority = taskPriority_TF.text, !priority.isEmpty else {
            ToastMessage.shared.showToast(message: "Select task priority")
            return
        }
        
        guard let date = taskDueDate_TF.text, !date.isEmpty else {
            ToastMessage.shared.showToast(message: "Select due date")
            return
        }
        
        guard let status = taskStatus_TF.text, !status.isEmpty else {
            ToastMessage.shared.showToast(message: "Select status")
            return
        }
        self.dismiss(animated: true) {
            self.delegate?.filterTask(item: self)
        }
    }
}


//MARK: - Array List
extension TaskFilterVC{
    func PriorityTaskList(){
        self.dropdownData.removeAll()
        self.dropdownData.append(DropdownDataModels(statusName: "Low", statusId: 0))
        self.dropdownData.append(DropdownDataModels(statusName: "Medium", statusId: 1))
        self.dropdownData.append(DropdownDataModels(statusName: "High", statusId: 2))
        self.dropdownData.append(DropdownDataModels(statusName: "Critical", statusId: 3))
        self.navigateToDropdown(data: dropdownData)
    }
    
    func taskStatusList(){
        self.dropdownData.removeAll()
        self.dropdownData.append(DropdownDataModels(statusName: "Open", statusId: 0))
        self.dropdownData.append(DropdownDataModels(statusName: "In progress", statusId: 1))
        self.dropdownData.append(DropdownDataModels(statusName: "Hold", statusId: 2))
        self.dropdownData.append(DropdownDataModels(statusName: "Complete", statusId: 3))
        self.navigateToDropdown(data: dropdownData)
    }
    
}

//MARK: - DropDown Config
extension TaskFilterVC{
    func navigateToDropdown(data: [DropdownDataModels]) {
        let vc                      = DropDownVC()
        vc.delegate                 = self
        vc.modalTransitionStyle     = .crossDissolve
        vc.modalPresentationStyle   = .overFullScreen
        vc.dropdownDataArray        = data
        self.present(vc, animated: true)
    }
}

//MARK: - DropDown Delegate Method
extension TaskFilterVC: DropDownDelegate{
    func selectedDropdownData(statusName: String?, statusId: Int?) {
        switch dropdownSelection{
        case .taskPriority:
            self.taskPriority_TF.text = statusName
            self.taskPriority = statusName
        case .taskStatus:
            self.taskStatus_TF.text = statusName
            self.taskStatus = statusName
        }
    }
}

//MARK: - Date Picker Config
extension TaskFilterVC{
    func routeToDatePicker(itscomefromdate: DatePickerCategory = .futureDate){
        let vc = DatePickerVC()
        vc.modalTransitionStyle     = .crossDissolve
        vc.modalPresentationStyle   = .overFullScreen
        vc.delegate                 = self
        vc.itsComefrom              = itscomefromdate
        self.present(vc, animated: true)
    }
}

//MARK: - Date Picker Delegate Method
extension TaskFilterVC: DatePickerDelegate{
    func didUpdateDate(date: String) {
        self.taskDueDate_TF.text = date
        self.taskDueDate = date
    }
}
