#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_8259
    import JSON_RPC
    import Testing

    extension Allocations {
        @Test
        func `JSON-RPC values build one object`() {
            let request = JSONRPC.Request(method: "subtract", id: .number(IETF.RFC.`8259`.Number(1)))
            let error = JSONRPC.Error(code: .invalidRequest, message: "Invalid Request")
            let response = JSONRPC.Response(id: .number(IETF.RFC.`8259`.Number(1)), result: .success(.null))
            Self.record("JSONRPC.Request.value", expected: 1) {
                Benchmark.consume(request.value)
            }
            Self.record("JSONRPC.Error.value", expected: 1) {
                Benchmark.consume(error.value)
            }
            Self.record("JSONRPC.Response.value", expected: 1) {
                Benchmark.consume(response.value)
            }
        }
    }
#endif
