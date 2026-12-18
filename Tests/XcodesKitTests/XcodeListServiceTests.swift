import Foundation
import XCTest
@testable import XcodesKit

final class XcodeListServiceTests: XCTestCase {
    func testXcodeReleasesPreservesOptionalDownloadSizeInBytes() async throws {
        let data = Data("""
            [{
                "name": "Xcode",
                "version": {"number": "16.1", "release": {"release": true}},
                "date": {"year": 2024, "month": 10, "day": 28},
                "requires": "14.5",
                "links": {"download": {"url": "https://example.com/Xcode_16.1.xip", "size": 5123456789}}
            }, {
                "name": "Xcode",
                "version": {"number": "16.0", "release": {"release": true}},
                "date": {"year": 2024, "month": 9, "day": 16},
                "requires": "14.5",
                "links": {"download": {"url": "https://example.com/Xcode_16.0.xip"}}
            }]
            """.utf8)
        let service = XcodeListService { _ in (data, URLResponse()) }

        let releases = try await service.xcodeReleases()

        XCTAssertEqual(releases.map(\.fileSize), [5_123_456_789, nil])
    }
}
