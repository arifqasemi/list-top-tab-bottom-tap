//
//  CustomBottomNaviationController.swift
//  listings
//
//  Created by tempAdmin on 10/12/25.
//

import UIKit
class CustomBottomNaviationController: UIView {
    
    var onTabSelected: ((Int) -> Void)?
    
    private var selectedIndex: Int = 0

    let items: [TabItem] = [
        TabItem(icon: "house", selectedIcon: "house.fill", title: "Home"),
        TabItem(icon: "magnifyingglass", selectedIcon: nil, title: "Explore"),
        TabItem(icon: "plus.app", selectedIcon: "plus.app.fill", title: "Create"),
        TabItem(icon: "heart", selectedIcon: "heart.fill", title: "Likes"),
        TabItem(icon: "person.crop.circle", selectedIcon: "person.crop.circle.fill", title: "Profile")
    ]

    private let stackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.distribution = .fillEqually
        stackView.translatesAutoresizingMaskIntoConstraints = false
        return stackView
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .blue
        setup()
        updateSelectedTab(to: 0)  
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    func setup() {
        addSubview(stackView)
        
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: topAnchor),
            stackView.bottomAnchor.constraint(equalTo: bottomAnchor),
            stackView.leadingAnchor.constraint(equalTo: leadingAnchor),
            stackView.trailingAnchor.constraint(equalTo: trailingAnchor)
        ])

        for (index, item) in items.enumerated() {
            let button = UIButton(type: .system)
            button.tag = index
            button.setImage(UIImage(systemName: item.icon), for: .normal)
            button.tintColor = .gray
            button.addTarget(self, action: #selector(handleSelectTab), for: .touchUpInside)
            stackView.addArrangedSubview(button)
        }
    }
    
    @objc func handleSelectTab(sender: UIButton) {
        updateSelectedTab(to: sender.tag)
        onTabSelected?(sender.tag)
    }
    
    
    func updateSelectedTab(to index: Int) {
        selectedIndex = index
        
        for (i, view) in stackView.arrangedSubviews.enumerated() {
            guard let button = view as? UIButton else { continue }
            let item = items[i]
            
            if i == index {
                if let selectedIcon = item.selectedIcon {
                    button.setImage(UIImage(systemName: selectedIcon), for: .normal)
                } else {
                    button.setImage(UIImage(systemName: item.icon), for: .normal)
                }
                button.tintColor = .white
            } else {
                button.setImage(UIImage(systemName: item.icon), for: .normal)
                button.tintColor = .gray
            }
        }
    }
}


struct TabItem {
    var icon: String
    var selectedIcon: String?
    var title: String?
}
