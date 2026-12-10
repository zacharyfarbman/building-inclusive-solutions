#import "template.typ": *

// recommend / watch for / measure: the three closing moves for each area
#let moves(fix, risk, measure) = block(breakable: false, table(
  columns: (1fr, 1fr, 1fr),
  table.header[Recommend][Watch for (unintended consequence)][Measure],
  fix, risk, measure,
))

// area headings carry the exam's own area number in the badge; other sections have none
#let area(n, body) = heading(level: 1, numbering: (..) => str(n), body)

#show: guide.with(
  title: "Final Case: The Tim Hortons App",
  subtitle: "All 15 final-test areas applied to one case, a six-move method for case answers, a fully worked 10-mark answer, and the traps that cost marks",
  accent: c-case,
  intro: callout("What the final asks for", c-key)[
    *Case study: Tim Hortons Mobile App.* You'll think as a *business decision-maker* designing an inclusive digital product for Canada's diverse population, across 15 areas. The course's own warning: *"Do not simply memorize definitions. Be prepared to recommend design decisions, challenge business assumptions, identify unintended consequences and justify your recommendations from both a commercial and an inclusion perspective."* The six-move answer (page 3) hits all four, every time.
  ],
)

#set heading(numbering: none)

= The paper

*60 marks in 110 minutes*, a little under 2 minutes a mark. A sensible split: about 25 minutes for Part A, 40 for Part B, 25 for Part C, and 20 to spare for reading and checking.

#cards(
  ([Part A · 30 marks], [*15 multiple choice*, 2 marks each. Read every option: the distractors are absolutes, single-lens answers and "remove it for everyone".]),
  ([Part B · 20 marks], [*10 short answers*, 2 marks each. *Some ask for a definition*: one mark for the definition, one for a Tims example or why it matters.]),
  ([Part C · 10 marks], [*1 long answer*: a case like this guide's, with bullets. Answer each bullet in its own paragraph using the six moves below.]),
  color: c-case,
)

= The six-move answer

Every case question, from a 2-mark short answer to the 10-mark long answer, is answered with some or all of these moves:

#table(
  columns: (auto, auto, 1fr),
  table.header[\#][Move][What to write],
  [1], [*WHO*], [Name a *specific* group that is excluded or disadvantaged, ideally an *intersection* ("an older Francophone customer in a rural town with a prepaid phone"), not "some users".],
  [2], [*WHY*], [The *assumption* or brick behind it: "the design assumes every customer has a smartphone, a data plan and a credit card." This is where you *challenge business assumptions*.],
  [3], [*COST*], [The consequence in *both lenses*: commercial (revenue, penetration, loyalty, reputation, regulatory, operational) *and* inclusion (unequal outcomes, dignity, access).],
  [4], [*FIX*], [A *specific, feasible* recommendation. Prefer *equity* (keep the goal, change the route) and *parity across channels* over removing features.],
  [5], [*RISK*], [The *unintended consequence or trade-off* of your own fix, and how you'd limit it. This is what separates A answers from B answers.],
  [6], [*MEASURE*], [How you'll know it worked: a *disaggregated* metric, not downloads or overall satisfaction.],
)

#remember[
  *Who · Why · Cost · Fix · Risk · Measure.* Six moves. Two lenses (commercial + inclusion) inside "Cost" and "Fix".
]

#tip[
  For a *2-mark* question, two moves are usually enough (e.g. *Why* + *Fix*, or *Who* + *Cost*). For the *10-mark* long answer with bullets, answer *each bullet* with its own short paragraph, in the order given, and use all six moves across them. Label your paragraphs with the bullet's words so the grader can tick them.
]

#selftest[
  #q[List the six moves of a case answer.][Who, Why, Cost, Fix, Risk, Measure.]
  #q[Which move most directly shows you can "identify unintended consequences"?][Risk: naming the trade-off or side effect of your own recommendation and how to limit it.]
]

= The case brief

The test will give its own scenario. To practise, this guide uses a *hypothetical* version of the app built from the 15 areas. *It is an illustrative scenario, not a description of the real app*: always answer from the facts the test gives you.

