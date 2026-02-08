//
//  NewTaskView.swift
//  ToDoList
//
//  Created by Abdalqader Alwahsh on 25/11/2025.
//

import UIKit

class NewTaskModalView: UIView {

    @IBOutlet private weak var descriptionTextView: UITextView!
    
    @IBOutlet private weak var submitButton: UIButton!
    @IBOutlet private weak var categoryPickerView: UIPickerView!
    
    @IBOutlet private var contentView: UIView!
    var viewController: HomeViewController!
    weak var delegate: NewTaskViewControllerDelegate?
    
    private var task: Task?
    
    init(frame: CGRect, task: Task? = nil ){
        super.init(frame: frame)
        self.task = task
        initSubViews()
        
        
    }
    
    
    // hello validation
    
   
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    var caption: String? {
        get { return descriptionTextView.text }
        set { descriptionTextView.text = newValue }
    }
    
    var captionColor: UIColor? {
        get { return descriptionTextView.textColor }
        set { descriptionTextView.textColor = newValue }
    }
    
    
    
    
    func initSubViews() {
        
        let nib = UINib(nibName: "NewTaskModalView", bundle: nil)
        nib.instantiate(withOwner: self, options: nil)
        descriptionTextView.layer.cornerRadius = 8
        descriptionTextView.layer.borderWidth = 0.5
        descriptionTextView.layer.borderColor = UIColor.lightGray.cgColor
        descriptionTextView.delegate = self
        categoryPickerView.dataSource = self
        categoryPickerView.delegate = self
        categoryPickerView.selectRow(1, inComponent: 0, animated: false)
        
    
        
        if let task = task {
            descriptionTextView.text = task.description
            descriptionTextView.textColor = .black
            let indexRow = Category.allCases.firstIndex(of: task.category)
            categoryPickerView.selectRow(indexRow!, inComponent: 0, animated: false)
        } else {
            descriptionTextView.text.append("Add a new task...")
            descriptionTextView.textColor = UIColor.lightGray
        }

        
        contentView.frame = bounds
        addSubview(contentView)
        
    }
    
    override func layoutSubviews() {
        print("test")
        categoryPickerView.layer.cornerRadius = 5

    }
    
    
    override  func awakeFromNib() {
        
    }
    
    
    
    @IBAction func closeButtonTapped(_ sender: Any) {
        guard let delegate = delegate else {
            return
        }
                delegate.closeView()
        
    }
    
    @IBAction func submitButtonTapped(_ sender: Any) {
        
        let taskDescription = descriptionTextView.text
        let selectedRow = categoryPickerView.selectedRow(inComponent: 0)
        let category = Category.allCases[selectedRow]
        let taskId = UUID().uuidString

        
        if let task = task {
            print("here")
            let task = Task(id: task.id, description: taskDescription!, isCompleted: task.isCompleted, date: Date(), category: category)
            let userInfo = ["updateTask": task]
            NotificationCenter.default.post(name: Notification.Name("UpdateTaskSubmitted"), object: nil, userInfo: userInfo)
        }
        else {
            let task = Task(id: taskId, description: taskDescription ?? " No Description", isCompleted: false, date: Date(), category: category)
            let userInfo: [String: Task] = ["newTask": task]
            NotificationCenter.default.post(name: Notification.Name("NewTaskSubmitted"), object: nil, userInfo: userInfo)
        }
        
       
        delegate?.closeView()
    
        
        
        
    }
    
}

extension NewTaskModalView: UITextViewDelegate {
    
    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.textColor == UIColor.lightGray {
            textView.text = ""
            textView.textColor = UIColor.black
        }
    }
    func textViewDidEndEditing(_ textView: UITextView) {
        if textView.textColor == UIColor.black {
            textView.textColor = UIColor.lightGray
            textView.text = "Add a new task..."
        }
    }
    
}

extension NewTaskModalView: UIPickerViewDataSource {
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return Category.allCases.count
    }
}

extension NewTaskModalView: UIPickerViewDelegate {
//    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
//        let category = Category.allCases[row]
//        return category.rawValue
//    }
    
    func pickerView(_ pickerView: UIPickerView, viewForRow row: Int, forComponent component: Int, reusing view: UIView?) -> UIView {
        var pickerLabel: UILabel? = view as? UILabel
        if pickerLabel == nil {
            pickerLabel = UILabel()
            pickerLabel?.font = UIFont.systemFont(ofSize: 16, weight: .regular)
            pickerLabel?.textAlignment = .center
        }
        let category = Category.allCases[row]
        pickerLabel?.text = category.rawValue
        return pickerLabel!
        
    }
    
}
