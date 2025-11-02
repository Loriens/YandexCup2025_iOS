//
//  FilesRepository.swift
//  HirefApp
//
//

import Foundation

/// В архиве ремесленной гильдии мастеров ювелирного дела хранятся рабочие документы, схемы и описания технологий.
/// Архив предоставлен в виде вложенной директории со множеством папок и файлов.
/// Для регистрации на доступ к закрытым ресурсам гильдии требуется найти уникальный идентификационный код,
/// который когда-то был выдан авторизованному мастеру.
///
/// Каждый файл внутри архива может содержать различные тексты, схемы, описания.
/// Лишь в одном из файлов записано ровно 10 символов (латинские буквы и/или цифры,
/// без пробелов и переносов на новую строку), которые являются искомым ключом.
/// Структура директорий произвольная, именя файлов, и глубина вложенности заранее неизвестны.
///
/// Необходимо найти код и вернуть его. Если файла с нужным кодом не оказалось, вернуть null.
///
/// Пример:
///
/// ```
/// directory/
/// ├── tools/
/// │   ├── hammer.txt
/// │   └── goldleaf
/// ├── blueprints/
/// │   └── relics/
/// │       └── erw   // содержит код "K8dP4LM23z"
/// ├── descriptions/
/// │   ├── ruby.txt
/// │   └── emerald.txt
/// └── notes.txt
/// ```
///
/// ```
/// findCode(File("directory")) -> "K8dP4LM23z"
/// ```
///
/// Контракт класса (пакет, конструктор, сигнатуру метода) менять нелья!
///

class FilesRepository {

    func findCode(directory: URL) -> String? {
        let fileManager = FileManager.default
        
        guard let enumerator = fileManager.enumerator(at: directory, 
                                                      includingPropertiesForKeys: [.isRegularFileKey],
                                                      options: [.skipsHiddenFiles]) else {
            return nil
        }
        
        for case let fileURL as URL in enumerator {
            // Check if it's a regular file
            guard let resourceValues = try? fileURL.resourceValues(forKeys: [.isRegularFileKey]),
                  let isRegularFile = resourceValues.isRegularFile,
                  isRegularFile else {
                continue
            }
            
            // Read file content
            guard let content = try? String(contentsOf: fileURL, encoding: .utf8) else {
                continue
            }
            
            // Check if content is exactly 10 alphanumeric characters
            let trimmed = content.trimmingCharacters(in: .whitespacesAndNewlines)
            if trimmed.count == 10 && isAlphanumeric(trimmed) {
                return trimmed
            }
        }
        
        return nil
    }
    
    private func isAlphanumeric(_ string: String) -> Bool {
        let alphanumericSet = CharacterSet.alphanumerics
        return string.unicodeScalars.allSatisfy { alphanumericSet.contains($0) }
    }
}
