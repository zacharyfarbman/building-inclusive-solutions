#import "template.typ": *

#show: guide.with(
  title: "The Business of Inclusion",
  subtitle: "The business case, the average-customer trap, digital and economic exclusion, CapEx/OpEx and ROI, prioritizing on a budget, measuring inclusion, the cost of exclusion, and ethics vs profit",
  accent: c-biz,
  intro: callout("Why this guide matters for the final", c-key)[
    The final asks you to "think from the perspective of a *business decision-maker*" and to justify recommendations "from both a *commercial* and an *inclusion* perspective." The professor was blunt before reading week: *"If you can't calculate the ROI on doing this, I, as an investor, don't care… you already have five QA testers, now you need a sixth? For what?"* This guide gives you the business vocabulary, the arithmetic and the stories to answer that investor.
  ],
)

= Thinking like a decision-maker

Every recommendation on the final should pass two tests at once:

#lenses(
  [Does it make or protect money? *Revenue* (new customers, bigger baskets), *market penetration*, *loyalty and retention*, *competitive advantage*, lower *cost* (support, retrofits), lower *risk* (legal, reputational).],
  [Does it widen who can participate, fairly? *Who* is excluded now, *why*, and does the change give them *comparable outcomes* (equity) rather than identical features (equality)?],
)

#key[
  A purely moral answer ("it's the right thing to do") won't convince the investor. A purely commercial answer ("it makes money") misses the course. *The marks are in connecting the two*, and in naming the *trade-off* honestly.
]

== Four reasons inclusive design is good business (Week 4)

#cards(
  ([Expanded market reach], [About *22% of Canadians* have at least one disability (course figure). Designing for them captures that market *and* improves everyone's experience.]),
  ([Risk reduction], [Proactive accessibility reduces legal risk under human rights codes and the ACA, and avoids *costly retrofits and litigation*.]),
  ([Enhanced usability], [Clear navigation, readable fonts and keyboard support help *everyone*, especially in bright sunlight or noise.]),
  ([Innovation], [Diverse teams and inclusive constraints produce better ideas: 35% / 19% / 87% (Week 7), curb-cut effects.]),
  color: c-biz,
  cols: 2,
)

Canadian banks are cited as investing in accessible mobile banking, voice interfaces and multilingual support, which *improves security, reduces support costs and reaches underserved communities*.

#selftest[
  #q[Give four business reasons for inclusive design.][Expanded market reach (e.g. 22% of Canadians with a disability), risk reduction (legal, retrofit costs), enhanced usability for all, innovation/competitive advantage.]
  #q[Why does a purely moral argument often fail with investors?][Investors decide on returns and risk; without a measurable benefit (revenue, cost, risk), inclusion looks like an optional cost. Linking it to business outcomes makes the case fundable.]
]

= The stories are your evidence

The professor said his examples "are not in vain": the short answers test whether you can *talk the way he talks about things in class*. Use one as evidence in a case answer.

#table(
  columns: (0.75fr, 1.7fr, 1fr),
  table.header[Story][What happened][The lesson],
  [*BlackBerry*], [Its QWERTY keyboard was designed around how people of every background actually typed: an "addictive", inclusive design that made it a status symbol. Then the *Storm* touchscreen copied Apple, flopped, and the company never recovered (plus overconfidence and investor infighting).], [Design for real users made it; abandoning that for imitation broke it.],
  [*Blockbuster*], [Offered Netflix cheaply in the late 2000s and said nobody would watch online. Gone within a few years.], [Ego about "how customers behave" ignores who your customers are becoming.],
  [*Beck Taxi vs Uber*], [Taxis treated riders poorly, with no reviews and no app. Innovators warned them around 2010–12; Uber arrived in 2013 and took the market.], [Ignoring the experience and options of diverse riders created an opening.],
  [*Craigslist vs Kijiji*], [Craigslist looked terrible but mirrored the newspaper classifieds people knew, and won.], [Inclusive = *functional and familiar*, not just pretty.],
  [*Tim Hortons automated drive-through*], [A proposal to replace drive-through staff with AI that remembers your order. Technically doable. A shareholder objected: for some regulars, two minutes with "Auntie Pauline" at the window is the bright spot of their day.], [Convenience isn't the only value. *Human connection is part of the product*; automating it can lose loyal customers.],
  [*Boxed by Paramount*], [A COVID-era pickup store: order on a screen, food appears in a lit cubby. Accessible and high-tech, but it felt like "prison food" for a messy, social, blue-collar meal. It closed.], [Technically accessible ≠ inclusive of what the experience *means* to customers.],
  [*Visa & airport concierge services*], [You can apply yourself, or pay for a "handheld" service; the auntie from India visiting family will pay to have it done for her.], [*Tiered options* can be both inclusive and profitable.],
  [*"Starbucks is a data company that sells coffee"*], [Uber is a data company; McDonald's is real estate.], [Loyalty apps are data businesses, so data ethics *is* business strategy.],
)

#tip[
  One well-chosen story plus one sentence on its lesson is worth more than a paragraph of generalities. "Like the automated drive-through proposal, removing the human order option would lose customers who value the interaction…"
]

