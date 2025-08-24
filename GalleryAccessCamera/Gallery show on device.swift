//
//  Gallery show on device.swift
//  GalleryAccessCamera
//
//  Created by Rohit on 24/08/25.
//


import UIKit
import Photos

class Gallery_show_on_device: UIViewController {
    
    var collectionView: UICollectionView!
    var allPhotos: PHFetchResult<PHAsset>!
    let imageManager = PHCachingImageManager()
    var selectedAssets: [PHAsset] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        checkPhotoLibraryPermission()
    }
    @IBAction func btn(_ sender: UIButton) {
        
    }
    func checkPhotoLibraryPermission() {
        let status = PHPhotoLibrary.authorizationStatus()
        switch status {
        case .authorized, .limited:
            self.fetchPhotos()
            self.setupCollectionView()
        case .notDetermined:
            PHPhotoLibrary.requestAuthorization { newStatus in
                if newStatus == .authorized || newStatus == .limited {
                    DispatchQueue.main.async {
                        self.fetchPhotos()
                        self.setupCollectionView()
                    }
                }
            }
        default:
            print("Photo Library access denied")
        }
    }
    
    func fetchPhotos() {
        let allPhotosOptions = PHFetchOptions()
        allPhotosOptions.sortDescriptors = [NSSortDescriptor(key: "creationDate", ascending: false)]
        self.allPhotos = PHAsset.fetchAssets(with: .image, options: allPhotosOptions)
    }
    
    func setupCollectionView() {
        let layout = UICollectionViewFlowLayout()
        layout.itemSize = CGSize(width: (view.frame.width / 3) - 2, height: (view.frame.width / 3) - 2)
        layout.minimumLineSpacing = 2
        layout.minimumInteritemSpacing = 2
        
        collectionView = UICollectionView(frame: view.bounds, collectionViewLayout: layout)
        collectionView.backgroundColor = .white
        collectionView.register(GalleryCell.self, forCellWithReuseIdentifier: "GalleryCell")
        collectionView.dataSource = self
        collectionView.delegate = self
        
        view.addSubview(collectionView)
    }
}

extension Gallery_show_on_device: UICollectionViewDataSource, UICollectionViewDelegate {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return allPhotos?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "GalleryCell",
                                                      for: indexPath) as! GalleryCell
        let asset = allPhotos.object(at: indexPath.item)
        
        let targetSize = CGSize(width: 150, height: 150)
        imageManager.requestImage(for: asset,
                                  targetSize: targetSize,
                                  contentMode: .aspectFill,
                                  options: nil) { image, _ in
            cell.imageView.image = image
        }
        
        cell.layer.borderWidth = selectedAssets.contains(asset) ? 3 : 0
        cell.layer.borderColor = UIColor.blue.cgColor
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let asset = allPhotos.object(at: indexPath.item)
        if let index = selectedAssets.firstIndex(of: asset) {
            selectedAssets.remove(at: index) // deselect
        } else {
            selectedAssets.append(asset) // select
        }
        collectionView.reloadItems(at: [indexPath])
    }
}
