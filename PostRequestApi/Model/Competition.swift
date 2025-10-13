//
//  FootballCompetition.swift
//  PostRequestApi
//
//  Created by Anton Akhmedzyanov on 05.10.2025.
//

import Foundation

struct Competition: Codable {
    let area: Area
    let name: String
    let emblem: String?
    let currentSeason: Season?
    
    init(area: Area, name: String, emblem: String?, currentSeason: Season?) {
        self.area = area
        self.name = name
        self.emblem = emblem
        self.currentSeason = currentSeason
    }
    
    init(from value: [String:Any]) {
        let areaDict = value["area"] as? [String: Any] ?? [:]
        area = Area(value: areaDict)
        
        name = value ["name"] as? String ?? ""
        emblem = value ["emblem"] as? String
        
        let currentSeasonDict = value["currentSeason"] as? [String: Any] ?? [:]
        currentSeason = Season(value: currentSeasonDict)
    }
    
    init(from competitionAdapter: CompetitionAdapter) {
        area = Area(name: competitionAdapter.area)
        name = competitionAdapter.name
        emblem = competitionAdapter.emblem
        currentSeason = Season(startDate: competitionAdapter.currentSeason, endDate: competitionAdapter.currentSeason)
    }
    
    static func getCompetition(from value: Any) -> [Competition] {
        guard let value = value as? [String: Any] else { return [] }
        guard let competitions = value["competitions"] as? [[String: Any]] else { return [] }
        return competitions.map{Competition(from: $0)}
    }
}
    struct Area: Codable {
        let name: String
        
        init(name: String) {
            self.name = name
        }
        
        init(value: [String: Any]) {
            name = value["name"] as? String ?? ""
        }
    }
    
    struct Season: Codable {
        let startDate: String
        let endDate: String
        
        init(startDate: String, endDate: String) {
            self.startDate = startDate
            self.endDate = endDate
        }
        
        init(value: [String: Any] ) {
            startDate = value ["startDate"] as? String ?? ""
            endDate = value ["endDate"] as? String ?? ""
        }
        
        var description: String {
        """
        Season: \(startDate) - \(endDate)
        """
        }
        
    }

struct CompetitionAdapter: Decodable {
    let area: String
    let name: String
    let emblem: String
    let currentSeason: String
}
