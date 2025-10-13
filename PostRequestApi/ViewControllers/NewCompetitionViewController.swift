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
        delegate?.sendPostRequest(with: competition)
        dismiss(animated: true)
    }
    
    @IBAction func cancellButtonPressed(_ sender: UIBarButtonItem) {
        dismiss(animated: true)
    }
}
