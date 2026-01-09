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
    var posts : [Post] = []
    var reuseIdentifierPostForCell = "PostCell"
    
    @IBOutlet weak var postsTableView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        postsTableView.dataSource = self
        postsTableView.delegate = self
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
            print(error as Any)
            
            guard let data1 = data else {
                return
            }
            
            do{
                var postApiResponse = try JSONSerialization.jsonObject(with: data1) as? [[String:Any]]
            
                for eachPostResponse in postApiResponse!{
                    let eachPost = eachPostResponse as [String:Any]
                    let postUserId = eachPost["userId"] as? Int
                    let postId = eachPost["id"] as? Int
                    let postTitle = eachPost["title"] as? String
                    let postBody = eachPost["body"] as? String
                    
                    let newPost = Post(userId: postUserId ?? 123,
                                       id: postId ?? 123,
                                       title: postTitle ?? "Default",
                                       body: postBody ?? "Default")
                    
                    self.posts.append(newPost)
                    print(self.posts)
                }
            }catch{
                print("error")
            }
            DispatchQueue.main.async {
                self.postsTableView.reloadData()
            }
        }
        dataTask?.resume()
    }
}

extension ViewController : UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        print(self.posts.count)
        return self.posts.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let postTableViewCell = self.postsTableView.dequeueReusableCell(withIdentifier: reuseIdentifierPostForCell, for: indexPath)
        
        postTableViewCell.textLabel?.text = "\(posts[indexPath.row].id)"
        postTableViewCell.detailTextLabel?.text = "\(posts[indexPath.row].title)"
        
        return postTableViewCell
    }
}

extension ViewController : UITableViewDelegate{
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 80.0
    }
}