#case("Tim Hortons app (practice scenario)")[
  Tim Hortons wants its app to drive loyalty and lower costs. The current design:
  - *App-exclusive offers*: the best weekly deals and the annual cup contest are *only in the app*.
  - *Rewards*: points per dollar spent; points *expire* after six months without a visit; top tiers for high spenders.
  - *Mobile order & pay*: credit card, or an in-app balance with a *\$10 minimum reload*. Some offers require a *\$7 minimum spend*.
  - *Account required*: email plus a mobile number verified by *SMS code*. Sign-in times out quickly.
  - *Languages*: English and French.
  - *Location*: asks for *"always on"* location to send nearby offers and points-expiry reminders.
  - *Personalization*: an algorithm picks offers from purchase history; the richest offers go to the most valuable customers.
  - *Drive-through pilot*: an AI voice assistant takes orders and suggests your usual.
  - *Research*: tested with a *focus group of frequent app users in downtown Toronto*.
  - *Success dashboard*: downloads, app revenue, app-store rating.
  - *Constraints*: a fixed budget for the next two quarters and a small development team.
]

Tims customers are *Canada*: rural and remote towns, Quebec and Francophone communities, newcomers speaking dozens of languages, Indigenous communities, older regulars, students, shift workers, truckers, people paying cash. A national, everyday brand with a very broad customer base is where *designing for the average* fails most visibly.

#selftest[
  #q[Name four assumptions built into the practice scenario's design.][Any four: everyone has a smartphone; a data plan; a credit card or spare cash for reloads; English or French fluency; a stable mobile number; comfort with always-on location; willingness to create an account; that frequent downtown users represent all customers.]
]

#area(1)[Diversity in product design]

*How age, culture, language, income, disability and digital literacy shape the customer experience.*

Every one of these changes *how a customer meets the same app*: a teen orders fast with one thumb; an older regular wants large text and the same order every day; a newcomer reads English slowly; a customer with arthritis struggles with small targets; a shift worker on a prepaid plan saves data; a Punjabi-speaking grandmother orders for the family through her grandson's phone.

#lenses(
  [Tims sells to almost everyone, so diversity *is* the market. Friction for any large segment shows up as abandoned orders and lost visits.],
  [Each segment needs different things to reach the same outcome (a fast, fair coffee run). Identity is intersectional: age × language × income compound.],
)

#moves(
  [Build a *persona spectrum* for the app (permanent, temporary, situational, progressive); larger tap targets, adjustable text, "repeat my usual" button, plain language.],
  [Too many options can clutter the app for everyone: keep the default flow simple and put adjustments in settings and onboarding.],
  [Order completion and time-to-order *by age group, language setting, text-size setting and device age*.],
)

#selftest[
  #q[Give two ways age and digital literacy change how a customer experiences the same ordering flow, and one design response.][E.g. older customers may need larger text/targets and find multi-step customizing confusing; low digital-literacy users may abandon at sign-up. Response: a "repeat my usual" one-tap order, adjustable text, plain-language steps.]
]

#area(2)[Equality vs equity]

*Offering every customer the same features, rewards and opportunities does not necessarily produce fair outcomes.*

"Every customer can download the app and get the same deals" is *equality*. But customers start from different places: some have no smartphone, data or credit card. Same opportunity, *different outcomes*: some get cheaper coffee, others pay full price.

#lenses(
  [Equity widens the base of customers who actually benefit from the loyalty program, which is the point of a loyalty program: more frequent visits from more people.],
  [Equity means *differentiated support* so outcomes are comparable: alternative ways to earn and redeem the same value.],
)

#moves(
  [*Keep the goal (rewarding loyalty), change the route*: physical loyalty card, phone-number lookup at the till, staff-applied offers, rewards per visit as well as per dollar.],
  [Extra channels add staff time and fraud risk at the till; keep it simple (scan a card or enter a phone number) and train staff.],
  [Reward redemption *by channel* and by visit frequency; share of rewards going to low-spend vs high-spend customers.],
)

#selftest[
  #q[Why are identical app-based rewards for every customer equality but not equity? Give one equitable change.][Everyone has the same opportunity, but customers without smartphones/data/cards can't use it, so outcomes differ. Change: e.g. a physical loyalty card or phone lookup at the till earning and redeeming the same rewards.]
]

