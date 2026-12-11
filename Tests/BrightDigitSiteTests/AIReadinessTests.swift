import XCTest

@testable import BrightDigitSite

internal final class AIReadinessTests: XCTestCase {
  internal func testExcerptsAreVerbatimSubstrings() {
    for testimonial in [Testimonial.daveCIO, .tomAssetHealth] {
      let excerpt = try? XCTUnwrap(testimonial.excerpt)
      XCTAssertTrue(testimonial.fullQuote.contains(excerpt ?? "\u{0}"))
    }
  }

  internal func testBookingButtonCarriesPlausibleClasses() {
    let html = AIReadiness.BookingButton(label: "Go", position: .hero).render()
    XCTAssertTrue(html.contains("plausible-event-name=Book+Call"))
    XCTAssertTrue(html.contains("plausible-event-position=hero"))
  }

  internal func testPriceOnlyNextToFounding() {
    let html = AIReadiness.Phases().render()
    XCTAssertEqual(html.components(separatedBy: "$[X,XXX]").count - 1, 1)
    XCTAssertTrue(html.contains("founding rate"))
    XCTAssertFalse(html.contains("credited"))
  }
}
