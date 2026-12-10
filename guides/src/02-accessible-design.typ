#import "template.typ": *

#show: guide.with(
  title: "Accessible & Inclusive Design",
  subtitle: "Usability vs accessibility, ability variability, Microsoft's framework, WCAG and Canadian law, testing, DEIA audits, the lifecycle, and diverse teams (Weeks 2, 4–7)",
  accent: c-acc,
  intro: callout("Why this guide matters for the final", c-key)[
    Final-exam area 6 is *Accessibility vs. Usability*, area 7 is *Cultural and Linguistic Inclusion* and area 10 is *Inclusive Customer Research*. They all rest on this guide. The professor's own framing: "up until week three, think about the *senses*: how does somebody see, hear, touch, feel, and how does my product accommodate that?" Then add the *business* reason, because "if you can't calculate the ROI, I, as an investor, don't care."
  ],
)

= Usability, accessibility and inclusive design

#table(
  columns: (auto, 1fr),
  table.header[Term][Meaning],
  [*Usability*], [How *easy, efficient and satisfying* a product is to use.],
  [*Accessibility*], [Whether *everyone can use it regardless of ability*, including through *assistive technology* (screen readers, switch access, magnification, voice control).],
  [*Inclusive design*], [The *overlap*: practices such as clear navigation, consistent patterns and intuitive interactions that improve both at once and benefit all users.],
)

#key[
  *Meeting accessibility requirements does not mean a product is easy to use.* A form can pass an automated WCAG scan (every field labelled, contrast OK) and still take a screen-reader user eleven minutes, time out, and lose their order. Accessible = *possible*. Usable = *practical and pleasant*. Inclusive aims for both, for everyone.
]

== Where they overlap and where they differ

- *Overlap:* clear labels, logical order, consistent navigation, readable text, helpful error messages. Good for everyone.
- *Distinction:* usability asks "is this efficient and satisfying for our users?"; accessibility asks "*can* people with different abilities and assistive technologies use it *at all*?" A product can be usable for most people and completely inaccessible to a blind user, or technically accessible but miserable to use.

#compare(
  [Usability is for people without disabilities; accessibility is for people with disabilities.],
  [Both apply to everyone. Usability is about ease and satisfaction; accessibility is about whether people can use it regardless of ability. A banking app with a screen-reader-friendly transfer flow is *accessible*; making that flow take three steps instead of nine makes it *usable* too.],
)

== Accessibility vs inclusion

Accessibility is one pillar of inclusion, not all of it. *Accessibility* removes barriers related to ability. *Inclusion* asks whether people can meaningfully participate and belong, which also covers language, culture, income, digital literacy and trust.

#case("A banking app")[
  The app works with VoiceOver and TalkBack (*accessible*). But it only verifies identity with a Canadian credit history and a driver's licence, and support is in English only. A newcomer who is blind can technically operate the screens and still can't open an account. *Accessible, not inclusive.*
]

#selftest[
  #q[Distinguish usability from accessibility in one sentence each.][Usability: how easy, efficient and satisfying a product is to use. Accessibility: whether people can use it regardless of ability, including through assistive technology.]
  #q[Explain why passing an accessibility audit doesn't guarantee a product is easy to use.][Audits check technical criteria (labels, contrast, keyboard access); a flow can meet them and still be slow, confusing or exhausting, e.g. a long checkout that times out for a screen-reader user.]
  #q[Use a banking-app example to distinguish accessibility from inclusion.][Accessibility: blind users can operate it with a screen reader. Inclusion: newcomers without credit history or English can also open an account and use it meaningfully. An app can be accessible but still exclude.]
]

= Designing for variability

#key[
  *Variability in human ability is the norm, not the exception.* Abilities sit on a spectrum and change through life, so design for that range rather than a *mythical "average user"*.
]

== The four forms of ability variability