#area(3)[The business case for inclusion]

*Inclusive design can increase revenue, market penetration, customer loyalty and competitive advantage.*

#table(
  columns: (auto, 1fr),
  table.header[Lever][In the Tims app],
  [*Revenue*], [More customers can order and redeem → more visits and bigger baskets. Accessible flows convert better for everyone.],
  [*Market penetration*], [Reach rural, Francophone, newcomer, older and lower-income customers who don't use the app today.],
  [*Loyalty*], [Customers who feel the program is *for them* come back. Older regulars are often the most frequent visitors.],
  [*Competitive advantage*], [Competitors' apps may exclude the same groups; the inclusive chain becomes the easy choice. Insight into diverse users is *hard to copy*.],
  [*Cost & risk*], [Fewer support calls and counter workarounds; lower legal and retrofit risk.],
)

Use a *break-even* line (Business guide §6): "If the accessible flow costs \$105k a year and each retained customer contributes \$75, it pays for itself at about 1,400 customers."

#moves(
  [Frame inclusive features as growth projects with targets: new active users in under-served segments, conversion and retention gains.],
  [Over-promising ROI damages trust in the program: use pilots and conservative assumptions.],
  [Incremental active users from target segments; conversion by segment; support-call reduction.],
)

#selftest[
  #q[Explain two ways inclusive design could increase Tim Hortons' revenue or competitive advantage.][E.g. reaching customers excluded today (rural, older, newcomer, Francophone) increases market penetration and visits; customers who feel included are more loyal; accessible flows convert better for everyone; understanding diverse users is hard for competitors to copy.]
]

#area(4)[Designing for the "average" customer]

*The risks of designing around the majority and overlooking smaller segments.*

The focus group (frequent app users downtown) *is* the "average" the app was built for. Smaller segments (rural customers on slow networks, older regulars, Indigenous communities, Quebec francophones outside Montreal, newcomers) each look small, but together they are a large share of visits, and some are *growing*.

#story("Auntie Pauline")[
  The automated drive-through proposal failed on a shareholder's insight: the customers it would lose weren't the average. They were regulars for whom a friendly two minutes at the window *was the product*. Averages miss that.
]

#moves(
  [Recruit research and test panels to match the *whole* customer base; set design requirements from the edges (one hand, sunlight, slow network, screen reader).],
  [Serving every edge case can slow releases: use the persona spectrum to find fixes that help many groups at once (*solve for one, extend to many*).],
  [Compare segment-level completion and retention against the average; flag any segment more than X points below.],
)

#selftest[
  #q[What is the risk of designing the app around its most common user?][Smaller segments (older, rural, newcomer, disabled, lower-income) are underserved and churn; averages hide this; the segments together are a large, sometimes growing share of revenue; legal and reputational risk.]
]

#area(5)[Digital exclusion]

*The consequences of exclusive discounts and rewards for customers who own smartphones or have reliable internet.*

App-only deals and an app-only cup contest create an *offline premium*: customers without a smartphone or reliable data *pay more for the same coffee* and are shut out of a national tradition. Those customers skew *older, lower-income, rural, newcomer and disabled*. The ArriveCAN lesson applies: going digital removes some barriers and *creates others*.

#lenses(
  [Downloads rise, but loyal offline regulars feel penalized; headlines like "Tims charges seniors more" cost more than the extra downloads earn; offline customers are invisible in the data.],
  [Unequal prices for the same product based on device ownership; exclusion from a shared cultural event; widening the digital divide.],
)

#moves(
  [*Offer parity*: core deals and contest entries available via a loyalty card, phone lookup, receipts or a kiosk; app-only perks limited to *convenience* (order ahead).],
  [Offline entries are harder to track and personalize; accept less data for those customers rather than forcing tracking.],
  [Offer redemption and contest participation *by channel*; complaints mentioning "no phone"; share of offline customers retained.],
)

#selftest[
  #q[Identify two unintended consequences of making the annual cup contest app-only, and one fix.][E.g. customers without smartphones (often older/lower-income/rural) are excluded and feel penalized; reputational backlash; offline regulars disengage. Fix: equivalent entries via physical cups/receipts/loyalty card or in-store codes.]
]

