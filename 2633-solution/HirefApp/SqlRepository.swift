//
//  SqlRepository.swift
//  HirefApp
//
//

import Foundation
import SQLite3

fileprivate extension String {
    var trimmed: String {
        trimmingCharacters(in: .whitespacesAndNewlines)
    }
}

/// К вам попал файл-дамп рабочей базы данных цеха ювелирной мастерской «Эхл-и-Хиреф» за прошлый век.
/// База содержит информацию о мастерах, изделиях и материалах, используемых в мастерской.
/// Требуется восстановить структуру таблиц и их наполнение (метод applySqlDump):
/// перечень таблиц, их имена, названия столбцов, их типы и первичные ключи,
/// чтобы документация мастерской вновь стала полной.
/// А также реализовать контракт выборки данных по "сырому" SELECT запросу.
/// В случае, если пришел запрос не на выбоку, необходимо вернуть null
///
///
/// Контракт класса (пакет, конструктор, сигнатуру метода) менять нелья!
class SqlRepository {

    private let db: OpaquePointer // указатель на sqlite3 базу

    init(db: OpaquePointer) {
        self.db = db
    }

    ///  Пример формата dump файла:
    ///  ```sql
    ///  PRAGMA foreign_keys=OFF;
    ///  BEGIN TRANSACTION;
    ///  CREATE TABLE a (
    ///      id INTEGER PRIMARY KEY AUTOINCREMENT,
    ///      name TEXT NOT NULL,
    ///  );
    ///  INSERT INTO a VALUES(1,'test');
    ///  INSERT INTO a VALUES(2,'test');
    ///  CREATE TABLE b (
    ///      id INTEGER PRIMARY KEY AUTOINCREMENT,
    ///      name TEXT NOT NULL,
    ///  );
    ///  INSERT INTO b VALUES(1,'test');
    ///  COMMIT;
    ///  ```
    ///
    func applySqlDump(dump: InputStream) {
        dump.open()
        defer { dump.close() }
        var sqlDump = ""
        let bufferSize = 4096
        let buffer = UnsafeMutablePointer<UInt8>.allocate(capacity: bufferSize)
        defer { buffer.deallocate() }

        while dump.hasBytesAvailable {
            let read = dump.read(buffer, maxLength: bufferSize)
            if read > 0, let chunk = String(bytesNoCopy: buffer, length: read, encoding: .utf8, freeWhenDone: false) {
                sqlDump += chunk
            } else {
                break
            }
        }

        let sqlStatements = sqlDump
            .split(separator: ";")
            .map { String($0).trimmed }
            .filter { !$0.isEmpty }

        for statement in sqlStatements {
            executeStatement(statement + ";")
        }
    }


    /// Необходимо вернуть список строк по выборке. Строка представляет из себя словарь.
    /// Ключ - название столбца, значение - значение ячейки.
    /// Пример
    /// ```
    /// +----+----------------+
    /// | id |    name        |
    /// +----+----------------+
    /// | 1  |   name1        |
    /// | 2  |   name2        |
    /// | 3  |   name3        |
    /// +----+----------------+
    /// [
    /// {"id": 1, "name": "name1"},
    /// {"id": 2, "name": "name2"}
    /// {"id": 3, "name": "name3"}
    /// ]
    /// ```
    ///
    func selectData(query: String) -> [[String: Any?]]? {
        guard query.trimmed.lowercased().hasPrefix("select") else { return nil }

        var stmt: OpaquePointer?
        var result: [[String: Any?]] = []

        if sqlite3_prepare_v2(db, query, -1, &stmt, nil) != SQLITE_OK {
            sqlite3_finalize(stmt)
            return nil
        }

        let columnCount = sqlite3_column_count(stmt)
        while sqlite3_step(stmt) == SQLITE_ROW {
            result.append(extractRow(from: stmt, columnCount: columnCount))
        }

        sqlite3_finalize(stmt)
        return result
    }
    
    private func executeStatement(_ statement: String) {
        var stmt: OpaquePointer?
        if sqlite3_prepare_v2(db, statement, -1, &stmt, nil) == SQLITE_OK {
            sqlite3_step(stmt)
        }
        sqlite3_finalize(stmt)
    }
    
    private func extractRow(from stmt: OpaquePointer?, columnCount: Int32) -> [String: Any?] {
        var row: [String: Any?] = [:]
        for i in 0..<columnCount {
            let colName = String(cString: sqlite3_column_name(stmt, i))
            row[colName] = extractValue(from: stmt, at: i)
        }
        return row
    }
    
    private func extractValue(from stmt: OpaquePointer?, at index: Int32) -> Any? {
        switch sqlite3_column_type(stmt, index) {
        case SQLITE_INTEGER:
            return sqlite3_column_int64(stmt, index)
        case SQLITE_FLOAT:
            return sqlite3_column_double(stmt, index)
        case SQLITE_TEXT:
            return sqlite3_column_text(stmt, index).map { String(cString: $0) }
        default:
            return nil
        }
    }
}
