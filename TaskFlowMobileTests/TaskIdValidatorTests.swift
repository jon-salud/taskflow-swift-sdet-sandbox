import Testing
@testable import TaskFlowMobile

struct TaskIdValidatorTests {
    @Test("Accepts valid TaskFlow IDs", arguments: ["TF-101", "TF-204", " TF-9999 "])
    func acceptsValidIds(raw: String) throws {
        #expect(TaskIdValidator.isValid(raw))
        let prefix = try #require(TaskIdValidator.extractPrefix(from: raw))
        #expect(prefix == "TF")
    }

    @Test("Rejects malformed TaskFlow IDs", arguments: ["", "TF-12", "AB-101", "TF-abc", "TF-101-2"])
    func rejectsMalformedIds(raw: String) {
        #expect(!TaskIdValidator.isValid(raw))
        #expect(TaskIdValidator.extractPrefix(from: raw) == nil)
    }
}
