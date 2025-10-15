//
//  ViewController.swift
//  PostRequestApi
//
//  Created by Anton Akhmedzyanov on 06.10.2025.
//

import UIKit

final class NewCompetitionViewController: UIViewController {
    
    // MARK: - IBOutlets
    @IBOutlet var organizerTF: UITextField!
    @IBOutlet var competitionTF: UITextField!
    @IBOutlet var startSeasonTF: UITextField!
    @IBOutlet var endSeasonTF: UITextField!
    
    // MARK: - Delagate
    weak var delegate: NewCompeptitionViewControllerDelegate?
    
    // MARK: - Override functions
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)
        view.endEditing(true)
    }
    
    // MARK: - IBActions
    @IBAction func saveButtonPressed(_ sender: UIBarButtonItem) {
        let competition = Competition(
            area: Area(name: organizerTF.text ?? "no name"),
            name: competitionTF.text ?? "No name",
            emblem: Link.competitionImageUrl.url.absoluteString,
            currentSeason: Season(
                startDate: startSeasonTF.text ?? "no date",
                endDate: endSeasonTF.text ?? "no date"
            )
        )
        if organizerTF.text?.isEmpty == true || competitionTF.text?.isEmpty == true || competitionTF.text?.isEmpty == true || endSeasonTF.text?.isEmpty == true {
            showalert(with: "You have empty fields!", and: "Please, try again.")
        } else {
            delegate?.sendPostRequest(with: competition)
            dismiss(animated: true)
        }
    }
    
    @IBAction func cancellButtonPressed(_ sender: UIBarButtonItem) {
        dismiss(animated: true)
    }
    
    // MARK: - Private functions
    private func showalert(with title: String, and message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        let okAction = UIAlertAction(title: "Ok", style: .cancel) { _ in
            
        }
        alert.addAction(okAction)
        present(alert, animated: true)
    }
}