#table(
  columns: (auto, 1fr),
  table.header[Form][Examples (from the slides)],
  [*Permanent*], [Born with one arm, blind from birth, deaf, mobility impairment.],
  [*Temporary*], [Broken arm in a cast, recovering from eye surgery, ear infection, leg injury.],
  [*Situational*], [Holding a baby, *bright sunlight*, a loud environment, a crowded subway.],
  [*Progressive*], [Age-related vision decline, developing arthritis, hearing loss over time.],
)

#tip[
  Microsoft's original Persona Spectrum has three columns (permanent, temporary, situational). *This course adds a fourth: progressive.* When a question asks for "the four forms used in the course framework", give all four.
]

== The Persona Spectrum (Microsoft Inclusive Design toolkit)

One limitation, three contexts. Solving for the permanent case helps everyone along the row.

#table(
  columns: (auto, 1fr, 1fr, 1fr),
  table.header[Ability][Permanent][Temporary][Situational],
  [Touch], [One arm], [Arm injury], [New parent holding a baby],
  [See], [Blind], [Cataract], [Distracted driver],
  [Hear], [Deaf], [Ear infection], [Bartender in a loud bar],
  [Speak], [Non-verbal], [Laryngitis], [Heavy accent],
)

== Features that help far more people than they were built for

#table(
  columns: (auto, 1fr),
  table.header[Feature][Who it helps],
  [*Colour contrast*], [Low-vision users, *and* anyone in bright sunlight or on a cheap screen.],
  [*Keyboard navigation*], [Users with motor impairments, *and* power users and developers who prefer shortcuts.],
  [*Captions & transcripts*], [Deaf and hard-of-hearing users, *and* people in noisy or quiet places, language learners, people who prefer reading.],
  [*Responsive design*], [People who zoom the interface, *and* everyone on any screen size.],
  [*Voice interfaces*], [People with mobility or vision impairments, *and* drivers, parents with full hands, multitaskers.],
  [*Text size & dark mode*], [Users with vision needs, *and* everyone in different lighting.],
)

#selftest[
  #q[Name the four forms of ability variability in the course framework, with one example each.][Permanent (blind from birth), temporary (arm in a cast), situational (bright sunlight), progressive (age-related vision decline).]
  #q[A person can't read low-contrast text on their phone in bright sunlight. Which form of variability is this?][Situational.]
  #q[Give one feature-benefit pairing that shows an accessibility feature helping a wider audience.][E.g. captions help deaf users and also people in noisy places or learning a language; keyboard navigation helps motor-impaired users and power users.]
]

= Microsoft's Inclusive Design Framework

Three principles that came out of research with disability communities:

#cards(
  ([1 · Recognize Exclusion], [Identify barriers created by design choices. Exclusion can be *permanent, temporary or situational*.]),
  ([2 · Learn from Diversity], [Engage directly with diverse users and communities. *People with lived experience of exclusion are the experts.*]),
  ([3 · Solve for One, Extend to Many], [Solutions for a specific exclusion often benefit everyone: *curb cuts* help wheelchair users *and* parents with strollers, travellers with suitcases, delivery workers.]),
  color: c-acc,
)

#remember[
  *Recognize Exclusion → Learn from Diversity → Solve for One, Extend to Many.* In that order.
]

== From principle to practice: a cycle, not a checklist

#flow(color: c-acc)[1 · Recognize barriers (audit systems)][2 · Engage communities (research, testing, co-design)][3 · Design solutions (flexibility, multiple pathways)][4 · Iterate continuously (feedback, measure, refine)]

"Inclusive design is never finished." It evolves as technologies, contexts and communities change. The Week 4 quote: *"Inclusive design is not a binary state, it's a direction. Every choice either expands or contracts participation."*

== Inclusive design as method, not moral claim

Framing inclusive design as purely "doing the right thing" makes some stakeholders defensive. Framing it as a *practical methodology* works better:

- it invites participation from people who resist "social justice" language;
- it emphasizes *measurable outcomes*: usability, reach, error reduction;
- it positions inclusion as *continuous improvement*, not one-time compliance;
- it *connects ethical goals to business goals*, which makes the case for investment.

#tip[
  This is *the* bridge to the final exam's business-decision-maker framing. When you recommend an inclusive feature, say what it *measurably* improves (completion rate, reach, support calls, retention) as well as who it includes.
]

