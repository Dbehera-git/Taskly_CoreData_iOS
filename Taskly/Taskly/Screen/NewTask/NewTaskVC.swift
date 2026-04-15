//
//  NewTaskVC.swift
//  Taskly
//
//  Created by Deepak  on 07/04/26.
//

import UIKit

class NewTaskVC: UIViewController {
    
    //MARK: - IBOutlets
    @IBOutlet weak var taskNameTitle_Lbl: UILabel!
    @IBOutlet weak var taskName_TF: UITextField!
    @IBOutlet weak var taskDesc_TF: UITextField!
    @IBOutlet weak var taskPriorityTitle_Lbl: UILabel!
    @IBOutlet weak var taskPriority_TF: UITextField!
    @IBOutlet weak var dueDateTitle_Lbl: UILabel!
    @IBOutlet weak var taskDueDate_TF: UITextField!
    @IBOutlet weak var statusTitle_Lbl: UILabel!
    @IBOutlet weak var status_TF: UITextField!
    
    //MARK: - Properties
    private var dropdownData = [DropdownDataModels]()
    var dropdownSelection: DropdownMenuOptions = .taskPriority
    
    override func viewDidLoad() {
        super.viewDidLoad()
        initialSetup()
    }
    
    //MARK: - IBActions
    
    @IBAction func didTapNavBackBtn(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func didTapPriorityBtn(_ sender: UIButton) {
        priorityBtn_Config()
    }
    
    @IBAction func didTapDateBtn(_ sender: UIButton) {
        dueDateBtn_Config()
    }
    
    @IBAction func didTapStatusBtn(_ sender: UIButton) {
        statusBtn_Config()
    }
    
    @IBAction func didTapTaskSaveBtn(_ sender: UIButton) {
        saveTaskBtn_Config()
    }
    
}

//MARK: - Initial Setup
extension NewTaskVC{
    func initialSetup(){
        attributeTitleSetup()
    }
    
    func attributeTitleSetup() {
        let labelsAndTitles: [(UILabel, String)] = [
            (taskNameTitle_Lbl,     "Name"),
            (taskPriorityTitle_Lbl, "Priority"),
            (dueDateTitle_Lbl, "Due Date"),
            (statusTitle_Lbl,  "Status")
        ]
        for (label, title) in labelsAndTitles {
            label.attributedText = AttributeText.attributeStringConveter(mainString: title)
        }
    }
}

//MARK: - Btn Action Method
extension NewTaskVC{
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
    
    func saveTaskBtn_Config(){
        guard let name = taskName_TF.text, !name.isEmpty else {
            ToastMessage.shared.showToast(message: "Enter task name")
            return
        }
        
        guard let priority = taskPriority_TF.text, !priority.isEmpty else {
            ToastMessage.shared.showToast(message: "Select task priority")
            return
        }
        
        guard let date = taskDueDate_TF.text, !date.isEmpty else {
            ToastMessage.shared.showToast(message: "Select due date")
            return
        }
        
        guard let status = status_TF.text, !status.isEmpty else {
            ToastMessage.shared.showToast(message: "Select status")
            return
        }
        createTask()
    }
}

//MARK: - Array List
extension NewTaskVC{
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
extension NewTaskVC{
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
extension NewTaskVC: DropDownDelegate{
    func selectedDropdownData(statusName: String?, statusId: Int?) {
        switch dropdownSelection{
        case .taskPriority:
            self.taskPriority_TF.text = statusName
        case .taskStatus:
            self.status_TF.text = statusName
        }
    }
}

//MARK: - Date Picker Config
extension NewTaskVC{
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
extension NewTaskVC: DatePickerDelegate{
    func didUpdateDate(date: String) {
        self.taskDueDate_TF.text = date
    }
}

//MARK: - Create Task
extension NewTaskVC{
    func createTask(){
        Task.create(
            name: taskName_TF.text ?? "",
            desc: taskDesc_TF.text ?? "",
            priority: taskPriority_TF.text ?? "",
            status: status_TF.text ?? "",
            date: taskDueDate_TF.text ?? ""
        )
        PersistentStorage.shared.saveContext()
        self.navigationController?.popViewController(animated: true)
    }
    
   
    
}