#area(6)[Accessibility vs usability]

*Meeting accessibility requirements doesn't mean a product is easy to use.*

The app might pass a WCAG scan (labelled buttons, decent contrast) and still be hard to use: the customization screens take 14 swipes with a screen reader, the SMS code *times out* before a slow typist finishes, the "order ready" alert is only a colour change, and the store picker needs precise map dragging.

#lenses(
  [Every extra step costs conversions for *everyone* (rush-hour customers, one-handed users). Usable accessibility is faster checkout.],
  [Accessible = *possible*; usable = *practical*. Screen-reader and motor-impaired users need both to order independently.],
)

#moves(
  [Test with assistive-tech users on *real tasks* (order a double-double, redeem a reward); add "repeat my usual", longer timeouts, haptic/sound/text alerts, list-based store picker.],
  [Changing familiar layouts can confuse existing users: roll out gradually and keep core navigation stable.],
  [Task completion and time-on-task for screen-reader, switch and large-text users vs all users; accessibility defects per release.],
)

#selftest[
  #q[Explain how the app could meet accessibility requirements yet still be hard to use, and how you'd test for it.][E.g. it's technically operable with a screen reader but ordering takes many steps and verification times out. Test with assistive-tech users completing real tasks (keyboard/screen-reader testing, timed tasks), not just automated scans.]
]

#area(7)[Cultural and linguistic inclusion]

*The business value, costs and operational challenges of accommodating different languages and cultural preferences.*

English and French are required, but Tims customers also speak Punjabi, Mandarin, Cantonese, Tagalog, Arabic, Spanish, Tamil, Cree, Inuktitut and many more. Culture also shapes *which offers make sense* (halal and vegetarian options, Ramadan hours, Lunar New Year), imagery, names and payment habits.

#table(
  columns: (1fr, 1fr, 1fr),
  table.header[Value][Costs][Operational challenges],
  [Reach and loyalty in fast-growing newcomer communities; trust; fewer ordering errors; brand as "Canada's" coffee.], [Translation and *ongoing* localization (every new offer and menu item), testing, support in more languages. Mostly *OpEx*.], [Menu names that don't translate; staff who speak only English/French at the counter; keeping languages in sync; quality of machine translation; regional dialects.],
)

#moves(
  [Prioritize languages by *data* (store-level demographics, requests); professional translation for the core flow and allergens; icons and photos for menu items; co-design Indigenous-language content with communities.],
  [Poor machine translation or stereotyped "cultural" offers can offend more than they include (the hijab/LCBO-offer problem): test with native speakers, let users set preferences rather than inferring them.],
  [Language-setting adoption; completion and error rates by language; support contacts by language; offer relevance feedback.],
)

#selftest[
  #q[Give one business benefit, one cost and one operational challenge of adding more languages to the app.][Benefit: reach and loyalty among newcomer communities / fewer ordering errors. Cost: ongoing translation and testing (OpEx). Challenge: keeping every new offer and menu item translated and accurate; counter staff and app speaking different languages.]
]

#area(8)[Personalization and algorithmic bias]

*How customer data, automated recommendations and targeted promotions can unintentionally reinforce inequality.*

The offer algorithm gives the richest offers to the *most valuable* customers, which means those who already spend most. Lower-spending customers get fewer deals, visit less, and look even less valuable next time: a *feedback loop*. Location-targeted offers favour dense urban areas. Purchase history misreads people (the coffee bought for a coworker; the Uber Eats driver sent to bars). Offers can clash with religion, diet or recovery. Customers who pay cash or decline tracking are invisible.

#lenses(
  [Short-term optimization for high spenders can cap growth: the cheapest new revenue is often lifting *occasional* customers' frequency. Creepy or offensive offers drive uninstalls.],
  [Personalization reproduces existing income and geography gaps; customers can't see or contest why they get worse deals.],
)

#moves(
  [Add *fairness constraints*: a baseline offer floor for everyone, caps on the gap; let users set dietary/cultural preferences and "not for me"; exclude sensitive inferences; explain "why this offer"; audit by region and segment.],
  [Fairness constraints may lower short-term offer ROI; frame it as growing frequency in under-served segments and test with A/B pilots.],
  [Offer value and redemption *by region, spend band and channel*; "not relevant" feedback rate; uninstall/opt-out after offers.],
)