== Microsoft's activity cards

The class used Microsoft's Inclusive Activity Cards to plan the hypothetical "Seneca Connect" app. The design process has five phases:

#table(
  columns: (auto, 1fr, 1fr),
  table.header[Phase][Purpose][Example activities],
  [*Get Oriented*], [Equip yourself: empathy, research, basics of inclusive design.], [Computer Trust; Human-to-Computer Role-Play; Learn from the Experts; Capture Research Insights],
  [*Frame*], [Learn from different perspectives through the lens of human limitations.], [Persona Spectrum; Persona Network; Interaction Diary; Human Analogy],
  [*Ideate*], [Generate first concepts from *mismatches*.], [Mismatch to Solution I & II ("How might we…"); Design a Microinteraction; Evaluate Technology's Role],
  [*Iterate*], [Build and test prototypes.], [Low-Fidelity Prototype; Simulations of temporary/situational limits],
  [*Optimize*], [Evolve assumptions; measure inclusion and feasibility.], [Context and Capability Match; Situational Adaptation],
)

#story("Computer Trust: \"I'd trust a computer to…, but only a human to…\"")[
  For Seneca Connect: "I'd trust a computer to *find people with shared courses or interests*, but only a human to *decide who I do a group project with*." The exercise surfaces where automation is welcome and where people want human judgment. This is the same tension as the Tim Hortons drive-through story in the business guide.
]

*Mismatch* is the key word: exclusion comes from mismatched interactions between people and other people, environments or objects (a left-handed user, glare from the sun, a narrow door, a tall shelf, can't hear, can't type).

#selftest[
  #q[Give Microsoft's three inclusive design principles in order.][Recognize Exclusion; Learn from Diversity; Solve for One, Extend to Many.]
  #q[Explain "Solve for One, Extend to Many" using curb cuts.][Curb cuts were designed for wheelchair users (one excluded group) but help everyone with wheels: parents with strollers, travellers with suitcases, delivery workers.]
  #q[Why does the course frame inclusive design as a "method, not a moral claim"?][It reduces defensiveness, emphasizes measurable outcomes, frames inclusion as continuous improvement, and links ethical goals to business goals so the investment can be justified.]
  #q[Complete the Computer Trust prompt for a food-ordering app.][E.g. "I'd trust a computer to remember my usual order and suggest it, but only a human to handle a complaint or a special dietary request."]
]

= Standards and Canadian law

== WCAG: POUR

The *Web Content Accessibility Guidelines* give testable criteria, organized under four principles:

#table(
  columns: (auto, 1fr, 1fr),
  table.header[Principle][Meaning][Example],
  [*Perceivable*], [Information can be presented in ways users can perceive.], [Alt text, captions, sufficient contrast.],
  [*Operable*], [Interface components can be operated by all users.], [Keyboard access, enough time, no seizure-triggering flashes.],
  [*Understandable*], [Information and operation are understandable.], [Clear labels and instructions, predictable behaviour, *helpful error messages*.],
  [*Robust*], [Works with current and future technologies, including assistive tech.], [Valid semantic markup that screen readers can interpret.],
)

#trap[
  "Clear labels and instructions so users know what to enter *and how to fix an error*" is *Understandable*, not Perceivable. Perceivable is about whether the information can be *sensed* at all.
]

Other standards: *EN 301 549* (European ICT accessibility standard adopted in Canada: websites, software, mobile apps, documents) and *platform guidelines* (iOS accessibility, Android TalkBack, Windows Narrator).

== The legal framework

#table(
  columns: (auto, 1fr),
  table.header[Law][What to know],
  [*Accessible Canada Act (ACA), 2019*], [Federal. Barrier-free requirements for federally regulated sectors (*banking, telecom, transportation*, federal services), with a goal of a barrier-free Canada *by 2040*. Federal digital services must meet at least WCAG 2.0 AA; the public sector increasingly requires WCAG 2.1 AA.],
  [*AODA (Ontario)*], [Accessibility for Ontarians with Disabilities Act: standards for information and communication, employment, public spaces, and procurement.],
  [*Other provinces*], [Quebec, Manitoba, Nova Scotia and British Columbia have their own accessibility laws.],
  [*Human rights codes*], [Provincial human rights codes create legal risk for discriminatory or inaccessible services.],
  [*CASL*], [Canada's Anti-Spam Legislation: you need *express or implied consent* to send commercial email. Why sign-up forms ask "Do you agree to receive emails?"],
)

