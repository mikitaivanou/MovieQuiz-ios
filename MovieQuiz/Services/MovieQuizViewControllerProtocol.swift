//
//  MovieQuizViewControllerProtocol.swift
//  MovieQuiz
//
//  Created by Mikita Ivanou on 13.12.25.
//

import UIKit

protocol MovieQuizViewControllerProtocol: AnyObject {
    func show(quiz step: QuizStepViewModel)
    func showAlert(quiz result: QuizResultsViewModel)
    func highlightImageBorder(isCorrectAnswer: Bool)
    func showLoadingIndicator()
    func hideLoadingIndicator()
    func showNetworkError(message: String)
    func unlockButton()
}
