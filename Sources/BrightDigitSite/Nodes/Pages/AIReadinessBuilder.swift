//
//  AIReadinessBuilder.swift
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
import Publish
import PublishType

internal struct AIReadinessBuilder: PageBuilder {
  internal let imagePath: Path = "/media/services/new2-12.png"

  internal let description: String =
    // swiftlint:disable:next line_length
    "I help businesses turn scattered AI experiments into tools, workflows, and a plan the whole team can use."

  internal var bodyClasses: [String] { [] }

  @ComponentBuilder internal func main(
    forLocation _: Page, withContext _: PublishingContext<BrightDigitSite>
  )
    -> Component
  {
    AIReadiness.Hero()
    AIReadiness.Phases()
    AIReadiness.WhoItsFor()
    AIReadiness.Testimonials()
    AIReadiness.Podcast()
    AIReadiness.Questions()
    AIReadiness.ClosingBand()
  }
}
