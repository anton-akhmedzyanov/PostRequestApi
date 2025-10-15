//
//  NetworkManager.swift
//  PostRequestApi
//
//  Created by Anton Akhmedzyanov on 05.10.2025.
//

import Foundation
import Alamofire

enum Link {
    case baseUrl
    case competitionImageUrl
    case jsonPlaceHolder
    
    var url: URL {
        switch self {
        case .baseUrl:
            URL(string: "https://api.football-data.org/v4/competitions/")!
        case .competitionImageUrl:
            URL(string: "https://img.freepik.com/premium-vector/flat-football-competition-background_23-2151746977.jpg")!
        case .jsonPlaceHolder:
            URL (string: "https://jsonplaceholder.typicode.com/posts")!
        }
        
    }
}
    final class NetworkManager {
        static let shared = NetworkManager()
        
        private init() {}
        
        func fetchCompetitions(from url: URL, completion: @escaping(Result<[Competition], AFError>)-> Void){
            AF.request(url)
                .validate()
                .responseJSON { dataResponse in
                    switch dataResponse.result {
                    case .success(let value):
                        let competitions = Competition.getCompetition(from: value)
                        completion(.success(competitions))
                    case .failure(let error):
                        completion(.failure(error))
                    }
                }
        }
        func fetchImage(from url: String?, completion: @escaping(Result<Data, AFError>) -> Void) {
            guard let url = url else { return }
            AF.request(url)
                .validate()
                .responseData { dataResponse in
                    switch dataResponse.result {
                    case .success(let data):
                        completion(.success(data))
                    case .failure(let error):
                        completion(.failure(error))
                    }
                }
        }
        func sendPostRequest(to url: URL, with data: Competition, completition: @escaping (Result < Competition, AFError>) -> Void) {
            AF.request(url, method: .post, parameters: data, encoder: JSONParameterEncoder.default)
                .validate()
                .responseDecodable(of: Competition.self) { dataResponse in
                    switch dataResponse.result {
                    case .success(let competition):
                        //let competition = Competition(from: competitionAdapter)
                        completition(.success(competition))
                    case .failure(let error):
                        completition(.failure(error))
                    }
                }
        }
    }

