//
//  TableViewController.swift
//  PostRequestApi
//
//  Created by Anton Akhmedzyanov on 05.10.2025.
//

import UIKit

protocol NewCompeptitionViewControllerDelegate: AnyObject {
    func sendPostRequest(with data: Competition)
}

final class CompetitionsTableViewController: UITableViewController {
    
    // MARK: - Private Properties
    private let networkManger = NetworkManager.shared
    private var competitions: [Competition] = []
    
    // MARK: - Life circle
    override func viewDidLoad() {
        super.viewDidLoad()
        fetchCompetition()
    }
    // MARK: - Navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard let navigationVC = segue.destination as? UINavigationController else { return }
        guard let newCompetitionVC = navigationVC.topViewController as? NewCompetitionViewController else { return }
        newCompetitionVC.delegate = self
    }
    
    // MARK: - Table view data source
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        competitions.count
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        guard let tableViewCell = cell as? TableViewCell else { return cell}
        tableViewCell.configure(with: competitions[indexPath.row])
        return cell
    }
    // MARK: - UITableViewDelegate
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
    }
    
    override func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        true
    }
   
    override func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            competitions.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .fade)
        }
    }
    // MARK: -  Private funcs
    private func fetchCompetition() {
        networkManger.fetchCompetitions(from: Link.baseUrl.url) { [weak self] result in
            switch result {
            case .success(let competitions):
                self?.competitions = competitions
                self?.tableView.reloadData()
            case .failure(let failure):
                print(failure.localizedDescription)
            }
        }
    }
}
//MARK: - NewCompeptitionViewControllerDelegate
extension CompetitionsTableViewController: NewCompeptitionViewControllerDelegate {
    func sendPostRequest(with data: Competition) {
        networkManger.sendPostRequest(to: Link.jsonPlaceHolder.url, with: data) { [weak self] result in
            guard let self else { return }
            switch result {
            case .success(let competition):
                print(competition)
                self.competitions.append(competition)
                self.tableView.insertRows(
                    at: [IndexPath(row: self.competitions.count - 1, section: 0)],
                    with: .automatic)
            case .failure(let failure):
                print(failure)
            }
        }
    }
}