#story("The professor's rule of thumb: federal, provincial, sectoral")[
  "I'm not going to ask you to name all six regulations." Look at compliance through three lenses: *federal* (e.g. ACA), *provincial* (e.g. AODA), and *sectoral* (banking, health, telecom). Keep a line open to *legal*; they'll tell you when rules change. Most legal disputes arise in *government services, healthcare and education*.
]

== "Every effort" and you can't cater to everyone

The professor was deliberately candid here:

- *Inclusive solutions still exclude someone.* A product can't suit every individual sensitivity (his example: a capture-the-flag gaming site is *meant* to be stimulating, with music).
- What protects you, legally and ethically, is proof that you made *every reasonable effort*: you followed the standards, offered *alternative routes* (a phone number or email for people who can't use the web form), gave people a *channel to raise problems*, and *documented* all of it.
- Courts look at whether reasonable options were provided. "Offending someone and oppressing someone are two different things."

#trap[
  Don't turn "you can't cater to everyone" into "so we don't need to try". The exam answer is: *meet the standards, provide alternatives, invite feedback, document your decisions, and keep improving.*
]

#selftest[
  #q[What does POUR stand for? Give an example for each.][Perceivable (captions/alt text), Operable (keyboard access), Understandable (clear labels and error messages), Robust (semantic markup that works with assistive tech).]
  #q[A portal gives clear labels and explains how to correct an error. Which WCAG principle is this?][Understandable.]
  #q[Which sectors does the Accessible Canada Act cover, and what is its target year?][Federally regulated sectors such as banking, telecommunications and transportation, plus federal services; barrier-free by 2040.]
  #q[What three lenses did the professor suggest for working out what a system must comply with?][Federal, provincial and sectoral.]
  #q[What protects an organization that can't accommodate every individual need?][Evidence of every reasonable effort: following standards, offering alternative routes, providing a feedback channel, and documenting decisions.]
]

= Building and testing accessibly

== Implementation strategies

#cards(
  ([Semantic HTML], [Proper *heading hierarchy*, *landmarks* (header, nav, main) and *ARIA labels* so screen readers can navigate.]),
  ([Focus management], [*Visible* focus indicators, *logical tab order*, *skip navigation* links.]),
  ([Visual & media], [Contrast ratios that meet WCAG; captions and described video; text that resizes without breaking layouts.]),
  ([Performance], [Responsive design; *low-bandwidth* and *older-device* performance; internationalization built in from the start.]),
  color: c-acc,
  cols: 2,
)

== Testing beyond an automated scan

#key[
  *Automated scanners* catch *technical violations* (missing alt text, low contrast). They *cannot* tell you whether a real person can complete a real task. Combine them with manual and human testing.
]

#table(
  columns: (auto, 1fr),
  table.header[Method][What it finds],
  [Automated accessibility scan], [Technical violations: contrast, missing labels, invalid markup.],
  [*Keyboard-only* testing], [Traps, unreachable controls, illogical focus order, invisible focus.],
  [*Screen-reader* testing (VoiceOver, TalkBack, NVDA)], [Unlabelled buttons, confusing reading order, dynamic content that isn't announced.],
  [Testing with *diverse real users*], [Unanticipated barriers, confusing language, cultural mismatches.],
  [*Constrained devices and networks*], [Failures on old phones, slow or capped data.],
  [*Multilingual* testing], [Problems "beyond simple translation": truncated text, wrong tone, dialect.],
  [*Task-completion* observation and metrics], [Where people actually drop off, and *who* drops off.],
)

