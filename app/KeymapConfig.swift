import Foundation

struct KeymapConfig: Codable {
    let version: Int
    let bindings: [String: String]

    enum ValidationError: LocalizedError {
        case unsupportedVersion(Int)
        case wrongBindings
        case unknownKey(String, String)

        var errorDescription: String? {
            switch self {
            case .unsupportedVersion(let version): return "不支持的配置版本：\(version)"
            case .wrongBindings: return "bindings 必须包含全部可配置按钮，不能有未知字段"
            case .unknownKey(let button, let key): return "\(button) 使用了不支持的按键：\(key)"
            }
        }
    }

    static func read(from url: URL) throws -> KeymapConfig {
        try JSONDecoder().decode(KeymapConfig.self, from: Data(contentsOf: url))
    }

    func resolve(expected: Set<String>, keyCodes: [String: UInt16]) throws -> [String: UInt16] {
        guard version == 1 else { throw ValidationError.unsupportedVersion(version) }
        guard Set(bindings.keys) == expected else { throw ValidationError.wrongBindings }
        var resolved: [String: UInt16] = [:]
        for (button, rawKey) in bindings {
            let key = rawKey.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()
            guard let code = keyCodes[key] else { throw ValidationError.unknownKey(button, rawKey) }
            resolved[button] = code
        }
        return resolved
    }

    func write(to url: URL) throws {
        try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        var data = try encoder.encode(self)
        data.append(0x0A)
        try data.write(to: url, options: .atomic)
    }
}
