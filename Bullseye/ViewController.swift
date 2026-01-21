//
//  ViewController.swift
//  Bullseye
//
//  Created by Destu Cikal Ramdani on 1/21/26.
//

import UIKit

class ViewController: UIViewController {
    var currentValue: Int = 50

    override func viewDidLoad() {
        super.viewDidLoad()
        currentValue = lroundf(slider.value)
        // Do any additional setup after loading the view.
    }

    @IBAction func showAlert() {
        let message: String = "The value of the slider: \(currentValue)"
        let alert = UIAlertController(
            title: "Guess challenge",
            message: message,
            preferredStyle: .alert)

        let action = UIAlertAction(
            title: "Try Again",
            style: .default,
            handler: nil)

        alert.addAction(action)
        present(alert, animated: false, completion: nil)
    }

    @IBAction func sliderMoved(_ slider: UISlider) {
        currentValue = lroundf(slider.value)
    }
}

