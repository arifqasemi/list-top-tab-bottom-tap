//
//  CustomTopTab.swift
//  listings
//
//  Created by tempAdmin on 09/12/25.
//


import UIKit

class CustomTopTab: UIView,UICollectionViewDelegate,UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    let cellId = "CellId"
    var onTabSelected: ((Int) -> Void)?
    private var selectedIndex = 0


    private lazy var customTop : UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 5
        layout.minimumInteritemSpacing = 5
        let tab = UICollectionView(frame: .zero, collectionViewLayout: layout)
        tab.delegate = self
        tab.dataSource = self
        tab.register(UICollectionViewCell.self, forCellWithReuseIdentifier: cellId)
        tab.translatesAutoresizingMaskIntoConstraints = false
        
        
        return tab
        
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    func setupView() {
        backgroundColor = .systemBackground
        addSubview(customTop)
        NSLayoutConstraint.activate([
            customTop.topAnchor.constraint(equalTo: topAnchor),
            customTop.leadingAnchor.constraint(equalTo: leadingAnchor,constant: 15),
            customTop.trailingAnchor.constraint(equalTo: trailingAnchor,constant: -15),
            customTop.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 2
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 100, height: 100)
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: cellId, for: indexPath)
        if indexPath.item == selectedIndex {
            cell.contentView.backgroundColor = .systemBlue
        }else{
            cell.contentView.backgroundColor = .black
        }
        cell.backgroundColor = .systemBlue
        return cell
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        selectedIndex = indexPath.item
        collectionView.reloadData()
        onTabSelected?(indexPath.item)
    }
    
    
}