#tip[
  "Outline testing beyond an automated scan" wants at least *two distinct* human or manual methods (keyboard-only *and* screen reader, or testing with users who rely on assistive technology), plus a *task-based* measure.
]

#selftest[
  #q[Give one semantic-structure practice and one keyboard/focus practice.][Semantic: meaningful heading hierarchy and landmarks (or ARIA labels). Keyboard/focus: visible focus indicator, logical tab order, or skip-navigation links.]
  #q[Why is one automated scan not enough to evaluate an online task?][It finds technical violations but can't show whether real users, including assistive-technology users, can actually complete the task.]
  #q[Name two distinct ways to test the accessibility of a web task besides an automated scan.][Any two: keyboard-only testing, screen-reader testing, testing with diverse users/assistive-tech users, observing task completion, testing on slow networks/old devices.]
]

= Evaluating products: the DEIA audit (Week 5)

The syllabus's Week 5 topic was *Evaluating Products for DEIA: frameworks and DEIA audits*. The sample midterm tested it in four ways: how an audit differs from QA, the audit areas, remediation plans, and prioritizing risk.

== DEIA audit vs traditional QA

#table(
  columns: (1fr, 1fr),
  table.header[Traditional QA][DEIA audit],
  [Does each *expected feature function* as specified? Bugs, regressions, performance, security.], [*In addition*, examines *power, access, representation, unequal impact and exclusion*: who can use it, who is harmed, whose needs were never in the spec.],
  [Tests against the requirements.], [Questions the requirements themselves ("why does sign-up need a credit card?").],
)

#key[
  *Both remain useful.* QA confirms the product works *as designed*; a DEIA audit asks whether the design works *for everyone it affects*. A feature can pass QA perfectly and still exclude a group. Neither replaces the other.
]

== What an audit looks at

The midterm asked you to "name the four audit areas in a DEIA evaluation." *The Week 5 slides aren't in this kit's source material, so check that exact list against your own slides.* Every version covers the dimensions the sample questions name:

#table(
  columns: (auto, 1fr),
  table.header[Dimension][Audit questions],
  [*Access / accessibility*], [Can people with different abilities, devices, connections and assistive technologies complete the key tasks? (WCAG, keyboard, screen reader, low bandwidth.)],
  [*Representation*], [Who appears in content, imagery, personas, research samples and training data? Who designed and tested it?],
  [*Unequal impact / outcomes*], [Do results differ by group? Completion, error, approval and complaint rates, *disaggregated*.],
  [*Power & exclusion*], [Who decides, who can contest a decision, which assumptions (bricks) shut people out, and is there a non-digital route?],
)

== Why averages aren't evidence

#case("90% completion")[
  A city reports that 90% of users completed its online permit form. That average can *hide* a 40% completion rate for screen-reader users or people on slow connections, and it says nothing about people who *never started* because they had no device. You need *disaggregated* results (by assistive technology, device, connection, language, age group, channel), *task-based* testing with affected users, and counts of people using *alternative routes*.
]

== Prioritizing risks

Not every finding can be fixed at once. Rank each one on four factors:

#cards(
  ([Severity], [How bad is the harm? Blocked from an essential service, or a minor annoyance?]),
  ([Likelihood], [How many people hit it, and how often?]),
  ([Recovery], [Can the user recover or work around it, or are they stuck (lost data, timed out, wrongly denied)?]),
  ([Alternatives], [Is there a viable alternative route (phone, in person, paper)? If not, priority rises.]),
  color: c-acc,
)

Example: *an emergency-alert sign-up with an unclear keyboard focus order and no phone alternative* is high severity (safety), likely for keyboard and screen-reader users, hard to recover from, with no alternative: fix first. A low-contrast footer link is lower priority.

== A meaningful remediation plan

#remember[
  A remediation plan is more than a bug list. It includes: *prioritized findings* (severity, likelihood, recovery, alternatives) · an *owner and a timeline* for each fix · the *resources/budget* committed · *interim measures* (alternative routes, communicated clearly) · *verification*: retesting with the affected users and assistive tech · *ongoing monitoring and feedback* channels, with results reported.
]

