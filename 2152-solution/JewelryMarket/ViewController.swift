//
//  ViewController.swift
//  JewelryMarket
//

import UIKit
import SwiftUI

class ViewController: UIViewController {

    private var marketSpecification: MarketSpecification!
    
    override init(nibName nibNameOrNil: String?, bundle nibBundleOrNil: Bundle?) {
        super.init(nibName: nibNameOrNil, bundle: nibBundleOrNil)
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    convenience init() {
        self.init(nibName: nil, bundle: nil)
        loadMarketSpecification()
    }
    
    override var prefersStatusBarHidden: Bool {
        return true
    }
    
    func updateWithMarketSpecification(_ specification: MarketSpecification) {
        self.marketSpecification = specification
    }

    private func loadMarketSpecification() {
        guard marketSpecification == nil else { return }
        let dataPath = Bundle.main.path(forResource: "market_specification", ofType: ".json")!
        let data = try! Data(contentsOf: URL(filePath: dataPath))
        self.marketSpecification = try! JSONDecoder().decode(MarketSpecification.self, from: data)
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        
        loadMarketSpecification()

        // Create SwiftUI view
        let swiftUIView = JewelryMarketView(specification: marketSpecification)
        
        // Create hosting controller
        let hosting = UIHostingController(rootView: swiftUIView)
        
        // Add as child view controller
        addChild(hosting)
        view.addSubview(hosting.view)
        hosting.view.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            hosting.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            hosting.view.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            hosting.view.topAnchor.constraint(equalTo: view.topAnchor),
            hosting.view.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        
        hosting.didMove(toParent: self)
    }
}

