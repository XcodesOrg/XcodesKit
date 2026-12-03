import XCTest
@preconcurrency import Path
@testable import XcodesKit

final class Aria2DownloadServiceTests: XCTestCase {
    func testArgumentsIgnoreUserConfigAndKeepResumeEnabled() throws {
        let destination = try XCTUnwrap(Path("/tmp/Xcode-26.0.xip"))
        let url = try XCTUnwrap(URL(string: "https://example.com/Xcode_26.0.xip"))

        let arguments = Aria2DownloadService.arguments(
            cookieHeader: "myacinfo=token",
            destination: destination,
            url: url,
            hostProcessID: 4242
        )

        XCTAssertEqual(arguments.first, "--no-conf")
        XCTAssertTrue(arguments.contains("--continue=true"))
        XCTAssertFalse(arguments.contains { $0.hasPrefix("--conf-path=") })
        XCTAssertTrue(arguments.contains("--header=Cookie: myacinfo=token"))
        XCTAssertTrue(arguments.contains("--max-connection-per-server=16"))
        XCTAssertTrue(arguments.contains("--split=16"))
        XCTAssertTrue(arguments.contains("--summary-interval=1"))
        XCTAssertTrue(arguments.contains("--stop-with-process=4242"))
        XCTAssertTrue(arguments.contains("--dir=/tmp"))
        XCTAssertTrue(arguments.contains("--out=Xcode-26.0.xip"))
        XCTAssertTrue(arguments.contains("--human-readable=false"))
        XCTAssertEqual(arguments.last, url.absoluteString)
    }
}