#selftest[
  #q[How could the app's personalized offers unintentionally reinforce inequality? Give one safeguard.][They target the biggest spenders and urban locations, so lower-income and rural customers get fewer deals and visit less, which the model then reads as lower value (feedback loop). Safeguard: a baseline offer floor plus auditing offer distribution by segment/region.]
]

#area(9)[Economic inclusion]

*How payment methods, minimum spending requirements and loyalty programs can disadvantage lower-income customers.*

The scenario's *credit card or \$10 reload*, *\$7 minimum spend*, *points per dollar*, *top tiers for big spenders* and *six-month expiry* all favour customers with more money. A student buying a \$2 coffee can't use the app at all without a card or a \$10 reload; a pensioner who comes twice a week for a small coffee earns slowly and loses points to expiry.

#lenses(
  [Lower-income customers visit often: they are a *frequency* business. Barriers to small orders cut the most loyal traffic. Payment flexibility increases conversion.],
  [Equal rules (same points per dollar) produce unequal outcomes; minimum spends push people to overspend or exclude them.],
)

#moves(
  [Accept gift cards, prepaid cards and *cash top-up at the counter*; lower/remove reload minimums; offers that work on small orders; *visit-based* rewards alongside dollars; longer or paused expiry.],
  [More payment options add processing costs and fraud controls; per-visit rewards could be gamed by splitting orders (set a small minimum per visit, e.g. any paid item).],
  [Redemption rate by spend band; share of rewards to low-spend customers; payment-method mix; small-order conversion.],
)

#selftest[
  #q[Name two features of the app that disadvantage lower-income customers and an alternative for each.][E.g. \$10 minimum reload → cash top-up at the counter or smaller reloads; \$7 minimum spend → offers valid on any order; points per dollar with expiry → visit-based rewards and longer expiry; card-only → gift/prepaid cards.]
]

#area(10)[Inclusive customer research]

*The consequences of excluding demographic groups from market research, focus groups and product testing.*

A focus group of frequent downtown app users will confirm the app-only, English/French, card-only design, because *everyone it excluded wasn't in the room*. The result: launch-day surprises, expensive retrofits, and a dashboard that says "users love it" (ArriveCAN, Presto).

#moves(
  [Recruit beyond the app: *in-store intercepts*, rural and small-town stores, Quebec, newcomer and seniors' organizations, people with disabilities ("learn from the experts"), Indigenous communities (co-design, OCAP-respecting). Offer *accessible formats*, interpreters, and pay participants.],
  [Research costs time and money; recruit smartly with quotas based on customer demographics, and run lighter, more frequent sessions.],
  [Representation of research panels vs customer base; number of barriers found before vs after launch.],
)

#selftest[
  #q[What's the consequence of testing the app only with frequent downtown app users? Give one better approach.][The research validates a design that excludes everyone not represented (older, rural, newcomer, disabled, low-income), so problems appear after launch, when fixes cost more. Better: recruit a representative panel, including in-store and rural recruitment, assistive-tech users and newcomer groups, with accessible formats and compensation.]
]

#area(11)[Prioritization and budgeting]

*How to prioritize inclusive features when money, development capacity and timelines are limited.*

A worked roadmap for the scenario's two-quarter budget:

#table(
  columns: (auto, 1fr, 0.45fr),
  table.header[Phase][Items][Why here],
  [*Now* (Q1)], [Fix *blockers* and legal issues: screen-reader labels, focus order, longer SMS timeout and alternative verification (email/voice), contrast. *Quick wins*: staff can apply app offers at the till; phone-number lookup for rewards.], [Non-negotiables and low cost, high reach.],
  [*Next* (Q2)], [Physical loyalty card; cash top-up; offer-fairness floor; guest ordering; top two non-official languages by store data.], [High reach, moderate cost, revenue upside.],
  [*Later*], [Full kiosk redesign; more languages; voice ordering with a staffed option.], [Higher cost; needs pilot data.],
  [*Always*], [Inclusive requirements in every new feature; measure by segment.], [Cheaper than retrofitting.],
)