#selftest[
  #q[State one difference between traditional QA and a DEIA audit, and why both remain useful.][QA checks that expected features work as specified; a DEIA audit also examines access, representation, unequal impact, power and exclusion. Both are useful because a product can work as designed (QA) yet still exclude or harm some groups (audit).]
  #q[Why should a city that reports a 90% overall completion rate also look at disaggregated results?][The average can hide much lower completion for particular groups (screen-reader users, slow connections, older adults), and it excludes people who never started.]
  #q[Name the four factors for prioritizing an audit finding.][Severity, likelihood, recovery, alternatives.]
  #q[List four elements of a meaningful remediation plan.][Any four: prioritized findings; owners and timelines; resources/budget; interim alternative routes; verification by retesting with affected users; ongoing monitoring and feedback/reporting.]
]

= DEIA across the product lifecycle

#key[
  DEIA must be *integrated at every stage*. Treated as a final checklist before launch, it is *too late and too expensive* to fix fundamental exclusions. *Retrofitting* is costly and often incomplete.
]

#table(
  columns: (auto, 1fr),
  table.header[Stage][Questions and practices],
  [*Research*], [*Who are you talking to?* Are participants diverse across relevant dimensions? Do methods accommodate different communication styles and accessibility needs?],
  [*Design*], [Are personas based on *real diversity or stereotypes*? Does the design handle different devices, connection speeds and assistive technologies? Is the language clear and translatable?],
  [*Development*], [Semantic HTML and ARIA, keyboard support, contrast, responsive design, performance for slow connections, *internationalization architecture from the start*.],
  [*Testing*], [Automated scans + assistive-technology testing + diverse users + constrained devices + multilingual testing.],
  [*Launch & iteration*], [*Monitor usage across user segments* to ensure equitable outcomes; feedback loops; iterate.],
)

"A design optimized only for high-bandwidth desktop users with strong English fluency *automatically excludes significant user populations before a single line of code is written.*"

== Inclusive research

#trap[
  If your focus group is all smartphone-owning, English-speaking regulars aged 25–40, your research will "prove" that an app-only, English-only design works. *Who you research decides what you find.* Excluded groups become invisible in the data, and the product is built without them.
]

Practical moves: recruit deliberately (older adults, newcomers, people with disabilities, rural users, low-income users); offer *accessible formats* (phone, in person, interpreters, captioned sessions); *pay participants* fairly; go where people are (stores, community centres); "Learn from the Experts" (people with permanent disabilities); co-design with affected communities.

#selftest[
  #q[Name one inclusive practice for each of research, design, development and testing.][Research: diverse participants and accessible methods. Design: personas from real diversity; account for devices, bandwidth, assistive tech. Development: semantic HTML/ARIA, keyboard support, i18n architecture. Testing: assistive-technology testing with diverse users on constrained devices.]
  #q[What happens to a product when certain groups are left out of customer research?][Their needs are invisible in the data, so the product is optimized for those who were studied and excludes the rest, often only discovered after launch when fixes are expensive.]
]

= Canadian case studies

== CBC Gem and the TD mobile app (Week 2)

#table(
  columns: (1fr, 1fr),
  table.header[CBC Gem (public broadcaster, ACA obligations)][TD Bank mobile app],
  [*Closed captions* (deaf/hard-of-hearing users, language learners, sound-sensitive settings) · *Described video* (blind/low-vision users) · *English and French* interfaces, Indigenous-language content expanding · works across *devices and bandwidth* conditions, including rural and remote communities.], [*VoiceOver & TalkBack* support (independent banking for blind users) · *adjustable text size* without breaking layouts (older adults, low vision) · *plain-language mode* (cognitive disabilities, limited financial literacy) · seamless *English–French* switching in one app.],
)

== ArriveCAN (Week 4)

The COVID-era app that replaced *paper landing cards* for border health screening.

