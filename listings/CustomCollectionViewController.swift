//
//  CustomCollectionViewController.swift
//  listings
//
//  Created by tempAdmin on 08/12/25.
//

import UIKit

class CustomCollectionViewController: UIViewController {
    
    let imageNames = ["1_bg",
                        "2_bg", "3_bg"]

    override func viewDidLoad() {
        super.viewDidLoad()
        view.addSubview(customLazyLoadingCollectionView)
        NSLayoutConstraint.activate([
            customLazyLoadingCollectionView.topAnchor.constraint(equalTo: view.topAnchor),
            customLazyLoadingCollectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            customLazyLoadingCollectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            customLazyLoadingCollectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
            ])

    }
    
    private lazy var customLazyLoadingCollectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = 0
        layout.minimumInteritemSpacing = 0
        let customCollection = UICollectionView(frame: .zero,collectionViewLayout: layout)
        customCollection.register(CustomCollectionViewCell.self, forCellWithReuseIdentifier: CustomCollectionViewCell.identifier)
        customCollection.delegate = self
        customCollection.dataSource = self
        customCollection.backgroundColor = .clear
        customCollection.showsHorizontalScrollIndicator = false
        customCollection.translatesAutoresizingMaskIntoConstraints = false
        return customCollection
    }()
    

}


extension CustomCollectionViewController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return imageNames.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: CustomCollectionViewCell.identifier, for: indexPath) as! CustomCollectionViewCell
        
        cell.configure(with: imageNames[indexPath.row])
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let size = customLazyLoadingCollectionView.frame.width / 1
        return CGSize(width: 300, height: 200)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        print(indexPath)
    }
}
