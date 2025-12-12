//
//  MovieQuizPresenter.swift
//  MovieQuiz
//
//  Created by Mikita Ivanou on 12.12.25.
//

import UIKit

final class MovieQuizPresenter {
     let questionsAmount: Int = 10
    
       private var currentQuestionIndex: Int = 0
    
     var currentQuestion: QuizQuestion?
    
    weak var viewController: MovieQuizViewController?
    
     func convert(model: QuizQuestion) -> QuizStepViewModel {
      let questionStep = QuizStepViewModel (
          image: UIImage(data: model.image) ?? UIImage(),
          question: model.text,
          questionNumber: "\(currentQuestionIndex + 1)/\(questionsAmount)")
      
      return questionStep
  }
    
    func isLastQuestion() -> Bool {
        currentQuestionIndex - 1 == questionsAmount
    }
    
    func resetQuestionIndex() {
        currentQuestionIndex = 0
    }

    func switchToNextQuestion() {
        currentQuestionIndex += 1
    }
    
    func yesButtonClicked() {
        guard let currentQuestion = currentQuestion else {return}
        let givenAnswer = true
        viewController?.showAnswerResult(isCorrect: givenAnswer == currentQuestion.correctAnswer)
    }
    
    func noButtonClicked() {
        guard let currentQuestion = currentQuestion else {return}
        let givenAnswer = false
        viewController?.showAnswerResult(isCorrect: givenAnswer == currentQuestion.correctAnswer)
    }
    
}
