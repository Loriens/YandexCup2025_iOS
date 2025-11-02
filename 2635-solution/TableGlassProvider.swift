// Copyright 2025 Yandex LLC. All rights reserved.

// Класс для мобильного приложения iOS, который находит минимальную
// оправу, накрывающее все цветные предметы на белом шёлковом полотне.

import UIKit
import Foundation
import CoreGraphics

final class TableGlassProvider {
    
    private struct BoundingBox {
        var left: CGFloat = .infinity
        var top: CGFloat = .infinity
        var right: CGFloat = 0
        var bottom: CGFloat = 0
        
        mutating func expand(toInclude point: CGPoint) {
            left = Swift.min(left, point.x)
            top = Swift.min(top, point.y)
            right = Swift.max(right, point.x)
            bottom = Swift.max(bottom, point.y)
        }
        
        func toRect(scale: CGFloat) -> CGRect {
            let scaledLeft = left / scale
            let scaledTop = top / scale
            let scaledWidth = (right - left) / scale
            let scaledHeight = (bottom - top) / scale
            return CGRect(x: scaledLeft, y: scaledTop, width: scaledWidth, height: scaledHeight)
        }
    }
    
    func getCoords(for view: UIView) -> CGRect {
        guard let snapshot = captureSnapshot(of: view),
              let cgImg = snapshot.cgImage else {
            return .zero
        }
        
        var bounds = BoundingBox()
        let screenScale = UIScreen.main.scale
        let nonWhitePixels = scanForNonWhitePixels(in: cgImg)
        
        guard !nonWhitePixels.isEmpty else { return .zero }
        
        for coordinate in nonWhitePixels {
            bounds.expand(toInclude: coordinate)
        }
        
        return bounds.toRect(scale: screenScale)
    }
    
    private func captureSnapshot(of view: UIView) -> UIImage? {
        let format = UIGraphicsImageRendererFormat()
        format.scale = UIScreen.main.scale
        let renderer = UIGraphicsImageRenderer(bounds: view.bounds, format: format)
        return renderer.image { rendererContext in
            view.layer.render(in: rendererContext.cgContext)
        }
    }
    
    private func scanForNonWhitePixels(in image: CGImage) -> [CGPoint] {
        let imgWidth = image.width
        let imgHeight = image.height
        let rgbColorSpace = CGColorSpaceCreateDeviceRGB()
        let pixelComponents = 4
        let rowBytes = pixelComponents * imgWidth
        let componentBits = 8
        
        guard let bitmapContext = CGContext(
            data: nil,
            width: imgWidth,
            height: imgHeight,
            bitsPerComponent: componentBits,
            bytesPerRow: rowBytes,
            space: rgbColorSpace,
            bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
        ) else {
            return []
        }
        
        bitmapContext.draw(image, in: CGRect(x: 0, y: 0, width: imgWidth, height: imgHeight))
        
        guard let rawData = bitmapContext.data else { return [] }
        let pixelBuffer = rawData.bindMemory(to: UInt8.self, capacity: rowBytes * imgHeight)
        
        var result: [CGPoint] = []
        
        for row in 0..<imgHeight {
            for col in 0..<imgWidth {
                let offset = (row * rowBytes) + (col * pixelComponents)
                let r = pixelBuffer[offset]
                let g = pixelBuffer[offset + 1]
                let b = pixelBuffer[offset + 2]
                let a = pixelBuffer[offset + 3]
                
                if shouldIncludePixel(r: r, g: g, b: b, a: a) {
                    result.append(CGPoint(x: col, y: row))
                }
            }
        }
        
        return result
    }
    
    private func shouldIncludePixel(r: UInt8, g: UInt8, b: UInt8, a: UInt8) -> Bool {
        guard a > 0 else { return false }
        
        let whiteThreshold: UInt8 = 250
        let isWhite = r >= whiteThreshold && g >= whiteThreshold && b >= whiteThreshold
        
        return !isWhite
    }
}