Use *(Reach × Severity × Business value) ÷ Effort*, with non-negotiables first, and check *alternatives*: if a group has *no* other route, priority rises.

#selftest[
  #q[With a small budget, which inclusive changes to the app should come first, and why?][Non-negotiables and blockers (accessibility/legal issues that stop people ordering or logging in), then low-cost, high-reach quick wins like staff-applied offers and phone lookup. They prevent the worst harm and give the most value per dollar.]
]

#area(12)[Privacy, security and inclusion]

*How authentication, mandatory account creation and personal data collection can discourage or exclude customers.*

The scenario requires an account, an email, an SMS-verified mobile number and *always-on location*. That deters privacy-conscious customers, excludes people without stable phone numbers (newcomers, prepaid users, shared phones), and breaks trust.

#story("Real-world anchor")[
  In 2022 Canada's privacy commissioners reported that the real Tim Hortons app had collected granular location data, including when the app was closed, without meaningful consent. Cite it as "the privacy commissioners' 2022 investigation" and use it as evidence that data collection can erode trust in a loyalty app; check the commissioners' report for details.
]

#lenses(
  [Every mandatory field and permission prompt lowers sign-up conversion; a privacy scandal costs trust, downloads and regulator attention.],
  [Those most wary of data collection (newcomers, abuse survivors, communities with histories of surveillance) are pushed out; SMS-only verification excludes people without stable phones.],
)

#moves(
  [*Guest ordering*; account optional with clear benefits; verification by email, voice call or SMS; location *only while ordering*, opt-in, with manual store choice; *data minimization*; plain-language, multilingual privacy summary.],
  [Fewer data points weaken personalization and fraud detection: use on-device or aggregate signals, and keep stronger checks only for stored balances.],
  [Sign-up completion by verification method; permission opt-in rates; account deletions and privacy complaints.],
)

#selftest[
  #q[Explain how mandatory account creation and always-on location could exclude customers, and propose two changes.][They deter privacy-conscious users and those without stable phones/emails, and erode trust (as the 2022 privacy investigation showed). Changes: guest ordering; location only while ordering (or manual store pick); multiple verification options; data minimization with plain-language notices.]
]

#area(13)[Measuring inclusive design]

*Measuring inclusion beyond downloads, revenue and overall satisfaction.*

The scenario's dashboard (downloads, app revenue, app-store rating) measures *only the people already using the app*. It can't see the customer who gave up at SMS verification, the rural customer whose app times out, or the regular who stopped coming after the contest went app-only.

#table(
  columns: (1fr, 1fr),
  table.header[Instead of…][Add…],
  [Downloads], [*Active use and task completion by segment*: device age, language, accessibility settings, region, age band (voluntary).],
  [App revenue], [*Channel parity*: value redeemed per customer through app vs card vs counter.],
  [App-store rating], [*Funnel drop-off* by step and segment; support contacts and complaint themes; accessibility defects and time to fix.],
  [Overall satisfaction], [*Satisfaction and retention by segment*; representation in research panels; offer distribution by region and spend band.],
)

Measure *respectfully*: voluntary self-ID, aggregates, opt-in research panels.

#selftest[
  #q[Why is a dashboard of downloads, revenue and app-store rating insufficient for an inclusive app? Name two better measures.][It only reflects people already succeeding with the app and averages away struggling groups, missing those who never start. Better: task completion/drop-off by segment, channel parity of rewards, retention by segment, accessibility defects, support contacts by theme.]
]

#area(14)[The cost of exclusion]

*The financial, reputational, regulatory and operational consequences of failing diverse customers.*

#table(
  columns: (auto, 1fr),
  table.header[Cost][In the scenario],
  [*Financial*], [Lost visits from offline and older regulars; lower frequency among low-spend customers; expensive retrofits after launch; lost contest engagement.],
  [*Reputational*], ["Seniors pay more at Tims"; privacy headlines; social-media backlash in communities that feel ignored; damage to an iconic Canadian brand.],
  [*Regulatory*], [Accessibility complaints (AODA, human rights codes), privacy commissioner investigations, consumer-protection scrutiny of opaque pricing.],
  [*Operational*], [Counter staff handling app failures and angry customers; support calls; failed orders and remakes; emergency fixes.],
)

