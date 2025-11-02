//
//  XmlRepository.swift
//  HirefApp
//
//

import Foundation

fileprivate extension String {
    var trimmed: String {
        trimmingCharacters(in: .whitespacesAndNewlines)
    }
}

/// Вам выдан фрагмент древнего цифрового рукописного файла формата XML, в котором содержится координатная
/// схема ключевых частей изделия по тегу <coordinates>.
///
/// Ваша задача — написать программу, которая "распознает" структуру этого файла и находит в нём
/// координаты корнкретной ключевой части.
///
/// Например:
///
/// Необходимо найти координаты изделия emerald_peacock_pendant в файле
///
/// ```xml
/// <ehli_hiref_documents>
///     <gold_ring>
///         <name>Кольцо Визиря</name>
///         <coordinates>12.4,17.0,14.6</coordinates>
///     </gold_ring>
///     <emerald_peacock_pendant>
///         <creator attr="attribute">Мустафа ибн-Али</creator>
///         <year>1509</year>
///         <coordinates attr="attribute">45.2,78.1,13.7,22.8</coordinates>
///         <description>Главная подвеска изумрудного павлина для султанской чалмы.</description>
///     </emerald_peacock_pendant>
///     <ruby_brooch>
///         <coordinates>9.2,19.1,23.3</coordinates>
///     </ruby_brooch>
/// </ehli_hiref_documents>
/// ```
/// Ответ: 45.2,78.1,13.7,22.8
///
/// Если документ поврежден или передана неизвестная деталь, вернуть null.
///
/// ```
/// - findPartCoordinates(document = "<gold_ring><coordinates>12.4,17.0,14.6</coordinates></gold_ring>", part = "gold_ring") -> "12.4,17.0,14.6"
/// - findPartCoordinates(document = "<gold_ring><coordinates>12.4,17.0,14.6</coordinates></gold_ring>", part = "ruby_brooch") -> null
/// - findPartCoordinates(document = "invalid", part = "ruby_brooch") -> null
///```
///
/// Контракт класса (пакет, конструктор, сигнатуру метода) менять нелья!
///
class XmlRepository {

    func findPartCoordinates(document: String, part: String) -> String? {
        if let data = document.data(using: .utf8) {
            let parserDelegate = MyXMLParser(targetComponentName: part)
            let parser = XMLParser(data: data)
            parser.delegate = parserDelegate
            if parser.parse() {
                return parserDelegate.coordinates
            }
        }
        return nil
    }

}

fileprivate class MyXMLParser: NSObject, XMLParserDelegate {
    var currentElement = ""
    var isTargetComponent = false
    var coordinates: String?
    let targetComponentName: String

    init(targetComponentName: String) {
        self.targetComponentName = targetComponentName
    }

    func parser(
        _ parser: XMLParser,
        didStartElement elementName: String,
        namespaceURI: String?,
        qualifiedName qName: String?,
        attributes attributeDict: [String : String] = [:]
    ) {
        currentElement = elementName
        if elementName == targetComponentName {
            isTargetComponent = true
        }
    }

    func parser(
        _ parser: XMLParser,
        foundCharacters string: String
    ) {
        if isTargetComponent && currentElement == "coordinates" {
            coordinates = (coordinates ?? "") + string.trimmed
        }
    }

    func parser(
        _ parser: XMLParser,
        didEndElement elementName: String,
        namespaceURI: String?,
        qualifiedName qName: String?
    ) {
        if elementName == targetComponentName {
            isTargetComponent = false
        }
        currentElement = ""
    }
}
