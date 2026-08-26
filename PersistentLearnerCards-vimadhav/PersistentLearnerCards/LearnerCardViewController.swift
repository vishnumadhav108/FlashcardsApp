//
//  LearnerCardViewController.swift
//  TabbedLearnerCards
//
//  Created by Vishnu Madhav on 1/29/25.
//

import UIKit

class LearnerCardViewController: UIViewController {
    var appDelegate: AppDelegate?
    var myLearnerCardModel: LearnerCardModel?
    
    @IBOutlet var answerLabel: UILabel!
    @IBOutlet var questionLabel: UILabel!
    
    var questionDisplayed = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        appDelegate = UIApplication.shared.delegate as? AppDelegate
        myLearnerCardModel = appDelegate?.myLearnerCardModel
        
        questionLabel.text = ""
        answerLabel.text = ""
    }
    
    @IBAction func showQuestion(_ sender: Any) {
        if let model = myLearnerCardModel {
            let lQuestion = model.getNextQuestion()
            questionLabel.text = lQuestion
            answerLabel.text = ""
            questionDisplayed = true
        }
    }
    
    @IBAction func showAnswer(_ sender: Any) {
        if let model = myLearnerCardModel {
            if questionDisplayed {
                let lAnswer = model.getAnswer()
                answerLabel.text = lAnswer
            } else {
                answerLabel.text = ""
            }
        }
    }
}
        
        
    
