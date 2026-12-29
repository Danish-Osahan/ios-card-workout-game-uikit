//
//  RulesVC.swift
//  CardGame-Programatic
//
//  Created by Danish Osahan on 01/08/25.
//

import UIKit

class RulesVC: UIViewController {

    let titleLabel = UILabel()
    let rulesLabel = UILabel()
    let excerciseLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        configureTitleLabel()
        configureRulesLabel()
        configureExcerciseLabel()
    }

    func configureTitleLabel() {
        view.addSubview(titleLabel)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.text = "Rules"
        titleLabel.font = .systemFont(ofSize: 40, weight: .bold)
        titleLabel.textAlignment = .center
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 60),
            titleLabel.leadingAnchor.constraint(
                equalTo: view.leadingAnchor, constant: 30),
            titleLabel.trailingAnchor.constraint(
                equalTo: view.trailingAnchor, constant: -30),
        ])
    }

    func configureRulesLabel() {
        view.addSubview(rulesLabel)
        rulesLabel.translatesAutoresizingMaskIntoConstraints = false
        rulesLabel.text =
            "The value of each card represents the number of exercise you do\n\n J = 11, Q = 12, K = 13, A = 14"
        rulesLabel.font = .systemFont(ofSize: 19, weight: .bold)
        rulesLabel.textAlignment = .center
        rulesLabel.lineBreakMode = .byWordWrapping
        rulesLabel.numberOfLines = 0
        NSLayoutConstraint.activate([
            rulesLabel.topAnchor.constraint(
                equalTo: titleLabel.bottomAnchor, constant: 25),
            rulesLabel.leadingAnchor.constraint(
                equalTo: view.leadingAnchor, constant: 30),
            rulesLabel.trailingAnchor.constraint(
                equalTo: view.trailingAnchor, constant: -30),
        ])

    }
    func configureExcerciseLabel() {
        view.addSubview(excerciseLabel)
        excerciseLabel.translatesAutoresizingMaskIntoConstraints = false
        excerciseLabel.text =
            "❤️ PushUps\n\n♠️ JumpingJacks\n\n♦️ PullUps\n\n♣️ Dips"
        excerciseLabel.font = .systemFont(ofSize: 19, weight: .bold)
        excerciseLabel.numberOfLines = 0
        excerciseLabel.textAlignment = .justified
        NSLayoutConstraint.activate([
            excerciseLabel.topAnchor.constraint(
                equalTo: rulesLabel.bottomAnchor, constant: 50),
            excerciseLabel.centerXAnchor.constraint(
                equalTo: view.centerXAnchor),
        ])

    }

}