#selftest[
  #q[Describe one financial, one reputational, one regulatory and one operational cost of excluding customers from the app.][Financial: lost visits/retrofits. Reputational: "seniors pay more" headlines, privacy backlash. Regulatory: AODA/human-rights complaints, privacy investigation. Operational: staff workarounds, support calls, failed orders.]
]

#area(15)[Ethical vs commercial decision-making]

*How leaders should respond when profitability, efficiency and inclusive design conflict.*

Conflicts in the scenario: the *AI drive-through* (labour savings vs human connection and voice-recognition bias against accents and speech differences); *always-on location* (better targeting vs privacy); *app-only offers* (downloads vs offline premium).

#remember[
  *Name the conflict → who bears the harm → look for a "both" option → apply non-negotiables (law, safety, dignity, privacy) → count long-term costs → decide, document, measure, revisit.*
]

#model(title: "Model reasoning: the AI drive-through")[
  The AI assistant could cut labour costs and speed up orders, but voice systems trained on narrow data misrecognize accents, speech disabilities and older voices, and it removes a human interaction that some regulars value (the professor's "Auntie Pauline" story). I'd *pilot* it in a few stores *with a staffed option always available* ("press to speak to a team member"), test it with customers with accents and speech differences before launch, and compare *order accuracy, time and satisfaction by customer group*, not just averages. Expand only where both cost and experience improve; document the results. That protects margin *and* the customers most at risk of being failed.
]

#selftest[
  #q[A board member wants app-only pricing to maximize downloads. How should a leader respond?][Acknowledge the goal (downloads, data), name who bears the harm (offline customers paying more), propose a "both" option (core deals on every channel, convenience-only app perks, incentives to download that don't penalize others), weigh reputational/regulatory costs, decide, document, and measure redemption by channel.]
]

= A fully worked case answer

#case("Practice question (10 marks)")[
  Tim Hortons plans to move its annual cup contest and its best weekly offers *entirely into the app*, require an account with SMS verification, and use purchase history to target offers. Leadership expects more downloads and better data. Evaluate the plan and recommend improvements. In your response:
  - identify two groups who could be excluded and the assumptions behind it (2);
  - explain the commercial and inclusion consequences (2);
  - recommend changes that balance business goals and inclusion (2);
  - identify one unintended consequence of your recommendation and how to manage it (2);
  - explain how you would measure success (2).
]

#model[
  *Excluded groups and assumptions.* The plan assumes every customer has a smartphone, a stable mobile number and a data plan, and is comfortable sharing personal data. Two groups at risk: *older regulars* who order at the counter and may not own or use a smartphone, and *newcomers on prepaid plans* who change numbers or share phones, often with limited English or French. These overlap: an older newcomer on a prepaid phone faces both barriers at once.

  *Consequences.* Commercially, the plan may raise downloads but alienate some of the most frequent visitors, create an "offline premium" story ("seniors pay more at Tims"), and leave the company blind to customers who don't use the app. It also invites privacy scrutiny, as the 2022 location-data investigation showed. From an inclusion view, it's *equality, not equity*: the same app is available to all, but outcomes differ by device, income and language; customers without phones are shut out of a national tradition.

  *Recommendations.* (1) *Offer parity*: contest entries and core deals also available through receipts, a physical loyalty card or a phone-number lookup at the till; keep app-only perks to convenience (order ahead). (2) *Inclusive sign-up*: guest participation, verification by email, voice call or SMS, longer timeouts, and data minimization with a plain-language privacy summary. (3) *Fair targeting*: a baseline offer for every member, preferences set by the customer, an audit of offer distribution by region and spend band.

  *Unintended consequence.* Offline channels mean less purchase data and more work at the counter, which may weaken personalization and slow service. I'd manage it by making counter redemption a one-scan step, training staff, and accepting less data from offline customers rather than forcing them into tracking; the loyalty gain outweighs it.

  *Measurement.* Beyond downloads: contest participation and offer redemption *by channel*; visit frequency of offline and older customers before and after; sign-up completion by verification method; complaints mentioning "no phone"; offer value by region. Success = downloads rise *without* a drop in offline customers' visits.
]