#selftest[
  #q[What lesson about inclusive design does the automated Tim Hortons drive-through story teach?][Efficiency isn't the only value: for some customers the human interaction is part of why they come, so automating it away can lose loyal (often older or isolated) customers.]
  #q[Why did Craigslist beat a better-looking competitor?][It was functional and mirrored the familiar newspaper-classifieds layout people already knew; inclusive design is about what works for users, not what looks modern.]
  #q[What does "Starbucks is a data company that happens to sell coffee" imply for a loyalty app?][The app's real asset is customer data, so how data is collected, used and shared is a core business and inclusion decision, not a side issue.]
]

= The average-customer trap

#key[
  *Designing for the "average" customer designs for nobody in particular and excludes the edges.* The average hides the segments that are *growing* (older adults, newcomers), *profitable* (loyal regulars), or *legally protected* (people with disabilities).
]

Risks of designing around the majority:

- *Lost revenue at the margins*: many small segments add up to a large share (the "long tail"). About *one in five Canadians is 65 or older*; about *one in four is an immigrant* (Statistics Canada, 2021 census); 22% have a disability (course figure). These overlap, but none is an edge case.
- *Hidden failure*: the averages look fine (high overall satisfaction) while specific groups quietly churn.
- *Mythical user*: there is no average body, hand, eyesight or income. A product fitted to the average fits few people well.
- *Brittleness*: designs for one context break under situational limits (sunlight, noise, one hand) that hit *everyone* sometimes.
- *Missed innovation*: solving for the edges (*Solve for One, Extend to Many*) often produces features the majority ends up loving (captions, voice, dark mode).

#compare(
  [Most of our customers are 25–45 and tech-savvy, so we'll design for them. Others can adapt.],
  [Our core users are 25–45, but older regulars visit more often and new Canadians are our fastest-growing segment. Designing only for the core risks churn among our most frequent visitors. We'll design the core flow to work for them too (larger targets, plain language, French + top languages) and measure completion by segment.],
)

#selftest[
  #q[Give three risks of designing a product around the majority of customers.][Any three: losing many small but sizeable segments; averages hide failing groups; no "average" person exists; designs break under situational limits; missed innovation from solving for the edges; legal risk.]
]

= Digital exclusion

#key[
  *Digital exclusion* means people can't fully use a service because of *device, connectivity, cost of data, digital skills, or trust*. When a business makes *discounts, rewards or the best prices app-only*, it charges a *premium for being offline*, and that premium falls on people who are often *older, lower-income, rural, newcomers, or have disabilities*.
]

Who is affected by an app-only deal, and why:

