//
//  PrimaryTableViewController.swift
//  PersistentLearnerCards
//
//  Created by Vishnu Madhav on 3/3/25.
//

import UIKit

class PrimaryTableViewController: UITableViewController {
    
    var appDelegate: AppDelegate?
    var myLearnerCardModel: LearnerCardModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        appDelegate = UIApplication.shared.delegate as? AppDelegate
        myLearnerCardModel = appDelegate?.myLearnerCardModel
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "QuestionCell")
        self.title = "Learner Cards"
        NotificationCenter.default.addObserver(self,selector: #selector(reloadTableView),name: .questionsUpdated,object: nil)
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
    @objc func reloadTableView() {
        DispatchQueue.main.async {
            self.tableView.reloadData()
        }
    }
    
    override func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return myLearnerCardModel?.questions.count ?? 0
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "QuestionCell", for: indexPath)
        cell.textLabel?.text = myLearnerCardModel?.questions[indexPath.row]
        return cell
    }
}
extension Notification.Name {
    static let questionsUpdated = Notification.Name("questionsUpdated")
}
