import Foundation

enum RecordingSoundEvent {
    case start
    case end
}

struct RecordingSoundResource {
    let name: String
    let fileExtension: String
}

enum RecordingSoundSet: String, CaseIterable, Identifiable {
    case standard
    case f1Radio = "f1_radio"

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .standard: return "Default"
        case .f1Radio: return "F1 radio"
        }
    }

    func resource(for event: RecordingSoundEvent) -> RecordingSoundResource {
        switch (self, event) {
        case (.standard, .start):
            return RecordingSoundResource(name: "record-start", fileExtension: "wav")
        case (.standard, .end):
            return RecordingSoundResource(name: "record-end", fileExtension: "wav")
        case (.f1Radio, .start):
            return RecordingSoundResource(name: "f1-radio-start", fileExtension: "mp3")
        case (.f1Radio, .end):
            return RecordingSoundResource(name: "f1-radio-end", fileExtension: "mp3")
        }
    }

    static var current: RecordingSoundSet {
        let raw = UserDefaults.standard.string(forKey: AppDelegate.recordingSoundSetKey) ?? ""
        return RecordingSoundSet(rawValue: raw) ?? .standard
    }
}
