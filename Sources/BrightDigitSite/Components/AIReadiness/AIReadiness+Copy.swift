//
//  AIReadiness+Copy.swift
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
extension AIReadiness {
  /// A pricing/phase card.
  internal struct Phase: Sendable {
    internal let eyebrow: String
    internal let tag: String?
    internal let title: String
    internal let summary: String
    internal let bullets: [String]
    internal let timeline: String
    internal let price: String
    internal let priceSuffix: String?
    internal let note: String
    internal let buttonLabel: String?
    internal let isLead: Bool
  }

  /// A question and answer pair.
  internal struct Question: Sendable {
    internal let question: String
    internal let answer: String
  }

  /// A podcast episode reference.
  internal struct Episode: Sendable {
    internal let title: String
    internal let summary: String
    internal let number: Int
    internal let path: String
  }

  /// All page copy, in one place.
  ///
  /// Components only render it.
  internal enum Copy {
    internal static let heroTitle = "Get your team's AI use organized."
    internal static let heroParagraph =
      // swiftlint:disable:next line_length
      "I help businesses turn scattered AI experiments into tools, workflows, and a plan the whole team can use. Start with a free 30-minute call. Fixed scope and price, agreed before work starts."
    internal static let bookLabel = "Book a free 30-minute call"

    internal static let phasesTitle = "Three phases, each going deeper"
    internal static let phasesLead =
      // swiftlint:disable:next line_length
      "Every engagement starts with a free 30-minute call, then the audit. Go further only when it makes sense."
    internal static let phases: [Phase] = [
      .init(
        eyebrow: "Phase 1 · Audit", tag: "Limited", title: "AI Readiness Audit",
        summary:
          // swiftlint:disable:next line_length
          "A written report on how your business should use AI, walked through in a readout meeting.",
        bullets: [
          "Team interviews and an inventory of the AI you already use",
          "Where your data lives, and the risks",
          "A draft usage policy and ranked first moves",
        ],
        timeline: "1–2 weeks", price: "$[X,XXX]", priceSuffix: " founding rate",
        note: "Founding-client rate for the first [N] audits.",
        buttonLabel: "Start with an audit", isLead: true
      ),
      .init(
        eyebrow: "Phase 2 · Implementation", tag: nil, title: "Implementation",
        summary: "I set up what the report recommends, so your team uses AI every day.",
        bullets: [
          "Tools chosen and configured",
          "Shared assistants for 2–3 real workflows",
          "Usage guide and hands-on training",
        ],
        timeline: "3–4 weeks", price: "Quoted from the audit", priceSuffix: nil,
        note: "Builds on the audit.", buttonLabel: nil, isLead: false
      ),
      .init(
        eyebrow: "Phase 3 · Optional", tag: nil, title: "Ongoing AI Advisor",
        summary: "A steady hand as the tools change.",
        bullets: [
          "Monthly check-ins",
          "New tools reviewed before you buy",
          "Guides and policy kept current",
        ],
        timeline: "Monthly", price: "Quoted after the audit", priceSuffix: nil,
        note: "Builds on the audit.", buttonLabel: nil, isLead: false
      ),
    ]

    internal static let trackLabel =
      "Need help integrating AI into your development practices? Let's talk →"

    internal static let whoTitle = "Who it's for"
    internal static let who = [
      // swiftlint:disable:next line_length
      "Small and mid-size businesses whose people already use tools like ChatGPT, Microsoft Copilot, Google Gemini, or Claude, each in their own way.",
      "Leaders who've been asked \"what's our AI plan?\" and want a real answer.",
      "Development teams who need help integrating AI into their development practices.",
    ]

    internal static let testimonialsTitle = "What clients say"
    internal static let podcastLabel = "From the podcast, not client testimonials"
    internal static let episodes: [Episode] = [
      .init(
        title: "Everyone Thinks They're Good at Prompting",
        summary:
          // swiftlint:disable:next line_length
          "Joe Fabisevich on avoiding work slop, and why prompting is a communication skill.",
        number: 208,
        path:
          // swiftlint:disable:next line_length
          "/episodes/208-everyone-thinks-they-re-good-at-prompting-with-joe-fabisevich/"
      ),
      .init(
        title: "Practical Agents with Donny Wals",
        summary: "A year of working with AI agents, and where they still aren't trusted.",
        number: 210,
        path: "/episodes/210-practical-agents-with-donny-wals/"
      ),
    ]

    internal static let questionsTitle = "Questions"
    internal static let questions: [Question] = [
      .init(
        question: "Do we need technical staff?",
        answer: "No. The audit and setup are built for teams without developers."
      ),
      .init(
        question: "We already use ChatGPT, Copilot, or Gemini. Is this still useful?",
        answer: "Yes. Most teams do. The audit starts from what you already use."
      ),
      .init(
        question: "Which AI tools do you work with?",
        answer:
          // swiftlint:disable:next line_length
          "The ones that fit your work and your budget. The audit compares the options before anything is bought."
      ),
      .init(
        question: "What happens on the free call?",
        answer:
          // swiftlint:disable:next line_length
          "We talk through how your team uses AI today and whether an audit makes sense. No pitch deck, and no obligation."
      ),
      .init(
        question: "Do I have to do the implementation with you?",
        answer: "No. The report is yours to act on, with me or on your own."
      ),
    ]

    internal static let bandTitle =
      "Tell me how your team uses AI today. I'll tell you where to start."

    internal static let bannerLead = "New: AI Readiness."
    internal static let bannerText =
      "Get your team's AI use organized. Start with a free 30-minute call →"
  }
}