#lenses(
  [*What worked:* multilingual support; less physical contact during a pandemic; faster processing and shorter waits through pre-submission.],
  [*What excluded:* digital-literacy gaps (older adults, travellers from regions with low smartphone use); glitches and device incompatibility; screen-reader and cognitive-accessibility problems with complex forms; travellers without smartphones or reliable internet; *paper alternatives inconsistently communicated*.],
  left-label: "Benefits",
  right-label: "Challenges",
)

#remember[
  *ArriveCAN lesson:* "Speed and scale matter, but inclusive design cannot be an afterthought, even in a crisis." Rapid digital deployment needs *intentional design for diverse users, testing with excluded communities, co-design, continuous feedback, and viable non-digital alternatives*. Digital solutions can *remove some barriers while creating others*.
]

*Inclusive innovation* is innovation that *deliberately expands who can participate in, benefit from and contribute to* technological systems, redistributing access, agency and opportunity rather than privileging the already connected. Practices that support it: co-design with affected communities, testing with excluded groups, keeping non-digital routes, feedback loops, impact metrics.

== The TTC and Presto (the midterm case)

The professor's midterm case was the TTC's move from *paper transfers, tokens and passes* to the *Presto* fare card (rolled out by Metrolinx in the mid-2010s), which he called a disaster, especially at the points where TTC and GO Transit integrated. Use it as a template for any paper-to-digital transition:

- *Who was excluded?* Riders without bank cards or online accounts to load fares; older and low-literacy riders; people needing cash options; occasional riders and tourists.
- *What went wrong in design?* Unreliable readers; confusing rules at system boundaries; a forced switch before alternatives were reliable.
- *What should have happened?* Test with excluded riders, phase the transition, *keep alternatives until the digital route works for everyone*, measure failures by group and location.

#selftest[
  #q[State one benefit and one access challenge of ArriveCAN.][Benefit: e.g. multilingual support, faster processing, less contact. Challenge: e.g. travellers without smartphones or digital literacy; screen-reader difficulties; glitches; poorly communicated paper alternative.]
  #q[What is the central inclusive-design lesson of ArriveCAN?][Speed and scale don't remove the need for testing with excluded groups, co-design, feedback and viable non-digital alternatives; inclusion can't be an afterthought even in a crisis.]
  #q[Define inclusive innovation and name one supporting practice.][Innovation that deliberately expands who can participate in, benefit from and contribute to technology. Practice: e.g. co-design with affected communities, keeping non-digital alternatives, testing with excluded users.]
  #q[Name two features of the TD app that support inclusion.][Any two: VoiceOver/TalkBack support, adjustable text size, plain-language mode, English–French switching.]
]

= Diverse teams and collaboration (Week 7)

Week 7 reframes diversity *from a compliance obligation to a strategic asset*.

#table(
  columns: (1fr, 1fr),
  table.header[Compliance mindset][Innovation mindset],
  [Hiring quotas, avoiding discrimination lawsuits, satisfying HR.], [Leveraging varied experience, broader perspectives, *better problem-solving*.],
)

#remember[
  *35%*: ethnically diverse companies more likely to outperform industry medians (McKinsey). *19%*: higher innovation revenue with diverse management teams (BCG). *87%*: diverse teams make better decisions than individuals (Cloverpop).
]

== Reducing blind spots

- Early *voice recognition* trained mostly on male voices worked poorly for women; a team without gender diversity missed it until after launch, forcing *costly redesigns*.
- A team of right-handed designers puts key controls where left-handed users struggle.
- *Colour symbolism, reading direction, gestures and visual metaphors* vary across cultures; international team members catch unintended meanings.

Diversity has two dimensions: *demographic* (gender, race and ethnicity, age, ability, cultural and linguistic heritage) and *cognitive* (education and discipline, problem-solving approach, communication style, career path, technical specialization).

== Collaboration is a technical skill

#cards(
  ([Active listening], [Understand before responding; ask clarifying questions.]),
  ([Perspective integration], [Synthesize ideas into hybrid solutions.]),
  ([Productive disagreement], [Separate ideas from identity; argue merits.]),
  ([Adaptive communication], [Adjust style; respect cultural norms; make sure everyone can participate.]),
  color: c-acc,
  cols: 2,
)

