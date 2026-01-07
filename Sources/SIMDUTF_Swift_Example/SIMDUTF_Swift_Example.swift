// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation
import simdutf

@main
struct SIMDUTF_Swift_Example {
    static func main() {
        print("Welcome to the SIMDUTF Swift Example!")

        print("Enter a line to validate for ASCII:")
        guard let line = readLine(), !line.isEmpty else {
            print("Empty line entered, please enter a non-empty line!")
            return
        }

        /// Pass a swift `Span` to `simdutf`'s C++ functions.
        let isASCII = simdutf.validate_ascii(line.utf8Span.span)

        print("simdutf.validate_ascii says \(line.debugDescription) is \(isASCII ? "ASCII" : "NOT ASCII")!")
    }
}