#tip[
  Count the moves in the model: *Who* (two groups + intersection), *Why* (assumptions), *Cost* (both lenses, a real anchor), *Fix* (three specific changes), *Risk* (named and managed), *Measure* (disaggregated, with a success condition). That's the pattern to copy.
]

= Traps that cost marks

#table(
  columns: (1fr, 1fr),
  table.header[Trap][Instead]
  ,
  [*Only the moral argument* ("it's the right thing to do").], [Add the commercial lens: revenue, loyalty, penetration, risk, cost.],
  [*Only the commercial argument.*], [Name who is harmed and whether outcomes are equitable.],
  [*"Make it accessible"* with no specifics.], [Say *what*: guest ordering, larger targets, staff-applied offers, French + top languages, visit-based rewards.],
  [*"Get rid of the app"* or "go back to paper".], [Keep the app's value; add *parity* across channels.],
  [*"Some users"*, "minorities".], [Name a specific intersectional customer.],
  [*Ignoring cost and capacity.*], [Phase it; quick wins first; break-even logic.],
  [*No unintended consequence.*], [Every fix has a trade-off: name it and how you'd manage it.],
  [*Measuring with downloads or overall satisfaction.*], [Disaggregate: completion, redemption, retention by segment and channel.],
  [*Memorized definitions without application.*], [One-line definition, then apply it to the scenario.],
)

#selftest[
  #q[A classmate's answer says: "The app should be more inclusive and accessible to all users, because inclusion is important." Name three ways to improve it.][Any three: name a specific (intersectional) excluded group; identify the assumption behind the exclusion; give the commercial consequence; make a specific recommendation; name an unintended consequence; give a disaggregated measure.]
]

#summary[
  #text(font: sans, weight: "bold", fill: c-case)[The six moves:] *Who · Why · Cost (commercial + inclusion) · Fix (equity, parity) · Risk (trade-off) · Measure (disaggregated).*
  #v(4pt)
  #table(
    columns: (auto, auto, 1fr),
    table.header[\#][Area][One-line answer in the Tims case],
    [1], [Diversity in design], [Age, culture, language, income, disability, literacy change the same flow. Persona spectrum; "repeat my usual".],
    [2], [Equality vs equity], [Same app ≠ same outcome. Keep the reward, change the route (card, phone lookup, staff-applied).],
    [3], [Business case], [Revenue, penetration, loyalty, advantage, lower cost/risk. Break-even ≈ cost ÷ contribution per customer.],
    [4], [Average customer], [Downtown frequent users ≠ Canada. Edges are large together and often loyal (Auntie Pauline).],
    [5], [Digital exclusion], [App-only deals = offline premium on older, low-income, rural, newcomer customers. Offer parity.],
    [6], [Accessibility vs usability], [Passing WCAG ≠ easy. Test real tasks with AT users; timeouts, steps, alerts.],
    [7], [Culture & language], [Value: reach, trust. Cost: ongoing localization (OpEx). Ops: menu sync, staff, MT quality. Prioritize by data; don't stereotype.],
    [8], [Personalization & bias], [Offers to top spenders → feedback loop; geography gaps; wrong inferences. Offer floor, preferences, audits, explain.],
    [9], [Economic inclusion], [Card-only, \$10 reload, \$7 minimum, points per dollar, expiry. Cash top-up, small orders, visit-based rewards.],
    [10], [Inclusive research], [Excluded from research = invisible in design. Representative panels, in-store/rural recruiting, paid, accessible.],
    [11], [Prioritize & budget], [Non-negotiables → (Reach × Severity × Value) ÷ Effort → Now/Next/Later → build in early.],
    [12], [Privacy & security], [Mandatory account, SMS-only MFA, always-on location deter and exclude. Guest mode, multiple factors, location only when ordering, minimize data. 2022 privacy investigation.],
    [13], [Measuring inclusion], [Not downloads/revenue/rating. Completion, drop-off, channel parity, retention, complaints by segment.],
    [14], [Cost of exclusion], [Financial · reputational · regulatory · operational.],
    [15], [Ethics vs profit], [Name → who's harmed → "both" option → non-negotiables → long-term costs → decide, document, measure. Pilot AI drive-through with a staffed option.],
  )
]
