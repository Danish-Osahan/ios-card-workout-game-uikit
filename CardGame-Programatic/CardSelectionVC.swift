//
//  CardSelectionVC.swift
//  CardGame-Programatic
//
//  Created by Danish Osahan on 01/08/25.
//

import UIKit

class CardSelectionVC: UIViewController {

    var timer: Timer!
    var cards: [UIImage] = Deck.allValues
    let cardImageView = UIImageView()
    let stopButton = CWButton(
        color: .systemRed, title: "Stop!", imageName: "stop.circle")
    let resetButton = CWButton(
        color: .systemGreen, title: "Reset", imageName: "arrow.clockwise.circle"
    )
    let rulesButton = CWButton(
        color: .systemBlue, title: "Rules", imageName: "list.bullet")

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        cofigureUI()
        startTimer()
    }

    func startTimer() {
        timer = Timer.scheduledTimer(
            timeInterval: 0.05, target: self,
            selector: #selector(setRandomImage), userInfo: nil,
            repeats: true)
    }

    @objc func setRandomImage() {
        cardImageView.image = cards.randomElement() ?? UIImage(named: "AS")
    }
    func cofigureUI() {
        configureCardImageView()
        configureStopButton()
        configureResetButton()
        configureRulesButton()
    }

    func configureCardImageView() {
        view.addSubview(cardImageView)
        cardImageView.image = UIImage(named: "AS")
        cardImageView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            cardImageView.widthAnchor.constraint(equalToConstant: 250),
            cardImageView.heightAnchor.constraint(equalToConstant: 350),
            cardImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            cardImageView.centerYAnchor.constraint(
                equalTo: view.centerYAnchor, constant: -80),
        ])
    }

    func configureStopButton() {
        view.addSubview(stopButton)
        stopButton.addTarget(
            self, action: #selector(stopTimer), for: .touchUpInside)
        NSLayoutConstraint.activate([
            stopButton.widthAnchor.constraint(equalToConstant: 250),
            stopButton.heightAnchor.constraint(equalToConstant: 50),
            stopButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stopButton.topAnchor.constraint(
                equalTo: cardImageView.bottomAnchor, constant: 30),
        ])
    }

    func configureResetButton() {
        view.addSubview(resetButton)
        resetButton.addTarget(
            self, action: #selector(restartTimer), for: .touchUpInside)
        NSLayoutConstraint.activate([
            resetButton.widthAnchor.constraint(equalToConstant: 115),
            resetButton.heightAnchor.constraint(equalToConstant: 50),
            resetButton.leadingAnchor.constraint(
                equalTo: stopButton.leadingAnchor),
            resetButton.topAnchor.constraint(
                equalTo: stopButton.bottomAnchor, constant: 20),
        ])
    }

    func configureRulesButton() {
        view.addSubview(rulesButton)
        rulesButton.addTarget(
            self, action: #selector(presentRulesVC), for: .touchUpInside)
        NSLayoutConstraint.activate([
            rulesButton.widthAnchor.constraint(equalToConstant: 115),
            rulesButton.heightAnchor.constraint(equalToConstant: 50),
            rulesButton.trailingAnchor.constraint(
                equalTo: stopButton.trailingAnchor),
            rulesButton.topAnchor.constraint(
                equalTo: stopButton.bottomAnchor, constant: 20),
        ])
    }

    @objc func presentRulesVC() {
        present(RulesVC(), animated: true)
    }
    @objc func stopTimer() {
        timer.invalidate()
    }
    @objc func restartTimer() {
        timer.invalidate()
        startTimer()
    }

}
