//
//  ViewController.swift
//  Taskly
//
//  Created by Deepak  on 04/04/26.
//

import UIKit

class ViewController: UIViewController {
    
    //MARK: - IBOutlets
    @IBOutlet weak var taskCount_Lbl: UILabel!
    @IBOutlet weak var myTask_TV: UITableView!
    @IBOutlet weak var noTaskFound_Lbl: UILabel!
    
    
    //MARK: - Properties
    var taskListArray: [Task] = []
     
    override func viewDidLoad() {
        super.viewDidLoad()
        tableViewSetup()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.fetchTask()
    }
    
    //MARK: - IBActions
    @IBAction func didTapAddTaskBtn(_ sender: UIButton){
        addTaskBtn_Config()
    }
    
    @IBAction func didTapFilterBtn(_ sender: UIButton){
        filterBtn_Config()
    }
}

//MARK: - Btn Action Method
extension ViewController{
    func addTaskBtn_Config(){
        let vc = NewTaskVC()
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    func filterBtn_Config(){
        let vc = TaskFilterVC()
        vc.delegate = self
        vc.modalTransitionStyle = .crossDissolve
        vc.modalPresentationStyle = .overFullScreen
        self.present(vc, animated: true)
    }
}

//MARK: - Table View Setup
extension ViewController: UITableViewDataSource, UITableViewDelegate{
    func tableViewSetup(){
        myTask_TV.delegate = self
        myTask_TV.dataSource = self
        myTask_TV.register(TaskTVC.nib(), forCellReuseIdentifier: TaskTVC.identifier)
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return taskListArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: TaskTVC.identifier, for: indexPath) as? TaskTVC else { return UITableViewCell() }
        let data = taskListArray[indexPath.row]
        cell.taskName_Lbl.text = data.name
        cell.taskDesc_Lbl.text = data.desc
        cell.taskPriority_Lbl.text = data.priority
        cell.taskStatus_Lbl.text = data.status
        cell.taskDueDate_Lbl.text = data.date
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let data = taskListArray[indexPath.row]
        let vc = TaskDetailsVC()
        vc.taskDetails = data
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    // MARK: - Swipe to Delete
    func tableView(_ tableView: UITableView,
                   commit editingStyle: UITableViewCell.EditingStyle,
                   forRowAt indexPath: IndexPath) {
        let taskToDelete = taskListArray[indexPath.row]
        if editingStyle == .delete {
            // Delete from Core Data
            Task.delete(taskToDelete)
            
            // Remove from local array
            taskListArray.remove(at: indexPath.row)
            
            // Delete row with animation
            tableView.deleteRows(at: [indexPath], with: .automatic)
            
            // Update UI
            fetchTask()
        }
    }
}

//MARK: - Fetch Task Data
extension ViewController{
    func fetchTask(){
       let totalTask = Task.fetch()
        updateUI(totalTask)
    }
    
    func updateUI(_ taskArray: [Task]){
        self.taskListArray = taskArray
            if taskListArray.count > 0 {
                taskCount_Lbl.text = taskListArray.count == 1
                    ? "1 Task"
                    : "\(taskListArray.count) Tasks"
                noTaskFound_Lbl.isHidden = true
                myTask_TV.isHidden = false
            } else {
                taskCount_Lbl.text = "No Task"
                noTaskFound_Lbl.isHidden = false
                myTask_TV.isHidden = true
            }
            myTask_TV.reloadData()
        }
}

//MARK: - Delegate Method
extension ViewController: TaskFilterVCDelegate{
    
    func filterTask(item: TaskFilterVC) {
        let totalTask = Task.fetch()
        taskListArray = totalTask.filter { task in
                  if let priority = item.taskPriority, !priority.isEmpty, task.priority != priority {
                      return false
                  }
                  if let dueDate = item.taskDueDate, !dueDate.isEmpty, task.date != dueDate {
                      return false
                  }
                  if let status = item.taskStatus, !status.isEmpty, task.status != status {
                      return false
                  }
                  return true
              }
        updateUI(taskListArray)
        
    }
    
    func resetTask(item: TaskFilterVC) {
        item.taskPriority = ""
        item.taskStatus = ""
        item.taskDueDate = ""
        let totalTask = Task.fetch()
        taskListArray = totalTask.filter { task in
                  if let priority = item.taskPriority, !priority.isEmpty, task.priority != priority {
                      return false
                  }
                  if let dueDate = item.taskDueDate, !dueDate.isEmpty, task.date != dueDate {
                      return false
                  }
                  if let status = item.taskStatus, !status.isEmpty, task.status != status {
                      return false
                  }
                  return true
              }
        updateUI(taskListArray)

    }
}


