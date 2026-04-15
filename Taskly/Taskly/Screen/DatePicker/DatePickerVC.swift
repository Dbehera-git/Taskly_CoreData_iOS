//
//  DatePickerVC.swift
//  Taskly
//
//  Created by Deepak  on 08/04/26.
//

import UIKit

protocol DatePickerDelegate: AnyObject{
    func didUpdateDate(date: String)
}

class DatePickerVC: UIViewController {

    @IBOutlet weak var datePickerView: UIDatePicker!
    
    //MARK: - Properties
    var selectedDate = ""
    weak var delegate: DatePickerDelegate?
    var itsComefrom : DatePickerCategory = .futureDate
    var dateFormatValue : DateFormatString = .dd_MM_yyyy_slash
    
    override func viewDidLoad() {
        super.viewDidLoad()
        datePickerConfigure()
    }
    
    //MARK: - IBActions

    @IBAction func didTappedOkBtn(_ sender: UIButton) {
        okBtn_Config()
    }
    
    @IBAction func didTappedCancelBtn(_ sender: UIButton) {
        dismiss(animated: true)
    }

}


extension DatePickerVC{
    func okBtn_Config(){
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = dateFormatValue.rawValue
        let selectedDate = formatter.string(from: datePickerView.date)
        self.delegate?.didUpdateDate(date: selectedDate)
        self.dismiss(animated: true, completion: nil)
    }
}

// MARK: - DatePicker Configuration
extension DatePickerVC {
    func datePickerConfigure() {
        switch itsComefrom {
        case .futureDate:
            datePickerView.minimumDate = Date()
            datePickerView.maximumDate = nil
        }
        datePickerView.date = Date()
        
        if selectedDate != ""{
            let Requiredformatter = DateFormatter()
            Requiredformatter.dateFormat = dateFormatValue.rawValue
            if let convertedDate = Requiredformatter.date(from: selectedDate){
                datePickerView.date = convertedDate
            }
        }
    }
}
