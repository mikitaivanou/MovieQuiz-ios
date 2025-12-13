import UIKit

final class MovieQuizViewController: UIViewController {
    // MARK: - Lifecycle
 
    private var presenter: MovieQuizPresenter!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        imageView.layer.cornerRadius = 20
        
        statisticService = StatisticService()
        
     
       
        

        presenter = MovieQuizPresenter(viewController: self)
    }
  
    
    
    
    
    
    
    
   
//    private var questionFactory: QuestionFactoryProtocol?
    private var currentQuestion: QuizQuestion?
    private var alertPresenter = AlertPresenter()
    private var statisticService: StatisticServiceProtocol = StatisticService()

//    private var correctAnswers = 0
    
    @IBOutlet private var noButton: UIButton!
    @IBOutlet private var yesButton: UIButton!
    @IBOutlet private var textLabel: UILabel!
    @IBOutlet private var counterLabel: UILabel!
    @IBOutlet private var imageView: UIImageView!
    @IBOutlet private var activityIndicator: UIActivityIndicatorView!
    
    
    

    
    private func setupLayout() {
        imageView.layer.cornerRadius = 20
    }
    
   
    
    
    
    
     func showLoadingIndicator() {
        activityIndicator.isHidden = false
        activityIndicator.startAnimating()
    }
    
    func hideLoadingIndicator() {
           activityIndicator.isHidden = true
       }
    
     func showNetworkError(message: String) {
        activityIndicator.isHidden = true
        let model = AlertModel(title: "Ошибка",
                               message: message,
                               buttonText: "Попробовать еще раз") { [weak self] in
            guard let self = self else { return }
            
                        self.presenter.restartGame()
          
            
        }
        
        alertPresenter.show(in: self, model: model)
    }
    
     func showAlert(quiz result: QuizResultsViewModel) {
        
         statisticService.store(correct: presenter.correctAnswers, total: presenter.questionsAmount, date: Date())
         let text = "Ваш результат: \(presenter.correctAnswers)/10 \nКоличество сыгранных квизов: \(statisticService.gamesCount) \nРекорд: \(statisticService.bestGame.correct)/\(statisticService.bestGame.total) (\(statisticService.bestGame.date.dateTimeString)) \nСредняя точность: \(String(format: "%.2f", statisticService.totalAccuracy))%"
         let message = text
        
        
        
        
        
        let model = AlertModel(
            title: result.title,
            message: message,
            buttonText: result.buttonText
        ) { [weak self] in
            guard let self = self else { return }

            self.presenter.restartGame()
         
          
        }
        
        alertPresenter.show(in: self, model: model)
    }
    //______________текст модели алерта__________________
    
    
    
    
    

     func show(quiz step: QuizStepViewModel) {
        imageView.image = step.image
        textLabel.text = step.question
        counterLabel.text = step.questionNumber
        imageView.layer.borderWidth = 0
        imageView.layer.borderColor = UIColor.clear.cgColor
    }
    
    @IBAction private func noButtonClicked(_ sender: UIButton) {

                    presenter.noButtonClicked()
         }
    
    @IBAction private func yesButtonClicked(_ sender: UIButton) {

               presenter.yesButtonClicked()
    }

    
    

     func showAnswerResult(isCorrect: Bool) {
         presenter.didAnswer(isCorrect)
         
         yesButton.isEnabled = false
        noButton.isEnabled = false
        imageView.layer.cornerRadius = 20
        imageView.layer.borderWidth = 8
        imageView.layer.masksToBounds = true
        imageView.layer.borderColor = isCorrect ? UIColor.ypGreen.cgColor : UIColor.ypRed.cgColor
        
        
        
        
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { [weak self] in
            guard let self = self else { return }
            self.yesButton.isEnabled = true
            self.noButton.isEnabled = true
            self.presenter.showNextQuestionOrResults()
        }
    }
    
    
    
}