#table(
  columns: (auto, 1fr),
  table.header[Customer][Barrier],
  [Older adult], [No smartphone, or finds the app hard to use; prefers to pay at the counter.],
  [Lower-income customer], [Prepaid or no data plan; older phone that can't run the latest app version.],
  [Rural or remote customer], [Patchy coverage; slow connection at the store.],
  [Newcomer], [No Canadian phone number yet; the app's languages; unfamiliar sign-up norms.],
  [Person with a disability], [Inaccessible app flows; easier to order from a person.],
  [Privacy-conscious customer], [Won't install an app that wants location and personal data.],
  [Teen or child buying with cash], [No card, no account, no phone.],
)

Consequences: *equal prices become unequal*. Digital-first customers pay less; others subsidize them. Business consequences: alienated loyal customers, reputational risk ("Tims charges seniors more"), complaints, pressure from advocates, and lost data on exactly the customers you understand least.

== Inclusive alternatives (keep the benefit, change the route)

- *Scannable printed or plastic loyalty card* linked to the same rewards account (no phone needed).
- *In-store redemption*: staff can apply the offer at the counter; offers printed on receipts or posted in store.
- *Phone-number lookup* at the till instead of an app scan.
- *Kiosk* in store with the same deals, accessible and multilingual.
- *Lite version* of the app or a mobile website that works on older phones and slow networks.
- *Offer parity*: core value deals available on every channel; app-only extras limited to *convenience* features (skip the line), not price.

#trap[
  "Remove the app" or "make everything paper again" is not the answer. The app brings real value (speed, personalization, accessibility features for some users). The answer is *parity of core value across channels*, with the app adding convenience.
]

#selftest[
  #q[What is the consequence of making discounts available only through a smartphone app?][Customers without smartphones, data, digital skills or trust in the app pay more for the same product: an offline premium that falls mainly on older, lower-income, rural, newcomer and disabled customers, with reputational and loyalty costs for the business.]
  #q[Propose two alternatives that keep a loyalty discount available to customers without smartphones.][Any two: a physical loyalty card linked to the same account; phone-number lookup at the till; staff-applied in-store offers; an accessible kiosk; a lightweight mobile site.]
]

= Economic inclusion

How payment and loyalty design can disadvantage lower-income customers:

#table(
  columns: (auto, 1fr, 1fr),
  table.header[Design choice][Why it excludes][Inclusive alternative],
  [*Credit/debit card required* in the app], [Unbanked or underbanked customers, youth, newcomers without a card.], [Gift cards, prepaid cards, *cash top-up at the counter*, pay in store.],
  [*Minimum reload* (e.g. must load \$25)], [Ties up money people can't spare.], [Small reloads, or pay per order.],
  [*Minimum spend* for an offer or for mobile ordering], [Pushes people to spend beyond budget, or shuts them out.], [Offers that work on small orders; per-visit rewards, not just per-dollar.],
  [*Points per dollar*, tiers for big spenders], [Rewards go to those who already spend most; equal treatment, unequal outcomes.], [Rewards on *visits/frequency*, not only dollars; a floor of offers for everyone.],
  [*Short point expiry*], [Occasional customers lose what they earned.], [Longer expiry, reminders, ability to pause.],
  [*Data-heavy app*], [Uses up limited prepaid data.], [Lightweight app, offline-capable store card.],
  [*Delivery or service fees*], [Hit hardest on small orders.], [Transparent fees; pickup options.],
)

#key[
  *Equal rules, unequal outcomes.* "Everyone earns 10 points per dollar" *sounds* fair. But a customer who spends \$3 a visit takes far longer to reach a reward than one who spends \$15, and loses points to expiry first. That's the equality-vs-equity lesson applied to loyalty.
]

#selftest[
  #q[Explain how a "points per dollar" loyalty program can be equal but not equitable.][Everyone gets the same rate, but lower-income customers spend less per visit, so they reach rewards more slowly (and lose points to expiry), while high spenders are rewarded most.]
  #q[Name three payment or loyalty rules that disadvantage lower-income customers.][Any three: card-only payment, minimum reloads, minimum spend thresholds, points per dollar/tiered rewards, short expiry, data-heavy apps, small-order fees.]
]

= Money basics: CapEx, OpEx, ROI and break-even

You don't need to be an accountant, but you need to talk like the person who signs the budget. These ideas come from the course's CapEx/OpEx template (a ride-hailing platform).

#table(
  columns: (auto, 1fr),
  table.header[Term][Meaning],
  [*CapEx* (capital expenditure)], [Cash spent on *long-lived assets*: qualifying software builds, equipment, kiosks. Reduces cash *now*.],
  [*OpEx* (operating expenditure)], [The *ongoing* cost of running things: staff, hosting, support, translation upkeep, testing, marketing.],
  [*Depreciation*], [Spreads a capital cost over its *useful life* (straight-line: cost ÷ years). Reduces operating profit each year.],
  [*Gross bookings vs revenue*], [Total customer spending is not what the business keeps; revenue is the retained share.],
  [*Contribution per unit*], [Revenue per unit − variable cost per unit. What each extra sale adds toward fixed costs.],
  [*Break-even*], [Fixed costs ÷ contribution per unit = units needed for operating profit ≥ 0.],
  [*ROI*], [(Benefit − cost) ÷ cost. *Payback period* = upfront cost ÷ annual net cash benefit.],
)

