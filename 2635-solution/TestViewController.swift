// Copyright 2025 Yandex LLC. All rights reserved.
// Тестовый ViewController для демонстрации работы TableGlassProvider
//
// Создаёт белый белое шёлковое полотно с цветными предметами и находит минимальную оправу

import UIKit

/// Тестовый контроллер для демонстрации работы алгоритма
class TestViewController: UIViewController {
    
    // MARK: - Properties
    
    private let glassProvider = TableGlassProvider()
    private var glassView: UIView?
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Создаём белое шёлковое полотно (фон)
        view.backgroundColor = .white
        
        // Добавляем предметы на полотно
        createObjects()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        // Находим и показываем оправу
        findAndVisualizeGlass()
    }
    
    override var prefersStatusBarHidden: Bool {
        return true
    }
    
    // MARK: - Private Methods
    
    /// Создаёт цветные предметы на шёлковом полотне
    /// Тестовая ситуация из условия задачи
    private func createObjects() {
        // Красный прямоугольник
        let redRect = UIView(frame: CGRect(x: 100, y: 200, width: 150, height: 100))
        redRect.backgroundColor = .red
        view.addSubview(redRect)
        
        // Синий прямоугольник
        let blueRect = UIView(frame: CGRect(x: 400, y: 150, width: 200, height: 80))
        blueRect.backgroundColor = .blue
        view.addSubview(blueRect)
        
        // Зелёный прямоугольник
        let greenRect = UIView(frame: CGRect(x: 250, y: 350, width: 120, height: 150))
        greenRect.backgroundColor = .green
        view.addSubview(greenRect)
    }
    
    /// Находит оправу и визуализирует её
    private func findAndVisualizeGlass() {
        // Находим оправу (используем корневой view)
        let glassRect = glassProvider.getCoords(for: view)
        
        // Ожидаемый результат для тестовой ситуации:
        // CGRect(x: 100, y: 150, width: 500, height: 350)
        
        // Выводим результат
        print("🔍 Результат работы алгоритма:")
        print("   Оправа найден в: x=\(glassRect.origin.x), y=\(glassRect.origin.y)")
        print("   Размер оправы: \(glassRect.size.width) × \(glassRect.size.height) пикселей")
        print("")
        print("   ✅ Ожидаемый результат: x=100, y=150, width=500, height=350")
        
        // Визуализируем оправу
        visualizeGlass(glassRect, in: view)
    }
    
    /// Визуализирует  оправу красной рамкой
    private func visualizeGlass(_ rect: CGRect, in containerView: UIView) {
        // Удаляем предыдущую оправу, если есть
        glassView?.removeFromSuperview()
        
        // Создаём view для оправы
        let glass = UIView(frame: rect)
        glass.backgroundColor = .clear
        glass.layer.borderColor = UIColor.red.cgColor
        glass.layer.borderWidth = 3.0
        glass.isUserInteractionEnabled = false        
        containerView.addSubview(glass)
        self.glassView = glass
        
        // Анимация появления
        glass.alpha = 0
        glass.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
        UIView.animate(withDuration: 0.5, delay: 0, usingSpringWithDamping: 0.7, initialSpringVelocity: 0) {
            glass.alpha = 1
            glass.transform = .identity
        }
    }
}

// MARK: - Preview для SwiftUI

#if DEBUG
import SwiftUI

@available(iOS 13.0, *)
struct TestViewController_Previews: PreviewProvider {
    static var previews: some View {
        ViewControllerPreview {
            TestViewController()
        }
    }
}

@available(iOS 13.0, *)
struct ViewControllerPreview: UIViewControllerRepresentable {
    let viewControllerBuilder: () -> UIViewController
    
    init(_ viewControllerBuilder: @escaping () -> UIViewController) {
        self.viewControllerBuilder = viewControllerBuilder
    }
    
    func makeUIViewController(context: Context) -> UIViewController {
        return viewControllerBuilder()
    }
    
    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {
        // No update needed
    }
}
#endif

