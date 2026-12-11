//
//  Strings.swift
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
//

import Foundation

/// Static strings used in the website copy.
internal enum Strings {
  // MARK: - Services

  internal enum Services {
    internal static let iOSDevelopment =
      // swiftlint:disable:next line_length
      "You have a clear idea and specs for an app that solves your customers' biggest pain points. We have the knowledge and specialist expertise to build and design it for any Apple device. Whether you're reaching your customers on phone, tablet, desktop or watch, we can make that happen for you."

    internal static let appleDevelopment =
      // swiftlint:disable:next line_length
      "Do you have an app that's already working for you on Android or the web? We are the right choice for you if you want to bring your app natively to Apple devices, so it looks and performs its best, no matter what device your customer is using."

    internal static let consulting =
      // swiftlint:disable:next line_length
      "You have an app that's looking neglected, doesn't meet your current business needs, or is becoming a pain to maintain. We can help you redevelop and redesign your app to make the best use of new features, functionality, and practices. And we can make it look doing using them!"
  }

  // MARK: - About

  internal enum About {
    internal static let section1 =
      // swiftlint:disable:next line_length
      "Attract and retain customers for your business on Apple with apps that are easy to maintain and adapt to your changing needs."

    // MARK: - About, Who We Are

    internal static let whoWeAreTitle = "Who We Are & What We Do"
    internal static let whoWeAreP1 =
      "BrightDigit was created with the idea that great apps are made by thinking ahead."
    internal static let whoWeAreP2 =
      // swiftlint:disable:next line_length
      "Founded in 2012 by Leo Dion, a software developer with over 20 years’ experience, BrightDigit has focused on building high-quality apps for Apple devices."
    internal static let whoWeAreP3 =
      // swiftlint:disable:next line_length
      "We specialize in building apps using Swift and exploring all the new opportunities in the growing Apple software market."

    // MARK: - About, Work With Us

    internal static let workWithUsTitle = "What it’s like to work with us"
    internal static let workWithusP1 =
      "For us, accessible communication for our clients is a top priority."
    internal static let workWithusP2 =
      // swiftlint:disable:next line_length
      "This means you should always be able to understand what we’re doing and what you’re paying for."
    internal static let workWithusP3 =
      // swiftlint:disable:next line_length
      "We aim for keeping a limit on software jargon and explaining our work in a way that’s meaningful for your business."

    // MARK: - About, Helping Others

    internal static let helpingOthersTitle =
      "We also love helping people learn and grow as developers"
    internal static let helpingOthersP1 =
      // swiftlint:disable:next line_length
      "There are so many great people doing cool things with Swift, and we like to help them find the [best patterns](/articles) and [practices](/tutorials) to build the best possible software."
    internal static let helpingOthersP2 =
      // swiftlint:disable:next line_length
      "You learn more about [coding](/tutorial) and [best practices](/articles) for Swift development through our [podcast, videos,](/podcast) and [online resources.](/tutorials)"

    // MARK: - About, CTA

    internal static let ctaTitle =
      "Are you interested in working with us, or learning more?"
    internal static let ctaP1 =
      // swiftlint:disable:next line_length
      "We work with businesses large and small, helping them create, redesign, and port apps that delight customers."
    internal static let ctaP2 =
      "If this is what you’re looking for, get in touch with us today."
    internal static let ctaP3 =
      // swiftlint:disable:next line_length
      "If you’re interested in our community support, Leo regularly speaks at conferences, on podcasts, and gives workshops on life, development work, and, of course, Swift."
  }

  internal enum Newsletter {
    internal static let featuredParagraph =
      // swiftlint:disable:next line_length
      "Stay informed about the latest developments in the world of Swift App Development and what they could mean for your business."
  }

  // MARK: - Buttondown

  /// Buttondown newsletter endpoints for the `brightdigit` account.
  internal enum Buttondown {
    internal static let username = "brightdigit"

    /// Embed subscribe endpoint the newsletter forms POST to.
    internal static let subscribeURL =
      "https://buttondown.com/api/emails/embed-subscribe/\(username)"

    /// Public RSS feed for the newsletter archive.
    internal static let rssURL = "https://buttondown.com/\(username)/rss"

    /// Hosted newsletter archive page.
    internal static let archiveURL = "https://buttondown.com/\(username)/archive"
  }

  // MARK: - AI Readiness

  internal enum AIReadiness {
    // TODO(#184): booking URL
    internal static let bookingURL = "/contact-us"
  }

  // MARK: - Analytics

  internal enum Plausible {
    /// Plausible tagged-events class marking newsletter signup submit buttons.
    internal static let newsletterSignupEventClass =
      "plausible-event-name=Newsletter+Signup"
    /// Plausible tagged-events class marking booking CTAs.
    internal static let bookCallEventClass = "plausible-event-name=Book+Call"
    /// Plausible tagged-events class marking the contact form Send button.
    internal static let contactSubmitEventClass = "plausible-event-name=Contact+Submit"
  }
}
