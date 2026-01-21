//
//  ViewController.swift
//  Bullseye
//
//  Created by Destu Cikal Ramdani on 1/21/26.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet var slider: UISlider!
    @IBOutlet var targetLabel: UILabel!
    @IBOutlet var scoreLabel: UILabel!
    @IBOutlet var roundLabel: UILabel!
    var currentValue: Int = 0
    var targetValue: Int = 0
    var score: Int = 0
    var round: Int = 0

    override func viewDidLoad() {
        super.viewDidLoad()
        startNewRound()
        // Do any additional setup after loading the view.
    }

    @IBAction func showAlert() {
        let difference = abs(currentValue - targetValue)
        var points = 100 - difference
        let title: String

        if difference == 0 {
            title = "Perfect!"
            points += 100
        } else if difference < 5 {
            title = "You almost there!"
            if difference == 1 { // add these lines
            points += 50 // add these lines
            }
        } else if difference < 10 {
            title = "Not bad!"
        } else {
            title = "Not even close..."
        }

        score += points
        
        let message: String = "You scored \(points) points"

        let alert = UIAlertController(
            title: title,
            message: message,
            preferredStyle: .alert)

        let action = UIAlertAction(
            title: "Try Again",
            style: .default,
            handler: { _ in
                self.startNewRound()
            })

        alert.addAction(action)
        present(alert, animated: false, completion: nil)
        updateLabel()
        print("diff: \(difference)")
        print("curval: \(currentValue)")
    }

    @IBAction func sliderMoved(_ slider: UISlider) {
        currentValue = lroundf(slider.value)
    }

    @IBAction func startNewGame(){
        score = 0
        round = 0
        startNewRound()
    }

    func startNewRound() {
        round += 1
        targetValue = Int.random(in: 1...100)
        currentValue = 50
        slider.value = Float(currentValue)
        updateLabel()
    }

    func updateLabel() {
        targetLabel.text = String(targetValue)
        scoreLabel.text = String(score)
        roundLabel.text = String(round)
    }
}

