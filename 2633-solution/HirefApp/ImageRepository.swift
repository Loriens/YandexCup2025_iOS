//
//  ImageRepository.swift
//  HirefApp
//
//

import Foundation


/// В мастерской Эхл-и-Хиреф ведётся каталогизация образцов ювелирных изделий для создания архивного реестра.
/// Каждый образец сопровождается отдельным цифровым изображением, снятым с прецизионной фотокамеры.
/// Для оформления реестра архивариусу нужно определить физические размеры каждого изображения,
/// чтобы корректно масштабировать и размещать миниатюры в электронном каталоге гильдии.
///
/// Необходимо реализовать функцию класса, которая возвращает ширину и высоту в пикселях
///
/// ```
/// getSize(File("key4.png").inputStream()) -> ImageSize(1024, 1024)
/// ```
///
/// Контракт класса (пакет, конструктор, сигнатуру метода) менять нелья!
///
class ImageRepository {

    func getSize(image: InputStream) -> ImageSize {
        image.open()
        defer { image.close() }
        
        var buffer = [UInt8](repeating: 0, count: 24)
        let bytesRead = image.read(&buffer, maxLength: buffer.count)
        
        guard bytesRead >= 2 else {
            return ImageSize(width: 0, height: 0)
        }
        
        // PNG: 89 50 4E 47 0D 0A 1A 0A
        if bytesRead >= 24 && buffer[0] == 0x89 && buffer[1] == 0x50 && buffer[2] == 0x4E && buffer[3] == 0x47 {
            return parsePNG(buffer: buffer)
        }
        
        // JPEG: FF D8
        if buffer[0] == 0xFF && buffer[1] == 0xD8 {
            return parseJPEG(stream: image, initialBuffer: buffer)
        }
        
        // GIF: GIF87a or GIF89a
        if bytesRead >= 10 && buffer[0] == 0x47 && buffer[1] == 0x49 && buffer[2] == 0x46 {
            return parseGIF(buffer: buffer)
        }
        
        // BMP: 42 4D
        if bytesRead >= 18 && buffer[0] == 0x42 && buffer[1] == 0x4D {
            return parseBMP(buffer: buffer)
        }
        
        return ImageSize(width: 0, height: 0)
    }
    
    private func parsePNG(buffer: [UInt8]) -> ImageSize {
        // PNG IHDR chunk starts at byte 16
        // Width is at bytes 16-19 (big-endian)
        // Height is at bytes 20-23 (big-endian)
        let width = Int(buffer[16]) << 24 | Int(buffer[17]) << 16 | Int(buffer[18]) << 8 | Int(buffer[19])
        let height = Int(buffer[20]) << 24 | Int(buffer[21]) << 16 | Int(buffer[22]) << 8 | Int(buffer[23])
        return ImageSize(width: width, height: height)
    }
    
    private func parseJPEG(stream: InputStream, initialBuffer: [UInt8]) -> ImageSize {
        var buffer = initialBuffer
        var offset = 2 // Skip FF D8
        
        while true {
            // Read next marker
            if offset >= buffer.count - 1 {
                var newBytes = [UInt8](repeating: 0, count: 2)
                let read = stream.read(&newBytes, maxLength: 2)
                if read < 2 { break }
                buffer.append(contentsOf: newBytes)
            }
            
            if buffer[offset] != 0xFF {
                offset += 1
                continue
            }
            
            let marker = buffer[offset + 1]
            offset += 2
            
            // SOF markers (Start of Frame)
            if (marker >= 0xC0 && marker <= 0xC3) || (marker >= 0xC5 && marker <= 0xC7) ||
               (marker >= 0xC9 && marker <= 0xCB) || (marker >= 0xCD && marker <= 0xCF) {
                
                // Read segment length and SOF data
                while buffer.count < offset + 7 {
                    var newByte = [UInt8](repeating: 0, count: 1)
                    if stream.read(&newByte, maxLength: 1) < 1 { break }
                    buffer.append(contentsOf: newByte)
                }
                
                if buffer.count >= offset + 7 {
                    // Height at offset+3, width at offset+5 (big-endian, 2 bytes each)
                    let height = Int(buffer[offset + 3]) << 8 | Int(buffer[offset + 4])
                    let width = Int(buffer[offset + 5]) << 8 | Int(buffer[offset + 6])
                    return ImageSize(width: width, height: height)
                }
                break
            }
            
            // Read segment length
            while buffer.count < offset + 2 {
                var newByte = [UInt8](repeating: 0, count: 1)
                if stream.read(&newByte, maxLength: 1) < 1 { break }
                buffer.append(contentsOf: newByte)
            }
            
            if buffer.count < offset + 2 { break }
            
            let length = Int(buffer[offset]) << 8 | Int(buffer[offset + 1])
            offset += length
        }
        
        return ImageSize(width: 0, height: 0)
    }
    
    private func parseGIF(buffer: [UInt8]) -> ImageSize {
        // Width at bytes 6-7 (little-endian)
        // Height at bytes 8-9 (little-endian)
        let width = Int(buffer[6]) | Int(buffer[7]) << 8
        let height = Int(buffer[8]) | Int(buffer[9]) << 8
        return ImageSize(width: width, height: height)
    }
    
    private func parseBMP(buffer: [UInt8]) -> ImageSize {
        // Width at bytes 18-21 (little-endian)
        // Height at bytes 22-25 (little-endian)
        let width = Int(buffer[18]) | Int(buffer[19]) << 8 | Int(buffer[20]) << 16 | Int(buffer[21]) << 24
        let height = Int(buffer[22]) | Int(buffer[23]) << 8 | Int(buffer[24]) << 16 | Int(buffer[25]) << 24
        return ImageSize(width: width, height: abs(height)) // Height can be negative in BMP
    }

}

struct ImageSize {
    let width: Int
    let height: Int
}
