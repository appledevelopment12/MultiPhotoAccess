//
//  ViewController.swift
//  GalleryAccessCamera
//
//  Created by Rohit on 24/08/25.
//

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    @IBAction func singleAccess(_ sender: UIButton){
        let vc = storyboard?.instantiateViewController(withIdentifier: "SingleAccessVC") as! SingleAccessVC
        self.navigationController?.pushViewController(vc, animated: true)
    }
    @IBAction func mutliAccess(_ sender: UIButton){
        let vc = storyboard?.instantiateViewController(withIdentifier: "MultiAccessVC") as! MultiAccessVC
        self.navigationController?.pushViewController(vc, animated: true)
    }
    @IBAction func deviceGalleryAccess(_ sender: UIButton){
        let vc = storyboard?.instantiateViewController(withIdentifier: "Gallery_show_on_device") as! Gallery_show_on_device
        self.navigationController?.pushViewController(vc, animated: true)
    }
}