== The template, worked

Inputs: 100,000 rides a year at \$20 average fare; the platform keeps 25%; payment processing is 2% of fares; support costs \$0.50 a ride; staff \$150k, hosting \$35k, marketing \$60k, office \$45k; \$100k of capital investment with a 5-year life.

```txt
Gross bookings      100,000 × $20            = $2,000,000   (not the platform's money)
Platform revenue    25% of $2,000,000        =   $500,000
Cash OpEx           processing $40k + support $50k + staff $150k
                    + hosting $35k + marketing $60k + office $45k = $380,000
Earnings before depreciation  500k − 380k     =   $120,000
Depreciation        $100k ÷ 5 years          =    $20,000
Operating profit    120k − 20k               =   $100,000   (margin 100/500 = 20%)
Simple cash         120k − 100k CapEx        =    $20,000   (CapEx hits cash now)
Contribution/ride   $5.00 − $0.40 − $0.50    =      $4.10
Break-even rides    (380k − 90k variable + 20k) ÷ 4.10 = 310k ÷ 4.10 ≈ 75,610 rides
```

#tip[
  Notice: *CapEx reduces cash this year far more than it reduces operating profit*, because depreciation spreads it out. That's why a one-time build (an accessible ordering flow) is often easier to justify than it looks, while *recurring* costs (translation upkeep, extra staff) need a recurring benefit.
]

== Applying it to an inclusive feature (hypothetical numbers)

A coffee chain's app team proposes an *accessible, plain-language ordering flow plus three more languages*.

```txt
CapEx (build, capitalized)          $180,000   → depreciation $60,000/yr over 3 years
OpEx  (translation upkeep, AT testing) $45,000/yr
Annual accounting cost               $60,000 + $45,000 = $105,000
Value of one retained/new customer   $250/yr in sales × 30% contribution margin = $75/yr
Customers needed to break even       $105,000 ÷ $75 ≈ 1,400 customers
If 4,000 customers are gained/kept   4,000 × $75 = $300,000 contribution
Annual net benefit                   $300,000 − $105,000 = $195,000   → ROI ≈ 186%
Cash payback on the build            $180,000 ÷ ($300,000 − $45,000) ≈ 0.7 years
```

Plus *avoided costs* that don't show up as sales: fewer support calls and in-store fixes, lower legal and retrofit risk, and protected reputation.

#key[
  The decisive line in an exam answer is often the *break-even*: "This only needs about 1,400 customers, out of a customer base in the millions, to pay for itself; the population it serves is far larger." *State your assumptions*, because the grader is checking reasoning, not your exact numbers.
]

#selftest[
  #q[Distinguish CapEx from OpEx with an inclusive-design example of each.][CapEx: one-time spending on long-lived assets, e.g. building an accessible ordering flow or buying accessible kiosks. OpEx: ongoing running costs, e.g. translation upkeep, accessibility testing each release, extra support staff.]
  #q[A feature costs \$90,000 a year and each customer it brings contributes \$60 a year. How many customers does it need to break even?][\$90,000 ÷ \$60 = 1,500 customers.]
  #q[Why does a capital build reduce cash more than operating profit in its first year?][Cash leaves all at once, but depreciation spreads the cost over the asset's useful life, so only part of it counts against operating profit each year.]
]

= Prioritizing with limited money, people and time

Final area 11: *how should a business prioritize inclusive features when budget, development capacity and timelines are limited?*

== Step 1: non-negotiables first

Some items aren't "features" to trade off: *legal requirements* (ACA/AODA/WCAG obligations, human rights, privacy law), *safety*, and *blockers* that stop a group from completing a core task at all (can't pay, can't order, can't log in). These come first.

== Step 2: score the rest

#remember[
  *Priority ≈ (Reach × Severity × Business value) ÷ Effort.* Reach: how many people (including situational users). Severity: blocked vs annoyed. Business value: revenue, retention, cost or risk. Effort: cost and time (CapEx and ongoing OpEx).
]

Also weigh *who carries the harm* (vulnerable groups, essential services) and whether an *alternative route* exists (no alternative → higher priority; the same factors as an audit: severity, likelihood, recovery, alternatives).

== Step 3: phase it

