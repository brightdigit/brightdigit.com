//
//  AIReadiness+BookingButton.swift
//  BrightDigit
//
//  Created by Leo Dion.
//  Copyright © 2026 BrightDigit.
//
//  Permission is hereby granted, free of charge, to any person
//  obtaining a copy of this software and associated documentation
//  files (the "Software"), to deal in the Software without
//  restriction, including without limitation the rights to use,
//  copy, modify, merge, publish, distribute, sublicense, and/or
//  sell copies of the Software, and to permit persons to whom the
//  Software is furnished to do so, subject to the following
//  conditions:
//
//  The above copyright notice and this permission notice shall be
//  included in all copies or substantial portions of the Software.
//
//  THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,
//  EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES
//  OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND
//  NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT
//  HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY,
//  WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING
//  FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
//  OTHER DEALINGS IN THE SOFTWARE.
import Plot

extension AIReadiness {
  /// Where on the page a booking button sits (for Plausible).
  internal enum Position: String, Sendable {
    case hero, audit, track, band
  }

  /// A booking link tagged for Plausible analytics.
  internal struct BookingButton: Component {
    internal let label: String
    internal let position: Position
    internal var isWide = false

    internal var body: Component {
      Link(label, url: Strings.AIReadiness.bookingURL)
        .class(
          [
            "btn", isWide ? "wide" : nil, Strings.Plausible.bookCallEventClass,
            "plausible-event-position=\(position.rawValue)",
          ].compactMap { $0 }.joined(separator: " ")
        )
    }
  }
}
