public import IETF_RFC_8259

extension JSONRPC {
    public enum Parameters: Sendable, Hashable {
        case byPosition(IETF.RFC.`8259`.Array)
        case byName(IETF.RFC.`8259`.Object)
    }
}

extension JSONRPC.Parameters {
    public init?(_ value: IETF.RFC.`8259`.Value) {
        switch value {
        case .array(let array): self = .byPosition(array)
        case .object(let object): self = .byName(object)
        default: return nil
        }
    }

    public var value: IETF.RFC.`8259`.Value {
        switch self {
        case .byPosition(let array): .array(array)
        case .byName(let object): .object(object)
        }
    }
}
