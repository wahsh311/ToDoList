//
//  ViewController.swift
//  ToDoList
//
//  Created by Abdalqader Alwahsh on 21/11/2025.
//

import UIKit

class HomeViewController: UIViewController {
    
    @IBOutlet weak var titleView: UIView!
    
    @IBOutlet weak var tableView: UITableView!
   
    
    var tasks: [Task] = [
//        Task(description: "study math and physics", isCompleted: false, date: Date(), category: .personal),
//        Task(description: "buy milk and bread and eggs", isCompleted: false, date: Date(), category: .study),
//        Task(description: "sleepinin home and watching TV and eating and drinking and eating and drinking and", isCompleted: false, date: Date(), category: .work)
    ]
    
    lazy var addbutton: UIButton = {
        let button = UIButton(type: .system)
        button.backgroundColor = UIColor.link
        button.tintColor = .white
        button.setImage(UIImage(systemName: "plus"), for: .normal)
        button.imageView?.layer .transform = CATransform3DMakeScale(1.4, 1.4, 1.4)
        button.addTarget(self, action: #selector(addButtonTapped), for: .touchUpInside)
        
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        titleView.layer.masksToBounds = true
        titleView.layer.cornerRadius = 24
        titleView.layer.maskedCorners = [.layerMinXMaxYCorner, .layerMaxXMaxYCorner]
        tableView.dataSource = self
        tableView.estimatedRowHeight = 80
        tableView.rowHeight = UITableView.automaticDimension
        tableView.tableFooterView = UIView()
        tableView.separatorStyle = .none
        view.addSubview(addbutton)
        NotificationCenter.default.addObserver(self, selector: #selector(createTask(_:)), name: Notification.Name("NewTaskSubmitted"), object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(updateTask(_:)), name: Notification.Name("UpdateTaskSubmitted"), object: nil)
        
    }
    
    @objc func createTask(_ notification: Notification) {
        guard let userInfo = notification.userInfo,
              let task = userInfo["newTask"] as? Task else { return }
        
        tasks.append(task)
        tableView.reloadData()
    }
    
    @objc func updateTask(_ notification: Notification) {
        guard let userInfo = notification.userInfo, let taskToUpdate = userInfo["updateTask"] as? Task else {
            return
        }
        let taskIndex = tasks.firstIndex { task in
            task.id == taskToUpdate.id
        }
        guard let taskIndex = taskIndex else {
            return
        }
        tasks[taskIndex] = taskToUpdate
        print(taskToUpdate.description)
        tableView.reloadData()
        
    }
    
    override func viewDidLayoutSubviews() {
        let safeArea = view.safeAreaInsets
        let width: CGFloat = 60
        let height: CGFloat = 60
        let xPos = view.frame.width / 2 - width / 2
        let yPos = view.frame.height - height - safeArea.bottom
        addbutton.layer.cornerRadius = width / 2
        addbutton.frame = CGRect(x: xPos, y: yPos, width: width, height: height)
    }
    
    @objc func addButtonTapped() {
        print("hello")
        let vc = NewTaskViewController()
        present(vc, animated: true)
    }


}



extension HomeViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        tasks.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let task = tasks[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: "TaskTableViewCell", for: indexPath) as! TaskTableViewCell
        cell.configer(with: task,delegate: self)
        
        

        cell.tapAction = {
            if self.tasks[indexPath.row].isCompleted {
                self.tasks[indexPath.row].isCompleted = false
                cell.completeImage.image = UIImage(systemName: "circle")
            }
            else {
                self.tasks[indexPath.row].isCompleted = true
                cell.completeImage.image = UIImage(systemName: "checkmark.circle.fill")
            }
        }
        
        
        
      
        return cell
        
        
        
        
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            tasks.remove(at: indexPath.row)
            tableView.reloadData()
            
        }
    }
    
    
    
}


extension HomeViewController: TaskTableViewCellDelegate {
    func editTask(id: String) {
        let task = tasks.first { task in
            task.id == id
        }
        guard let task = task else {
            return
        }
        let vc = NewTaskViewController(task: task)
        present(vc,animated: true)
    }
    
    func markTask(id: String, complete: Bool) {
        let taskIndex = tasks.firstIndex { task in
            task.id == id
        }
        guard let taskIndex = taskIndex else {
            return
        }
        tasks[taskIndex].isCompleted = complete
        tableView.reloadData()
    }
    
    
}

