//
//  ViewController.swift
//  dz11
//
//  Created by Akhmed Mongush on 01/02/2026.
//

import UIKit

class ProViewController: UIViewController {
    
    private let label = UILabel()
    private let mainStackView = UIStackView()
    
    private let buttons: [[(String, UIColor, UIColor)]] = [
        [("AC", .calcLightGray, .black), ("±", .calcLightGray, .black), ("%", .calcLightGray, .black), ("÷", .calcOrange, .white)],
        [("7", .calcDarkGray, .white), ("8", .calcDarkGray, .white), ("9", .calcDarkGray, .white), ("×", .calcOrange, .white)],
        [("4", .calcDarkGray, .white), ("5", .calcDarkGray, .white), ("6", .calcDarkGray, .white), ("-", .calcOrange, .white)],
        [("1", .calcDarkGray, .white), ("2", .calcDarkGray, .white), ("3", .calcDarkGray, .white), ("+", .calcOrange, .white)],
        [("0", .calcDarkGray, .white), (",", .calcDarkGray, .white), ("=", .calcOrange, .white)]
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViewProperties ()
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
        
        
        mainStackView.axis = .vertical
        mainStackView.spacing = 12
        mainStackView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(label)
        view.addSubview(mainStackView)
        
        for row in buttons {
            let rowStack = UIStackView()
            rowStack.axis = .horizontal
            rowStack.spacing = 12
            rowStack.distribution = .fill
            
            for (title, bgColor, textColor) in row {
                let btn = createButton(title: title, bg: bgColor, txt: textColor)
                rowStack.addArrangedSubview(btn)
                
                if title == "0" {
                    btn.widthAnchor.constraint(equalToConstant: 152).isActive = true
                } else {
                    btn.widthAnchor.constraint(equalToConstant: 70).isActive = true
                }
            }
            mainStackView.addArrangedSubview(rowStack)
        }
    }
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            mainStackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            mainStackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            mainStackView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -16),
            
            label.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            label.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            label.bottomAnchor.constraint(equalTo: mainStackView.topAnchor, constant: -8)
        ])
    }
    
    private func createButton(title: String, bg: UIColor, txt: UIColor) -> UIButton {
        let b = UIButton(type: .system)
        b.setTitle(title, for: .normal)
        b.setTitleColor(txt, for: .normal)
        b.backgroundColor = bg
        b.titleLabel?.font = .systemFont(ofSize: 32, weight: .medium)
        b.layer.cornerRadius = 35
        b.heightAnchor.constraint(equalToConstant: 70).isActive = true
        return b
    }
}


//extension UIColor {
//    static let calcDarkGray = UIColor(white: 0.2, alpha: 1)
//    static let calcLightGray = UIColor(white: 0.65, alpha: 1)
//    static let calcOrange = UIColor(red: 1.0, green: 0.58, blue: 0.0, alpha: 1)
//}



