//
//  TaskDetailsVC.swift
//  Taskly
//
//  Created by Deepak  on 09/04/26.
//

import UIKit

class TaskDetailsVC: UIViewController {
    
    //MARK: - IBOutlets
    @IBOutlet weak var taskName_TF: UITextField!
    @IBOutlet weak var taskDesc_TF: UITextField!
    @IBOutlet weak var taskPriority_TF: UITextField!
    @IBOutlet weak var taskDueDate_TF: UITextField!
    @IBOutlet weak var status_TF: UITextField!
    @IBOutlet weak var remark_SV: UIStackView!
    @IBOutlet weak var remark_TxtView: UITextView!
    
    //MARK: - Properties
    private var dropdownData = [DropdownDataModels]()
    var dropdownSelection: DropdownMenuOptions = .taskPriority
    var taskDetails: Task?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        taskData_Config()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        remarkTxtView_Config()
    }

    //MARK: - IBAction
    @IBAction func didTapNavBackBtn(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func didTapPriorityBtn(_ sender: UIButton) {
        priorityBtn_Config()
    }
    
    @IBAction func didTapStatusBtn(_ sender: UIButton) {
        statusBtn_Config()
    }
    
    @IBAction func didTapUpdateBtn(_ sender: UIButton) {
        updateBtn_Config()
    }
}

//MARK: - Btn Action Method
extension TaskDetailsVC{
    func priorityBtn_Config(){
        dropdownSelection = .taskPriority
        PriorityTaskList()
    }
    
    func statusBtn_Config(){
        dropdownSelection = .taskStatus
        taskStatusList()
    }
    
    func updateBtn_Config(){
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
        if !remark_SV.isHidden{
            guard let remark = remark_TxtView.text ,!remark.isEmpty else {
                ToastMessage.shared.showToast(message: "Please enter your remarks")
                return
            }
        }
        updateTask()
        self.navigationController?.popViewController(animated: true)
    }
}

//MARK: - Task Data Config
extension TaskDetailsVC{
    func taskData_Config(){
        guard let data = taskDetails else { return }
        taskName_TF.text = data.name
        taskDesc_TF.text = data.desc
        taskPriority_TF.text = data.priority
        status_TF.text = data.status
        taskDueDate_TF.text = data.date
    }
}

//MARK: - Remark TextView Config
extension TaskDetailsVC{
    func remarkTxtView_Config(){
        if status_TF.text == "Complete"{
            remark_SV.isHidden = false
        }else{
            remark_SV.isHidden = true
        }
    }
}

//MARK: - Update the Task
extension TaskDetailsVC{
    func updateTask(){
        guard let taskDetails = taskDetails else {
            print("Task details are missing")
            return
        }
        Task.update(
             taskDetails,
             name: taskName_TF.text,
             desc: taskDesc_TF.text,
             priority: taskPriority_TF.text,
             status: status_TF.text,
             date: taskDueDate_TF.text
         )
    }
}

//MARK: - Array List
extension TaskDetailsVC{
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
extension TaskDetailsVC{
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
extension TaskDetailsVC: DropDownDelegate{
    func selectedDropdownData(statusName: String?, statusId: Int?) {
        switch dropdownSelection{
        case .taskPriority:
            self.taskPriority_TF.text = statusName
        case .taskStatus:
            self.status_TF.text = statusName
            remarkTxtView_Config()
        }
    }
}
