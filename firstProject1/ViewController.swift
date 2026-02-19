//
//  ViewController.swift
//  firstProject1
//
//  Created by Amit Kumar on 15/02/26.
//

import UIKit

// UITableView, UICollectionView, UIView, UIStackView, UIButton, UILabel

class ViewController: UITableViewController {
    var pictures: [String] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        print("viewWillAppear ViewController")

        title = "Storm Viewer"
        navigationController?.navigationBar.prefersLargeTitles = true
        let fm = FileManager.default
        if let path = Bundle.main.resourcePath {
            //TODO: Try+catch ?
            do {
                let items = try fm.contentsOfDirectory(atPath: path)
                
                for item in items {
                    if item.hasPrefix("nssl") {
                        pictures.append(item)
                    }
                }
                
                print(pictures)
            }
            catch {
                print("Failed to read directory:", error.localizedDescription)
            }
            
            
        }
    }
    
    override func tableVi
    // UITableViewDelegate - user actions -> selction, unselect
    // TODO: all delegates
    
    
    // UITableViewDataSource - rendering , takes decision -> how to render, how many cells needs to be displayed
    // TODO: all datasource
    
    // dequeueReusableCell - where to store
    // how many cells
    
    override func numberOfSections(in tableView: UITableView) -> Int {
        2
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch section {
        case 0:
            return pictures.count // 7
        default:
            return pictures.count // 7
        }
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        // 14 times
        // 00 010.. 06
        // 10 11 12
        print("INDDEXPATH: \(indexPath.section) \(indexPath.row) ")
        let cell = tableView.dequeueReusableCell(withIdentifier: "Picture",for: indexPath)
        if indexPath.row < pictures.count {
                cell.textLabel?.text = pictures[indexPath.row]
            } else {
                cell.textLabel?.text = "No Data"
            } //TODO: safe
        return cell
    }
    
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if let vc = storyboard?.instantiateViewController(withIdentifier: "Detail") as? DetailViewController {
            vc.selectedImage = pictures[indexPath.row]
            navigationController?.pushViewController(vc, animated: true)
        }
    }
}