Disagreement is managed, not avoided: #flow(color: c-acc)[Surface views][Analyze trade-offs][Synthesize a solution] with *psychological safety*: people disagree about ideas while keeping respect.

Inclusive team practices: facilitation where not just the loudest speak · safe channels to raise exclusion or bias · accommodating work styles · *explicit, objective decision criteria* · documenting decisions so everyone has context · accessible mentorship and growth.

#story("Diversity as a security requirement")[
  The professor linked this to cybersecurity: AI-driven attacks try *every* path into a system. Teams that only imagine one or two ways to log in or input data will miss the paths attackers find, so security teams now want *neurodivergent* thinkers, philosophers and psychologists. Designing only one "standard" path both *excludes users* and *narrows your view of risk*.
]

#selftest[
  #q[Give the three statistics from the Week 7 business case for diverse teams.][35% more likely to outperform (McKinsey, ethnically diverse companies); 19% higher innovation revenue (BCG, diverse management); 87% better decisions (Cloverpop).]
  #q[Give one example of a design blind spot caused by a homogeneous team.][E.g. voice recognition trained on male voices failing for women; right-handed control placement; culturally specific colours or gestures.]
  #q[What are the three steps for managing disagreement productively?][Surface views, analyze trade-offs, synthesize a solution.]
]

#summary[
  #table(
    columns: (auto, 1fr),
    table.header[Concept][Remember],
    [Usability vs accessibility], [Easy & satisfying vs usable *regardless of ability* (incl. assistive tech). Overlap = inclusive design. Accessible ≠ usable.],
    [Accessibility vs inclusion], [Ability barriers vs meaningful participation (language, income, literacy, trust too).],
    [Variability], [*Permanent · temporary · situational · progressive.* No average user.],
    [Persona spectrum], [Touch: one arm / arm injury / new parent. See: blind / cataract / distracted driver. Hear: deaf / ear infection / bartender. Speak: non-verbal / laryngitis / heavy accent.],
    [Microsoft framework], [Recognize Exclusion → Learn from Diversity → Solve for One, Extend to Many (curb cuts).],
    [Practice cycle], [Recognize barriers → engage communities → design solutions → iterate. A direction, not a state.],
    [Method not moral], [Measurable outcomes; links ethics to business; continuous improvement.],
    [Activity cards], [Get Oriented · Frame · Ideate · Iterate · Optimize. "Trust a computer to…, only a human to…". Mismatch.],
    [WCAG POUR], [Perceivable · Operable · Understandable (labels, errors) · Robust. Plus EN 301 549, platform guidelines.],
    [Law], [ACA 2019 (federal sectors, barrier-free by 2040) · AODA (Ontario) · other provinces · human rights codes · CASL (consent). Lens: federal / provincial / sectoral.],
    [Every effort], [Standards + alternatives + feedback channel + documentation. Inclusive products still exclude someone.],
    [Build], [Semantic HTML, headings, landmarks, ARIA · visible focus, tab order, skip links · contrast, captions · low bandwidth · i18n from the start.],
    [Test], [Automated scan *plus* keyboard-only, screen reader, diverse users, slow networks, multilingual, task completion.],
    [DEIA audit vs QA], [QA: features work as specified. Audit: *also* power, access, representation, unequal impact, exclusion. Both needed.],
    [Audit evidence], [Disaggregate! An overall 90% can hide 40% for one group. Count alternative-route use.],
    [Prioritize risk], [Severity · likelihood · recovery · alternatives.],
    [Remediation plan], [Prioritized findings, owners + timelines, budget, interim alternatives, verify with users, monitor & report.],
    [Lifecycle], [Research (who?) → design (real personas) → dev → test → launch & monitor by segment. Retrofitting is expensive.],
    [Cases], [CBC Gem (captions, described video), TD (screen readers, text size, plain language, bilingual), ArriveCAN (fast but excluded; keep alternatives), TTC/Presto.],
    [Teams], [35% / 19% / 87%. Demographic + cognitive diversity. Collaboration is technical. Surface → analyze → synthesize.],
  )
]
