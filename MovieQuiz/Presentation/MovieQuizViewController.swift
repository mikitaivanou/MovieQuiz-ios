import UIKit

final class MovieQuizViewController: UIViewController, QuestionFactoryDelegate {
    // MARK: - Lifecycle
 
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        imageView.layer.cornerRadius = 20
        questionFactory = QuestionFactory(moviesLoader: MoviesLoader(), delegate: self)
        statisticService = StatisticService()
        
        showLoadingIndicator()
        questionFactory?.loadData()
        
//        10. добавляем не знаю для чего
        presenter.viewController = self
    }
    // MARK: - QuestionFactoryDelegate
    
    func didReceiveNextQuestion(_ question: QuizQuestion?) {
//   14. оставляе ссылка на метод презентера после переноса
//        
//        guard let question = question else {
//            return
//        }
//        
//        currentQuestion = question
////            3. после удаления convert присваиваем этот метод из поля презентера
//        let viewModel = presenter.convert(model: question)
//        
//        DispatchQueue.main.async { [weak self] in
//            self?.show(quiz: viewModel)
//        }
        presenter.didReceiveNextQuestion(question: question)
           
    }
    //1.добавляем поле презентер
    private let presenter = MovieQuizPresenter()
    //
    
    
   
    private var questionFactory: QuestionFactoryProtocol?
    private var currentQuestion: QuizQuestion?
    private var alertPresenter = AlertPresenter()
    private var statisticService: StatisticServiceProtocol = StatisticService()
// 4. удаляем поля после написания методов  презентере 
    
    //    private let questionsAmount: Int = 10
//    private var currentQuestionIndex = 0
    private var correctAnswers = 0
    
    @IBOutlet private var noButton: UIButton!
    @IBOutlet private var yesButton: UIButton!
    @IBOutlet private var textLabel: UILabel!
    @IBOutlet private var counterLabel: UILabel!
    @IBOutlet private var imageView: UIImageView!
    @IBOutlet private var activityIndicator: UIActivityIndicatorView!
    
    
    
    private func prepareQuiz() {
        questionFactory?.requestNextQuestion()
    }
    
    private func setupLayout() {
        imageView.layer.cornerRadius = 20
    }
    
    func didLoadDataFromServer() {
        activityIndicator.isHidden = true
        questionFactory?.requestNextQuestion()
    }
    
    func didFailToLoadData(with error: Error) {
        showNetworkError(message: error.localizedDescription)
    }
    
    
    private func showLoadingIndicator() {
        activityIndicator.isHidden = false
        activityIndicator.startAnimating()
    }
    
    private func showNetworkError(message: String) {
        activityIndicator.isHidden = true
        let model = AlertModel(title: "Ошибка",
                               message: message,
                               buttonText: "Попробовать еще раз") { [weak self] in
            guard let self = self else { return }
            //           7. меняем обнудение счетчика на функцию из презентера
                        self.presenter.resetQuestionIndex()
            self.correctAnswers = 0
            self.questionFactory?.requestNextQuestion()
        }
        
        alertPresenter.show(in: self, model: model)
    }
    
    private func showAlert(quiz result: QuizResultsViewModel) {
        let message = result.text
            
        
        
        
        
        
        
        //текст модели алерта
        
        let model = AlertModel(
            title: result.title,
            message: message,
            buttonText: result.buttonText
        ) { [weak self] in
            guard let self = self else { return }
//           6. меняем обнудение счетчика на функцию из презентера
            self.presenter.resetQuestionIndex()
            self.correctAnswers = 0
            self.questionFactory?.requestNextQuestion()
        }
        
        alertPresenter.show(in: self, model: model)
    }
    //______________текст модели алерта__________________
    
    
    
    
    
//    2. удаляем метод после переноса в презентер
//    private func convert(model: QuizQuestion) -> QuizStepViewModel {
//        let questionStep = QuizStepViewModel (
//            image: UIImage(data: model.image) ?? UIImage(),
//            question: model.text,
//            questionNumber: "\(currentQuestionIndex + 1)/\(questionsAmount)")
//        
//        return questionStep
//    }
//    13. удаляем приват, потому что дид рисив некст ? перенесли в презентер
     func show(quiz step: QuizStepViewModel) {
        imageView.image = step.image
        textLabel.text = step.question
        counterLabel.text = step.questionNumber
        imageView.layer.borderWidth = 0
        imageView.layer.borderColor = UIColor.clear.cgColor
    }
    
    @IBAction private func noButtonClicked(_ sender: UIButton) {
//        12. меняем текстовку, потому что перенесли метод в презентера
//        guard let currentQuestion = currentQuestion else {
//            return
//        }
//
//        let givenAnswer = false
//
//        showAnswerResult(isCorrect: givenAnswer == currentQuestion.correctAnswer)
        //       16. удаляем ссылку на curQues, потому что все перенесли в презентер
//        presenter.currentQuestion = currentQuestion
                    presenter.noButtonClicked()
         }
    
    @IBAction private func yesButtonClicked(_ sender: UIButton) {
//        11. меняем текстовку, потому что перенесли метод в презентера
        //        guard let currentQuestion = currentQuestion else {
        //            return
        //        }
        //
        //        let givenAnswer = true
        //
        //        showAnswerResult(isCorrect: givenAnswer == currentQuestion.correctAnswer)
//       15. удаляем ссылку на curQues, потому что все перенесли в презентер
//        presenter.currentQuestion = currentQuestion
               presenter.yesButtonClicked()
    }
//    5. добавляем презентер к переменным, которые перенесены в презентер 
    private func showNextQuestionOrResults() {
//        7. меняем сравнение на функцию из презентера
        if presenter.isLastQuestion() {
            statisticService.store(correct: correctAnswers, total: presenter.questionsAmount, date: Date())
            let text = "Ваш результат: \(correctAnswers)/10 \nКоличество сыгранных квизов: \(statisticService.gamesCount) \nРекорд: \(statisticService.bestGame.correct)/\(statisticService.bestGame.total) (\(statisticService.bestGame.date.dateTimeString)) \nСредняя точность: \(String(format: "%.2f", statisticService.totalAccuracy))%"
            let viewModel = QuizResultsViewModel(
                title: "Этот раунд окончен!",
                text: text,
                buttonText: "Сыграть ещё раз")
            showAlert(quiz: viewModel)
        } else {
//            8. меняем увеличение счетчика на функцию из презентера 
            presenter.switchToNextQuestion()
            questionFactory?.requestNextQuestion()
        }
    }
    
//    9. убираем приват, чтобы мог пользоваться презентер 
     func showAnswerResult(isCorrect: Bool) {
        yesButton.isEnabled = false
        noButton.isEnabled = false
        imageView.layer.cornerRadius = 20
        imageView.layer.borderWidth = 8
        imageView.layer.masksToBounds = true
        imageView.layer.borderColor = isCorrect ? UIColor.ypGreen.cgColor : UIColor.ypRed.cgColor
        if isCorrect {
            correctAnswers += 1
        }
        
        
        
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { [weak self] in
            guard let self = self else { return }
            self.yesButton.isEnabled = true
            self.noButton.isEnabled = true
            self.showNextQuestionOrResults()
        }
    }
    
    
    
}

