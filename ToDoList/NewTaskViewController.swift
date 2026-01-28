//
//  NewTaskViewController.swift
//  ToDoList
//
//  Created by Abdalqader Alwahsh on 25/11/2025.
//

import UIKit

protocol NewTaskViewControllerDelegate: AnyObject {
    func closeView()
    func addNewTask(task: Task)
}


// I love Siham <3

class NewTaskViewController: UIViewController {
    var task: Task?
    
    lazy var modalView: NewTaskModalView = {
        let modalWidth = view.frame.width - CGFloat(30)
        let modalHeight = CGFloat(430)
        let frame = CGRect(x: 15, y: view.center.y - (modalHeight/2), width: modalWidth, height: modalHeight)
        let modalView = NewTaskModalView(frame: frame, task: task)
        modalView.delegate = self
        return modalView
        
    }()
    
    
    
    
    
    init(task: Task? = nil) {
        super.init(nibName: nil, bundle: nil)
        modalTransitionStyle = .crossDissolve
        modalPresentationStyle = .fullScreen
        self.task = task
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        modalView.transform = CGAffineTransform(scaleX: 0, y: 0 )
        
        view.backgroundColor = UIColor.gray.withAlphaComponent(0.9)
        view.addSubview(modalView)
        
        
        
        

        // Do any additional setup after loading the view.
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        UIView.animate(withDuration: 0.5) {
            self.modalView.transform = CGAffineTransform(scaleX: 1, y: <#T##CGFloat#>)
        }
    }
    
    

    

}

extension NewTaskViewController: NewTaskViewControllerDelegate {
    func addNewTask(task: Task) {
//        var task =  Task(description: "hello", isCompleted: false, date: Date(), category: .personal )
    }
    
    func closeView() {
        dismiss(animated: true)
    }
    
    
}