#table(
  columns: (auto, 1fr),
  table.header[Phase][What goes in],
  [*Now*], [Non-negotiables, blockers, and *quick wins* (contrast, labels, focus order, plain-language copy, in-store redemption of app offers).],
  [*Next*], [High-reach improvements: French + top languages, guest checkout, alternative MFA, physical loyalty card.],
  [*Later*], [Larger builds: voice ordering, kiosk redesign, personalization fairness tooling.],
  [*Always*], [Build inclusion into new work (it's cheaper than retrofitting); measure by segment; revisit.],
)

#tip[
  Say *why it's cheaper now*: retrofitting is expensive and often incomplete; adding accessibility to a design costs little compared with re-engineering a shipped product. "Make inclusion decisions explicit and early."
]

#trap[
  Don't prioritize *only* by headcount. The largest group may be well served already, while a smaller group is completely blocked from an essential task. A pure "most users first" rule rebuilds the average-customer trap.
]

#selftest[
  #q[What should come first when prioritizing inclusive features on a tight budget?][Non-negotiables: legal/accessibility obligations, safety issues, and blockers that stop any group completing a core task.]
  #q[Give the priority formula and explain one factor.][(Reach × Severity × Business value) ÷ Effort. E.g. severity: whether people are completely blocked or merely inconvenienced.]
  #q[Why is "fix whatever affects the most users" an incomplete prioritization rule?][It can ignore smaller groups who are completely blocked or harmed in essential tasks, and it repeats the design-for-the-average trap.]
]

= Measuring inclusive design

Final area 13: measure inclusion *beyond downloads, revenue and overall satisfaction*. Those numbers are *averages of the people you already serve*; they can rise while particular groups are excluded, and they never count people who gave up or never started.

#table(
  columns: (auto, 1fr),
  table.header[Measure][Why it shows inclusion],
  [*Task completion by segment*], [Order, sign-up and redemption completion by device age, language, assistive-technology use, age group, region.],
  [*Funnel drop-off*], [*Where* different groups abandon: sign-up, verification, payment.],
  [*Time on task & error rates*], [Accessible but slow = not usable.],
  [*Accessibility defects*], [Count, severity and *time to fix*; regressions per release.],
  [*Channel mix and parity*], [Share of customers using the app vs counter/kiosk/card, and whether *each channel gets equal value* (offers redeemed per channel).],
  [*Offer and reward distribution*], [Who receives and redeems offers, by region and segment: is personalization widening gaps?],
  [*Support contacts and complaints*], [Volume, themes and channel: "couldn't log in", "no French", "can't use without a phone".],
  [*Retention by segment*], [Are older or occasional customers churning faster?],
  [*Representation in research*], [Who was in the research and testing panels, compared with the customer base.],
  [*Privacy & trust signals*], [Opt-out rates, permission denials, account deletions.],
)

#key[
  *Measure respectfully.* Don't force people to disclose identity. Use *voluntary, optional self-identification*, device/assistive-tech signals users agree to share, *aggregated* reporting, and *research panels*. Data minimization still applies.
]

#selftest[
  #q[Why are downloads, revenue and overall satisfaction insufficient measures of inclusive design?][They average over people already using the product; they can rise while specific groups fail or leave, and they never count people who couldn't start.]
  #q[Name three measures that would show whether an app is inclusive.][Any three: task completion by segment, funnel drop-off, time on task/errors, accessibility defects, channel parity, offer distribution, support contacts, retention by segment, research representation.]
  #q[How can a business measure inclusion without collecting excessive personal data?][Voluntary self-identification, aggregated reporting, consented device/assistive-tech signals, and dedicated research panels.]
]

= The cost of exclusion

Final area 14 names four lenses. Use all four:

#cards(
  ([Financial], [Lost customers and market share, lower lifetime value, *expensive retrofits*, compensation and legal costs.]),
  ([Reputational], [Negative press and social media, advocacy campaigns, loss of trust (especially with communities that already distrust institutions).]),
  ([Regulatory], [Human rights complaints, ACA/AODA enforcement and audits, privacy commissioner investigations, penalties that are increasing.]),
  ([Operational], [More support calls, in-store workarounds, staff time, failed orders, emergency fixes, inconsistent processes.]),
  color: c-biz,
  cols: 2,
)

Plus the *human* cost (Week 2): when systems exclude, real people lose access to essential services, economic opportunity, social connection and civic participation.

