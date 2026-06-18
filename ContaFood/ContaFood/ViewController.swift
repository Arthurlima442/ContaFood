import UIKit

class ViewController: UIViewController {
    
    var screen: HomeScreen?
    private var counter: Int = 0
    
    override func loadView() {
        screen = HomeScreen()
        view = screen
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        screen?.delegate = self
        hideKeyboardWhenTappedAround()
    }
    
    private func hideKeyboardWhenTappedAround() {
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture)
    }

    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }
}

extension ViewController: HomeScreenProtocol {
    func tappedMinusButton() {
        if counter > 0 {
            counter -= 1
            screen?.updateCounterLabel(value: counter)
        }
    }
    
    func tappedPlusButton() {
        counter += 1
        screen?.updateCounterLabel(value: counter)
    }
    
    func tappedResetButton() {
        counter = 0
        screen?.updateCounterLabel(value: counter)
    }
}
