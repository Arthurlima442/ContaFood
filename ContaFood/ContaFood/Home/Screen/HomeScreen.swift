//
//  ContaFoodScreen.swift
//  ContaFood
//
//  Created by Arthur Lima on 17/06/26.
//

import UIKit

protocol HomeScreenProtocol: AnyObject {
    func tappedMinusButton()
    func tappedPlusButton()
    func tappedResetButton()
}

class HomeScreen: UIView {
    
    weak var delegate: HomeScreenProtocol?
    
    private let backgroundAppColor = UIColor(red: 255/255, green: 244/255, blue: 214/255, alpha: 1)
    private let primaryColor = UIColor(red: 255/255, green: 107/255, blue: 53/255, alpha: 1)
    private let secondaryColor = UIColor(red: 255/255, green: 190/255, blue: 11/255, alpha: 1)
    private let textColor = UIColor(red: 80/255, green: 35/255, blue: 20/255, alpha: 1)
    
    lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.text = "ContaFood"
        label.textColor = textColor
        label.font = UIFont.systemFont(ofSize: 55, weight: .bold)
        label.textAlignment = .center
        label.textColor = .brown
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    lazy var nameTextField: UITextField = {
        let textField = UITextField()
        textField.attributedPlaceholder = NSAttributedString(
            string: "O que está comendo?",
            attributes: [.foregroundColor: UIColor.black]
        )
        textField.textColor = .black
        textField.font = UIFont.systemFont(ofSize: 16, weight: .regular)
        textField.textAlignment = .center
        textField.backgroundColor = .white
        textField.layer.cornerRadius = 12
        textField.layer.borderWidth = 1
        textField.layer.borderColor = secondaryColor.cgColor
        textField.returnKeyType = .done
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }()
    
    lazy var counterLabel: UILabel = {
        let label = UILabel()
        label.text = "0"
        label.textColor = primaryColor
        label.font = UIFont.systemFont(ofSize: 120, weight: .bold)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    lazy var minusButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("-", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 36, weight: .bold)
        button.backgroundColor = textColor
        button.layer.cornerRadius = 12
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(tappedMinusButton), for: .touchUpInside)
        return button
    }()
    
    lazy var plusButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("+", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 36, weight: .bold)
        button.backgroundColor = primaryColor
        button.layer.cornerRadius = 12
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(tappedPlusButton), for: .touchUpInside)
        return button
    }()
    
    lazy var resetButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Reiniciar", for: .normal)
        button.setTitleColor(textColor, for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        button.backgroundColor = .white
        button.layer.cornerRadius = 12
        button.layer.borderWidth = 1
        button.layer.borderColor = secondaryColor.cgColor
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(tappedResetButton), for: .touchUpInside)
        return button
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = backgroundAppColor
        nameTextField.delegate = self
        addElements()
        configConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func addElements() {
        addSubview(titleLabel)
        addSubview(nameTextField)
        addSubview(counterLabel)
        addSubview(minusButton)
        addSubview(plusButton)
        addSubview(resetButton)
    }
    
    @objc private func tappedMinusButton() {
        delegate?.tappedMinusButton()
    }
    
    @objc private func tappedPlusButton() {
        animatePlusButton()
        delegate?.tappedPlusButton()
    }
    
    @objc private func tappedResetButton() {
        nameTextField.text = ""
        delegate?.tappedResetButton()
    }
    
    func updateCounterLabel(value: Int) {
        counterLabel.text = "\(value)"
    }
    
    private func animatePlusButton() {
        UIView.animate(withDuration: 0.12, animations: {
            self.plusButton.transform = CGAffineTransform(scaleX: 1.12, y: 1.12)
        }) { _ in
            UIView.animate(withDuration: 0.12) {
                self.plusButton.transform = .identity
            }
        }
    }
    
    private func configConstraints() {
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 10),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            
            nameTextField.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 28),
            nameTextField.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 32),
            nameTextField.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -32),
            nameTextField.heightAnchor.constraint(equalToConstant: 48),
            
            counterLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            counterLabel.centerYAnchor.constraint(equalTo: centerYAnchor),
            counterLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 24),
            counterLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -24),
            
            minusButton.topAnchor.constraint(equalTo: counterLabel.bottomAnchor, constant: 32),
            minusButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 24),
            minusButton.trailingAnchor.constraint(equalTo: centerXAnchor, constant: -8),
            minusButton.heightAnchor.constraint(equalToConstant: 56),
            
            plusButton.topAnchor.constraint(equalTo: counterLabel.bottomAnchor, constant: 32),
            plusButton.leadingAnchor.constraint(equalTo: centerXAnchor, constant: 8),
            plusButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -24),
            plusButton.heightAnchor.constraint(equalToConstant: 56),
            
            resetButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 24),
            resetButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -24),
            resetButton.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor, constant: -24),
            resetButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
}

extension HomeScreen: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}
