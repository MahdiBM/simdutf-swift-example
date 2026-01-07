import Testing
import simdutf

@Suite
struct SIMDUTF_Swift_Example_Tests {
    @Test(
        arguments: [
            (string: "Hello, world!", isASCII: true),
            (string: "Hello, world!🌍", isASCII: false),
        ]
    )
    func `simdutf validate ascii compiles and works as expected`(
        string: String,
        isASCII: Bool
    ) {
        let span = string.utf8Span.span
        let result = simdutf.validate_ascii(span)
        #expect(result == isASCII)
    }
}
