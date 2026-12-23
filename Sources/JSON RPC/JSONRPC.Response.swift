public import IETF_RFC_8259

extension JSONRPC {
    public struct Response: Sendable, Hashable {
        public var id: JSONRPC.ID
        public var result: Swift::Result<IETF.RFC.`8259`.Value, JSONRPC.Error>

        public init(id: JSONRPC.ID, result: Swift::Result<IETF.RFC.`8259`.Value, JSONRPC.Error>) {
            self.id = id
            self.result = result
        }
    }
}

extension JSONRPC.Response {
    public init(_ value: IETF.RFC.`8259`.Value) throws(JSONRPC.Error) {
        let invalid = JSONRPC.Error(code: .invalidRequest, message: "Invalid Response")
        guard let object = value.object,
            object["jsonrpc"]?.string == JSONRPC.version,
            let id = object["id"].flatMap(JSONRPC.ID.init)
        else { throw invalid }
        switch (object["result"], object["error"]) {
        case (.some(let result), .none):
            self.init(id: id, result: .success(result))

        case (.none, .some(let error)):
            guard let error = JSONRPC.Error(error) else { throw invalid }
            self.init(id: id, result: .failure(error))

        default:
            throw invalid
        }
    }

    public var value: IETF.RFC.`8259`.Value {
        let outcome: (key: String, value: IETF.RFC.`8259`.Value)
        switch result {
        case .success(let value): outcome = ("result", value)
        case .failure(let error): outcome = ("error", error.value)
        }
        return .object(
            IETF.RFC.`8259`.Object([("jsonrpc", .string(JSONRPC.version)), ("id", id.value), outcome])
        )
    }
}
