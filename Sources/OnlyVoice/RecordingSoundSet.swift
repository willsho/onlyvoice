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
    case f1RadioClean = "f1_radio_clean"

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .standard: return "Default"
        case .f1Radio: return "F1 radio"
        case .f1RadioClean: return "F1 radio (clean)"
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
        // 纯净版：start 复用原 F1 起始音（无噪音），end 用去掉后半段静电噪音的版本。
        case (.f1RadioClean, .start):
            return RecordingSoundResource(name: "f1-radio-start", fileExtension: "mp3")
        case (.f1RadioClean, .end):
            return RecordingSoundResource(name: "f1-radio-end-clean", fileExtension: "mp3")
        }
    }

    static var current: RecordingSoundSet {
        let raw = UserDefaults.standard.string(forKey: AppDelegate.recordingSoundSetKey) ?? ""
        return RecordingSoundSet(rawValue: raw) ?? .standard
    }
}
