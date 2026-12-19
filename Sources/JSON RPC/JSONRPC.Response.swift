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
