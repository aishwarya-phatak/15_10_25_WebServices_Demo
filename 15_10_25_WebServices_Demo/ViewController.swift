//
//  ViewController.swift
//  15_10_25_WebServices_Demo
//
//  Created by Vishal Jagtap on 08/01/26.
//

import UIKit

class ViewController: UIViewController {

    var url : URL?
    var urlRequest : URLRequest?
    var urlSession : URLSession?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        jsonSerialization()
    }

    func jsonSerialization(){
        url = URL(string: Constants.postUrlString)
        
        urlRequest = URLRequest(url: url!)
        urlRequest?.httpMethod = "GET"
        
        urlSession = URLSession(configuration: .default)
        
        var dataTask = urlSession?.dataTask(with: urlRequest!) { data, response, error in
            print(data!)
            print(response!)
            print(error!)
        }
        dataTask?.resume()
    }
}
