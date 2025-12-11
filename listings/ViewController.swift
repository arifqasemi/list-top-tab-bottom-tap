import UIKit

class ViewController: UIViewController {
    
    private let containerView = UIView()
    private let customListVC = CustomCollectionViewController()
    private let secondLabel: UILabel = {
        let label = UILabel()
        label.text = "Second Tab Content"
        label.textAlignment = .center
        label.font = UIFont.boldSystemFont(ofSize: 22)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        containerView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(containerView)
        
        // Add bottom navigation
        let bottomNavigation = CustomBottomNaviationController()
        bottomNavigation.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(bottomNavigation)
        
        NSLayoutConstraint.activate([

            bottomNavigation.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            bottomNavigation.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            bottomNavigation.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            bottomNavigation.heightAnchor.constraint(equalToConstant: 70)
        ])

        
//        let topTab = CustomTopTab()
//        topTab.translatesAutoresizingMaskIntoConstraints = false
//        
//        containerView.translatesAutoresizingMaskIntoConstraints = false
//        
//        view.addSubview(topTab)
//        view.addSubview(containerView)
//        
//        NSLayoutConstraint.activate([
//            topTab.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
//            topTab.leadingAnchor.constraint(equalTo: view.leadingAnchor),
//            topTab.trailingAnchor.constraint(equalTo: view.trailingAnchor),
//            topTab.heightAnchor.constraint(equalToConstant: 44),
//            
//            containerView.topAnchor.constraint(equalTo: topTab.bottomAnchor, constant: 10),
//            containerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
//            containerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
//            containerView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
//        ])
//        
//        // Add initial view (first tab)
//        showFirstTab()
//        
//        // Handle tab switching
//        topTab.onTabSelected = { [weak self] index in
//            guard let self = self else { return }
//            if index == 0 {
//                self.showFirstTab()
//            } else {
//                self.showSecondTab()
//            }
//        }
    }
    
    private func showFirstTab() {
        // Remove second tab view
        secondLabel.removeFromSuperview()
        
        // Add customList view
        addChild(customListVC)
        customListVC.view.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(customListVC.view)
        
        NSLayoutConstraint.activate([
            customListVC.view.topAnchor.constraint(equalTo: containerView.topAnchor),
            customListVC.view.bottomAnchor.constraint(equalTo: containerView.bottomAnchor),
            customListVC.view.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            customListVC.view.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
        ])
        
        customListVC.didMove(toParent: self)
    }
    
    private func showSecondTab() {
        // Remove first tab view controller
        customListVC.willMove(toParent: nil)
        customListVC.view.removeFromSuperview()
        customListVC.removeFromParent()
        
        // Show text label
        containerView.addSubview(secondLabel)
        NSLayoutConstraint.activate([
            secondLabel.centerXAnchor.constraint(equalTo: containerView.centerXAnchor),
            secondLabel.centerYAnchor.constraint(equalTo: containerView.centerYAnchor)
        ])
    }
}
