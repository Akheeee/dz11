//
//  AlternativeViewController.swift
//  dz11
//
//  Created by Akhmed Mongush on 01/02/2026.
//

import UIKit

class LongViewController: UIViewController {
    
    private let label = UILabel()
    
    private let buttonAC = UIButton()
    private let buttonChange = UIButton()
    private let buttonPercent = UIButton()
    private let buttonDivide = UIButton()
    private let firstRow = UIStackView()
    
    private let button7 = UIButton()
    private let button8 = UIButton()
    private let button9 = UIButton()
    private let buttonMultiply = UIButton()
    private let secondRow = UIStackView()
    
    private let button4 = UIButton()
    private let button5 = UIButton()
    private let button6 = UIButton()
    private let buttonMinus = UIButton()
    private let thirdRow = UIStackView()
    
    private let button1 = UIButton()
    private let button2 = UIButton()
    private let button3 = UIButton()
    private let buttonPlus = UIButton()
    private let fourthRow = UIStackView()
    
    private let button0 = UIButton()
    private let buttonComma = UIButton()
    private let buttonEqual = UIButton()
    private let fifthRow = UIStackView()
    
    private let mainStackView = UIStackView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViewProperties()
        setupSubviews()
        setupConstraints()
        
    }
    
    private func setupViewProperties() {
        view.backgroundColor = .black
    }
    private func setupSubviews() {
        
        label.text = "0"
        label.textColor = .white
        label.font = .systemFont(ofSize: 80, weight: .light)
        label.textAlignment = .right
        label.translatesAutoresizingMaskIntoConstraints = false
        
        [buttonAC, buttonChange, buttonPercent, buttonDivide, button7, button8, button9, buttonMultiply, button4, button5, button6, buttonMinus, button1, button2, button3, buttonPlus, button0, buttonComma, buttonEqual].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            $0.heightAnchor.constraint(equalToConstant: 70).isActive = true
            $0.layer.cornerRadius = 35
            $0.titleLabel?.font = UIFont.systemFont(ofSize: 32, weight: .medium)
            
        }
        
        [buttonAC, buttonChange, buttonPercent].forEach {
            $0.backgroundColor = .calcLightGray
            $0.setTitleColor(UIColor.black, for: .normal)
        }
        
        [buttonDivide, buttonMultiply, buttonMinus, buttonPlus, buttonEqual].forEach {
            $0.backgroundColor = .calcOrange
            $0.setTitleColor(UIColor.white, for: .normal)
        }
        
        [button7, button8, button9, button4, button5, button6, button1, button2, button3, button0, buttonComma].forEach {
            $0.backgroundColor = .calcDarkGray
            $0.setTitleColor(UIColor.white, for: .normal)
        }
        
        
        buttonAC.setTitle("AC", for: .normal)
        buttonChange.setTitle("±", for: .normal)
        buttonPercent.setTitle("%", for: .normal)
        buttonDivide.setTitle("÷", for: .normal)
        button7.setTitle("7", for: .normal)
        button8.setTitle("8", for: .normal)
        button9.setTitle("9", for: .normal)
        buttonMultiply.setTitle("×", for: .normal)
        button4.setTitle("4", for: .normal)
        button5.setTitle("5", for: .normal)
        button6.setTitle("6", for: .normal)
        buttonMinus.setTitle("-", for: .normal)
        button1.setTitle("1", for: .normal)
        button2.setTitle("2", for: .normal)
        button3.setTitle("3", for: .normal)
        buttonPlus.setTitle("+", for: .normal)
        button0.setTitle("0", for: .normal)
        buttonComma.setTitle(",", for: .normal)
        buttonEqual.setTitle("=", for: .normal)

        [firstRow, secondRow, thirdRow, fourthRow].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            $0.axis = .horizontal
            $0.spacing = 12
            $0.distribution = .fillEqually
        }
        
        fifthRow.translatesAutoresizingMaskIntoConstraints = false
        fifthRow.axis = .horizontal
        fifthRow.spacing = 12
        fifthRow.distribution = .fill
                
        mainStackView.translatesAutoresizingMaskIntoConstraints = false
        mainStackView.axis = .vertical
        mainStackView.spacing = 12


        
        [buttonAC, buttonChange, buttonPercent, buttonDivide].forEach {
            self.firstRow.addArrangedSubview($0)
        }
        
        [button7, button8, button9, buttonMultiply].forEach {
            self.secondRow.addArrangedSubview($0)
        }
        
        [button4, button5, button6, buttonMinus].forEach {
            self.thirdRow.addArrangedSubview($0)
        }
        
        [button1, button2, button3, buttonPlus].forEach {
            self.fourthRow.addArrangedSubview($0)
        }
        
        [button0, buttonComma, buttonEqual].forEach {
            self.fifthRow.addArrangedSubview($0)
        }
        
        [firstRow, secondRow, thirdRow, fourthRow, fifthRow].forEach {
            self.mainStackView.addArrangedSubview($0)
        }
        view.addSubview(label)
        view.addSubview(mainStackView)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            label.heightAnchor.constraint(equalToConstant: 100),
            label.bottomAnchor.constraint(equalTo: mainStackView.topAnchor, constant: -8),
            label.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            label.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            button0.widthAnchor.constraint(equalTo: buttonComma.widthAnchor, multiplier: 2, constant: 12),
            mainStackView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 16),
            mainStackView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -16),
            mainStackView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -16),
        ])
    }
}

extension UIColor {
        static let calcDarkGray = UIColor(white: 0.2, alpha: 1)
        static let calcLightGray = UIColor(white: 0.65, alpha: 1)
        static let calcOrange = UIColor(red: 1.0, green: 0.58, blue: 0.0, alpha: 1)
    }


