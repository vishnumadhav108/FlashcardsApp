//
//  EditCardsViewController.swift
//  TabbedLearnerCards
//
//  Created by Vishnu Madhav on 2/10/25.
//

import UIKit

class EditCardsViewController: UIViewController {
    
    @IBOutlet weak var questionTextField: UITextField!
    @IBOutlet weak var answerTextField: UITextField!
    
    var appDelegate: AppDelegate?
    var myLearnerCardModel: LearnerCardModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        appDelegate = UIApplication.shared.delegate as? AppDelegate
        
        if let model = appDelegate?.myLearnerCardModel {
            myLearnerCardModel = model
            updateTextFields()
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        updateTextFields()
    }
    
    func updateTextFields() {
        guard let model = myLearnerCardModel else { return }
        if !model.questions.isEmpty {
            questionTextField.text = model.getCurrentQuestion()
            answerTextField.text = model.getAnswer()
        }
    }
    
    @IBAction func buttonOKAction(_ sender: AnyObject) {
        if let model = myLearnerCardModel,
           let newQuestion = questionTextField.text,
           let newAnswer = answerTextField.text {
            model.setCurrentQuestion(pString: newQuestion)
            model.setCurrentAnswer(pString: newAnswer)
            print("Update \(newQuestion), answer: \(newAnswer)")
            NotificationCenter.default.post(name: .questionsUpdated, object: nil)
        }
    }
    
    @IBAction func newQuestionButtonTapped(_ sender: UIButton) {
        if let model = myLearnerCardModel,
           let newQuestion = questionTextField.text,
           let newAnswer = answerTextField.text {
            model.addNewQuestion(question: newQuestion.isEmpty ? "" : newQuestion,answer:
                                    newAnswer.isEmpty ? "" : newAnswer)
            questionTextField.text = ""
            answerTextField.text = ""
            NotificationCenter.default.post(name: .questionsUpdated, object: nil)
        }
    }




    
    /*
     // MARK: - Navigation
     
     // In a storyboard-based application, you will often want to do a little preparation before navigation
     override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
     // Get the new view controller using segue.destination.
     // Pass the selected object to the new view controller.
     }
     */
}

