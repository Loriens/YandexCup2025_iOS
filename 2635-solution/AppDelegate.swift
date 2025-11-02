// Copyright 2025 Yandex LLC. All rights reserved.
// AppDelegate для демонстрационного приложения

import UIKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    
    var window: UIWindow?
    
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        // Создаём window
        window = UIWindow(frame: UIScreen.main.bounds)
        
        // Создаём и устанавливаем root view controller
        let testViewController = TestViewController()
        window?.rootViewController = testViewController
        window?.makeKeyAndVisible()
        
        return true
    }
    
    func application(
        _ application: UIApplication,
        supportedInterfaceOrientationsFor window: UIWindow?
    ) -> UIInterfaceOrientationMask {
        // Фиксируем только портретную ориентацию для iPad Pro 13-inch (M4)
        // Разрешение: 1024×1366 pt (portrait)
        return .portrait
    }
}

