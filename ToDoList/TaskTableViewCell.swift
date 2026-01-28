//
//  TaskTableViewCell.swift
//  ToDoList
//
//  Created by Abdalqader Alwahsh on 25/11/2025.
//

import UIKit

protocol TaskTableViewCellDelegate: AnyObject {
    func editTask(id: String)
    func markTask(id: String, complete: Bool)
}

class TaskTableViewCell: UITableViewCell {
    @IBOutlet weak var category: UILabel!
    
    @IBOutlet weak var categoryContanerView: UIView!
    @IBOutlet weak var descriptionLabel: UILabel!
    
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var colorView: UIView!
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var completeImage: UIImageView!
    
    weak var delegate: TaskTableViewCellDelegate?
    var task: Task?
    
    
    var tapAction: (() -> Void)?

    override func awakeFromNib() {
        super.awakeFromNib()
        
        categoryContanerView.layer.cornerRadius = categoryContanerView.frame.height / 2
        containerView.layer.cornerRadius = 8
        containerView.clipsToBounds = true
        

        
        completeImage.isUserInteractionEnabled = true
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(imageTapped))
        completeImage.addGestureRecognizer(tapGesture)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @objc func imageTapped() {
        tapAction?()

    }
    func dateFormat(_ date: Date) -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd/MM/yyyy"
        return dateFormatter.string(from: date)
    }
    
    func configer(with task: Task, delegate: TaskTableViewCellDelegate) {
        category.text = task.category.rawValue
        descriptionLabel.text = task.description
        let date = dateFormat(task.date)
        dateLabel.text = date
        
        let tap = UIGestureRecognizer(target: self, action: #selector(completionToggle))
        completeImage.addGestureRecognizer(tap)
        completeImage.isUserInteractionEnabled = true
        
        self.delegate = delegate
        self.task = task
        
        
        
        completeImage.image = task.isCompleted ? UIImage(systemName: "checkmark.circle.fill") : UIImage(systemName: "circle")
        selectionStyle = .none
        switch task.category {
        case .work:
            colorView.backgroundColor = .systemBlue
            category.textColor = .systemBlue
        case .personal:
            colorView.backgroundColor = .systemOrange
            category.textColor = .systemOrange
        default:
            colorView.backgroundColor = .systemGray
            category.textColor = .systemGray
        }
        
    }
    
    @objc func completionToggle() {
        
        task?.isCompleted.toggle()
        
    }
    
    @IBAction func editImageTapped(_ sender: UIButton) {
        delegate?.editTask(id: task!.id)
        
    }
   
    
}
