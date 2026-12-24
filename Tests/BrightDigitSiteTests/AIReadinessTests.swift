import XCTest

@testable import BrightDigitSite

internal final class AIReadinessTests: XCTestCase {
  internal func testExcerptsAreVerbatimSubstrings() {
    for testimonial in [Testimonial.daveCIO, .tomAssetHealth, .matthewBrickner] {
      let excerpt = try? XCTUnwrap(testimonial.excerpt)
      XCTAssertTrue(testimonial.fullQuote.contains(excerpt ?? "\u{0}"))
    }
  }

  internal func testBookingButtonCarriesPlausibleClasses() {
    let html = AIReadiness.BookingButton(label: "Go", position: .hero).render()
    XCTAssertTrue(html.contains("plausible-event-name=Book+Call"))
    XCTAssertTrue(html.contains("plausible-event-position=hero"))
  }

  internal func testPilotAuditPricing() {
    let html = AIReadiness.Phases().render()
    XCTAssertTrue(html.contains("Pilot"))
    XCTAssertTrue(html.contains("Free"))
    XCTAssertEqual(html.components(separatedBy: "$1,250").count - 1, 1)
    XCTAssertTrue(html.contains("<s class=\"was\">$1,250</s>"))
    XCTAssertFalse(html.contains("Waived"))
    XCTAssertFalse(html.contains("credited"))
  }
}
