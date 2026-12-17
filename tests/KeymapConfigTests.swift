import Foundation

@main
struct KeymapConfigTests {
    static func main() throws {
        let root = URL(fileURLWithPath: NSTemporaryDirectory()).appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: root) }
        let file = root.appendingPathComponent("keymap.json")
        let names: Set<String> = ["l2", "r1"]
        let keys: [String: UInt16] = ["NONE": 0xFFFF, "A": 0]
        let original = KeymapConfig(version: 1, bindings: ["l2": "None", "r1": " a "])
        try original.write(to: file)
        let reloaded = try KeymapConfig.read(from: file)
        let resolved = try reloaded.resolve(expected: names, keyCodes: keys)
        precondition(resolved == ["l2": 0xFFFF, "r1": 0])
        for invalid in [
            KeymapConfig(version: 2, bindings: original.bindings),
            KeymapConfig(version: 1, bindings: ["r1": "A"]),
            KeymapConfig(version: 1, bindings: ["r1": "A", "l2": "NotAKey"])
        ] {
            do {
                _ = try invalid.resolve(expected: names, keyCodes: keys)
                fatalError("Invalid config accepted")
            } catch is KeymapConfig.ValidationError {}
        }
        try Data("{broken".utf8).write(to: file)
        do {
            _ = try KeymapConfig.read(from: file)
            fatalError("Malformed JSON accepted")
        } catch is DecodingError {}
        print("KeymapConfig tests passed")
    }
}
