//
//  TableViewCell.swift
//  PostRequestApi
//
//  Created by Anton Akhmedzyanov on 05.10.2025.
//

import UIKit

final class TableViewCell: UITableViewCell {
    // MARK: - IBOutlets
    @IBOutlet var emblemImageView: UIImageView!
    @IBOutlet var nameCompetition: UILabel!
    @IBOutlet var seasonLabel: UILabel!
    @IBOutlet var organizerLabel: UILabel!
    
    // MARK: - Private Properties
    private let networkManager = NetworkManager.shared
    
    // MARK: - Public Methods
    func configure(with copmetition: Competition) {
        nameCompetition.text = copmetition.name
        seasonLabel.text = copmetition.currentSeason?.description ?? "No season"
        organizerLabel.text = "Organizer: \(copmetition.area.name)"
        
        networkManager.fetchImage(from: copmetition.emblem) { [weak self] result in
            switch result {
            case .success(let imageData):
                self?.emblemImageView.image = UIImage(data: imageData)
            case .failure(let failure):
                print(failure.localizedDescription)
            }
        }
    }
}
