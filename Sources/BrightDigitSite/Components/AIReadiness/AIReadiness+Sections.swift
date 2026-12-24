//
//  AIReadiness+Sections.swift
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
  /// Hero section.
  internal struct Hero: Component {
    internal var body: Component {
      Element(name: "section") {
        H1(Copy.heroTitle)
        Div {
          Paragraph(Copy.heroParagraph)
          BookingButton(label: Copy.bookLabel, position: .hero)
        }
      }.class("hero")
    }
  }

  /// Three phase cards plus the development-teams link.
  internal struct Phases: Component {
    internal var body: Component {
      Element(name: "section") {
        H2(Copy.phasesTitle)
        Paragraph(Copy.phasesLead).class("meta")
        Div {
          for phase in Copy.phases { PhaseCard(phase: phase) }
        }.class("tiers")
        Paragraph {
          Link(Copy.trackLabel, url: Strings.AIReadiness.bookingURL)
            .class(
              "\(Strings.Plausible.bookCallEventClass) plausible-event-position=track"
            )
        }.class("track")
      }
    }
  }

  /// A single phase card.
  internal struct PhaseCard: Component {
    internal let phase: Phase

    internal var body: Component {
      Div {
        Span {
          Text(phase.eyebrow)
          if let tag = phase.tag { Span(tag).class("lim") }
        }.class("k")
        H3(phase.title)
        Paragraph(phase.summary)
        List { for bullet in phase.bullets { ListItem { Text(bullet) } } }
        Div {
          Span(phase.timeline)
          Span {
            if let originalPrice = phase.originalPrice {
              Element(name: "s") { Text(originalPrice) }.class("was")
              Text(" ")
            }
            Span(phase.price).class("price")
          }
        }.class("facts")
        if let note = phase.note {
          Paragraph(note).class("meta")
        }
        if let label = phase.buttonLabel {
          BookingButton(label: label, position: .audit, isWide: true)
        }
      }.class(phase.isLead ? "tier lead" : "tier")
    }
  }

  /// Audience list.
  internal struct WhoItsFor: Component {
    internal var body: Component {
      Element(name: "section") {
        H2(Copy.whoTitle)
        Div { for item in Copy.who { Div(item) } }.class("who")
      }
    }
  }

  /// Client testimonials, rendered from `Testimonial` values.
  internal struct Testimonials: Component {
    internal var body: Component {
      Element(name: "section") {
        H2(Copy.testimonialsTitle)
        Div {
          for testimonial in [Testimonial.chrisHart, .matthewBrickner] {
            Element(name: "figure") {
              Element(name: "blockquote") {
                Paragraph(testimonial.excerpt ?? testimonial.fullQuote)
              }
              Element(name: "figcaption") {
                Text("-")
                Text(testimonial.fullName)
                Text(", ")
                Element(name: "cite") { Text(testimonial.title) }
              }
            }
          }
        }.class("proof")
      }
    }
  }

  /// Podcast block, separate from testimonials.
  internal struct Podcast: Component {
    internal var body: Component {
      Element(name: "section") {
        Paragraph(Copy.podcastLabel).class("meta")
        Div {
          for episode in Copy.episodes {
            Div {
              Link(episode.title, url: episode.path)
              Paragraph(episode.summary)
              Span("Episode \(episode.number)").class("meta")
            }.class("ep")
          }
        }.class("eps")
      }.class("podcast")
    }
  }

  /// FAQ using details/summary, first open.
  internal struct Questions: Component {
    internal var body: Component {
      Element(name: "section") {
        H2(Copy.questionsTitle)
        for (index, item) in Copy.questions.enumerated() {
          let details = Element(name: "details") {
            Element(name: "summary") { Text(item.question) }
            Paragraph(item.answer)
          }
          if index == 0 {
            details.attribute(named: "open", value: "open")
          } else {
            details
          }
        }
      }
    }
  }

  /// Closing call-to-action band.
  internal struct ClosingBand: Component {
    internal var body: Component {
      Element(name: "section") {
        H2(Copy.bandTitle)
        BookingButton(label: Copy.bookLabel, position: .band)
      }.class("band")
    }
  }
}