#selftest[
  #q[Name the four kinds of cost of exclusion and give an example of each.][Financial (lost sales, retrofits), reputational (bad press, lost trust), regulatory (human-rights complaints, ACA/AODA, privacy investigations), operational (more support calls, staff workarounds).]
]

= When ethics and profit conflict

Final area 15. Real conflicts happen: an automated drive-through cuts labour costs but loses human connection; location tracking boosts personalization but erodes trust; app-only deals push adoption but create an offline premium.

== A decision method

#flow(color: c-biz)[1 · Name the conflict honestly][2 · Who bears the harm, how badly?][3 · Look for a "both" option][4 · Apply non-negotiables][5 · Count long-term costs][6 · Decide, document, measure, revisit]

+ *Name the conflict*: what's gained (cost, speed, revenue) and what's lost (access, dignity, trust).
+ *Who bears the harm?* Severity and vulnerability. Is it an essential service? Is there an alternative?
+ *Look for a "both" option*: phase the change, keep an alternative route, pilot first, offer tiers, limit the scope (e.g. automate the busy morning lane, keep a staffed lane).
+ *Non-negotiables*: law, safety, dignity, privacy. These aren't traded for margin.
+ *Count long-term costs*: churn, reputation, regulatory risk and retrofits often outweigh short-term savings.
+ *Decide, document, measure, revisit.* The professor's "every effort" point: proof that you weighed the options and built alternatives is both ethical and legally protective.

#lenses(
  [Leaders answer to shareholders, so ignoring cost isn't credible. Inclusion that *pays for itself* (reach, retention, avoided risk) is the strongest case; where it doesn't, phase it and keep the cheapest effective alternative.],
  [Some groups shouldn't pay the price of efficiency. A good decision *limits harm* (alternatives, transparency, consent) and treats people with dignity, not as edge cases.],
  left-label: "Commercial reality",
  right-label: "Inclusion commitment",
)

#compare(
  [We should never automate because it hurts people. / We should automate because it's cheaper.],
  [Pilot AI ordering in the drive-through *with a staffed option kept*, measure order accuracy and satisfaction by customer group (older, accented speakers, hard of hearing), and expand only where both cost and experience improve.],
)

#selftest[
  #q[List the six steps of the ethics-vs-profit decision method.][Name the conflict; identify who bears the harm and how badly; look for a "both" option; apply non-negotiables; count long-term costs; decide, document, measure and revisit.]
  #q[Give a "both" option for a chain that wants to make its best discounts app-only to drive downloads.][E.g. keep core discounts available on every channel (loyalty card, phone lookup at the till) and make app-exclusive perks convenience-based (skip the line), measuring offer redemption by channel.]
]

#summary[
  #table(
    columns: (auto, 1fr),
    table.header[Concept][Remember],
    [Two lenses], [Commercial (revenue, penetration, loyalty, advantage, cost, risk) + inclusion (who, why, equity). Connect them; name the trade-off.],
    [Four business reasons], [Market reach (22% disability) · risk reduction · usability for all · innovation.],
    [Stories], [BlackBerry · Blockbuster · Beck Taxi/Uber · Craigslist · Tims automated drive-through (Auntie Pauline) · Boxed by Paramount · tiered visa services · Starbucks = data company.],
    [Average customer], [Hides growing, loyal and protected segments; 1 in 5 Canadians 65+, 1 in 4 immigrants.],
    [Digital exclusion], [App-only deals = an offline premium. Fix: offer parity across channels (card, phone lookup, staff, kiosk, lite web).],
    [Economic inclusion], [Card-only, reload minimums, minimum spend, points-per-dollar, expiry, data-heavy apps. Equal rules ≠ equal outcomes.],
    [Money], [CapEx (long-lived, cash now) · OpEx (recurring) · depreciation (cost ÷ life) · contribution = price − variable cost · break-even = fixed ÷ contribution · ROI = (benefit − cost) ÷ cost.],
    [Prioritize], [Non-negotiables first → (Reach × Severity × Value) ÷ Effort → phase Now/Next/Later → build in early.],
    [Measure], [Completion & drop-off by segment, errors, defects, channel parity, offer distribution, complaints, retention, research representation. Voluntary, aggregated.],
    [Cost of exclusion], [Financial · reputational · regulatory · operational (+ human).],
    [Ethics vs profit], [Name it → who's harmed → "both" option → non-negotiables → long-term costs → decide, document, measure, revisit.],
  )
]
