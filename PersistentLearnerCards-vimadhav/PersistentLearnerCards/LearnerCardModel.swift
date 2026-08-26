//
//  LearnerCardModel.swift
//  TabbedLearnerCards
//
//  Created by Vishnu Madhav on 2/3/25.
//

import Foundation

class LearnerCardModel: Codable {
    var currentQuestionIndex = 0
    var questions = ["How much is 7+7 ?",
                     "In what country is Timbuktu ?",
                     "What rotates when you ride a bike ?",
                     "What color is a school bus ?",
                     "What planet are we on ?",
                     "What year is it ?",
                     "What color is grass ?",
                     "What falls from the sky in the Winter ?"]
    
    var answers = ["14", "Mali", "Wheels", "Yellow", "Earth", "2025", "Green", "Snow"]

    init() {
        // any useful constructor code goes here
    }
    func saveToFile() {
        let encoder = PropertyListEncoder()
        encoder.outputFormat = .xml
            
        do {
            let data = try encoder.encode(self)
            let fileURL = try FileManager.default.url(for: .documentDirectory,
                                                      in: .userDomainMask,
                                                      appropriateFor: nil,
                                                      create: true)
                .appendingPathComponent("learnerCards.plist")
                
            try data.write(to: fileURL)
            print("Model saved successfully to \(fileURL.path)")
        } catch {
            print("Error saving model: \(error)")
        }
    }
        
    static func loadFromFile() -> LearnerCardModel? {
        let fileURL = try? FileManager.default.url(for: .documentDirectory,
                                                   in: .userDomainMask,
                                                   appropriateFor: nil,
                                                   create: false)
            .appendingPathComponent("learnerCards.plist")
            
        guard let fileURL = fileURL,
              let data = try? Data(contentsOf: fileURL) else {
            print("Could not find saved model file")
            return nil
        }
            
        do {
            let decoder = PropertyListDecoder()
            let model = try decoder.decode(LearnerCardModel.self, from: data)
            print("Model loaded successfully from \(fileURL.path)")
            return model
        } catch {
            print("Error loading model: \(error)")
            return nil
        }
    }

    func getNextQuestion() -> String {
        self.currentQuestionIndex = self.currentQuestionIndex + 1
        if self.currentQuestionIndex >= self.questions.count {
            self.currentQuestionIndex = 0
        }
        return self.questions[self.currentQuestionIndex]
    }

    func getAnswer() -> String {
        return self.answers[self.currentQuestionIndex]
    }

    func getCurrentQuestion() -> String {
        return questions.isEmpty ? "" : questions[currentQuestionIndex]
    }

    func setCurrentQuestion(pString: String) {
        if !questions.isEmpty && currentQuestionIndex < questions.count {
            questions[currentQuestionIndex] = pString
            saveToFile()
        }
    }

    func setCurrentAnswer(pString: String) {
        if !answers.isEmpty && currentQuestionIndex < answers.count {
            answers[currentQuestionIndex] = pString
            saveToFile()
        }
    }
    
    func addNewQuestion(question: String, answer: String) {
        questions.append(question)
        answers.append(answer)
        currentQuestionIndex = questions.count - 1
        saveToFile()
    }
}
