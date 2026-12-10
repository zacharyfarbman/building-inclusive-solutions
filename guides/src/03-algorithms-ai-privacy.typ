#import "template.typ": *

#show: guide.with(
  title: "Algorithms, AI & Privacy",
  subtitle: "Algorithmic bias, proxies and signals, personalization, AI risks and governance, Indigenous data sovereignty, and how privacy and security choices include or exclude (Weeks 3, 4 and 8)",
  accent: c-ai,
  intro: callout("Why this guide matters for the final", c-key)[
    Final-exam area 8 (*Personalization and Algorithmic Bias*) and area 12 (*Privacy, Security and Inclusion*) live here. In the professor's words, Week 4 is where "the heartbeat of this course races": past the senses (seeing, hearing, touching) to the *hidden* exclusion inside algorithms, recommendations and data collection.
  ],
)

= Why algorithms are not neutral

*Algorithmic bias* happens when computer systems *reflect or amplify human biases*, producing unfair outcomes for certain groups. They look objective, but:

#cards(
  ([Built by people], [with unconscious biases and limited perspectives.]),
  ([Trained on history], [Historical data records *past discrimination*, and the model learns it.]),
  ([Optimized for a metric], [Profit, clicks, "past success", which may disadvantage minorities.]),
  ([Fed by proxies], [Features that stand in for protected traits.]),
  color: c-ai,
)

== Historical data: the hiring example

A resume screener is trained on the people *previously hired* into a male-dominated technical role. It learns what those people looked like on paper and *reproduces past hiring patterns* rather than assessing current capability or potential.

#key[
  A model can discriminate *without ever seeing race or gender*. If the past was biased, anything correlated with the old pattern (a women's sports team, a non-European name, a foreign university, a gap for caregiving) becomes a negative signal.
]

Slide evidence: a 2023 study of Canadian tech companies found AI screening reduced interview rates for *non-European names by 23%* with identical qualifications. Systems downranked "women's soccer team"; *newcomers'* international education scored lower; *Indigenous* names and community involvement were undervalued; *Francophone* bilingual candidates were missed by English-optimized systems.

== Proxies

A *proxy* is a feature that isn't a protected characteristic but *correlates* with one.

#table(
  columns: (auto, 1fr),
  table.header[Proxy][What it can stand in for],
  [*Postal code*], [Neighbourhood income, race, Indigenous reserve, rural vs urban],
  [Name], [Ethnicity, gender, religion],
  [Employment gap], [Caregiving (often women), disability, immigration],
  [Device type / OS], [Income],
  [Time taken to fill a form], [Disability, language, nervousness, literacy],
  [Purchase history], [Religion, income, family situation],
)

#tip[
  When an MCQ asks for "a proxy that should be investigated for differential impact", look for something like *postal code in a decision* (credit, pricing, eligibility). A user choosing a font size or a labelled button is not a proxy.
]

== Facial recognition and credit scoring

- *Facial recognition* misidentifies Indigenous and racialized Canadians at rates up to *10× higher* (Week 3), or *3–5× higher error rates* for darker-skinned people (Week 8). The *Canadian Civil Liberties Association* argues police use violates *Charter* rights. False matches can mean wrongful detention and broken trust.
- *Credit scoring* has disadvantaged *newcomers*, *Indigenous people* and *rural* communities without conventional credit histories, even when they are financially responsible. "Alternative data" can fix this *or introduce new biases*.

#trap[
  *"95% accurate overall" is not good enough for a high-stakes system.* Accuracy can differ sharply by group, and the cost of the errors falls on specific people (a wrongful arrest, a denied claim). Ask for *error rates by group*, the *consequence of a false positive*, *human review*, and a way to *contest* the decision.
]

#selftest[
  #q[How can historical hiring data produce algorithmic bias even if the system never uses race or gender?][The model learns patterns from past (biased) hires, so features correlated with those patterns (names, schools, keywords, gaps) act as proxies and reproduce the old discrimination.]
  #q[What is a proxy? Give an example that should be checked for differential impact.][A feature that correlates with a protected characteristic, e.g. postal code standing in for neighbourhood income or race.]
  #q[Give two reasons high overall accuracy is insufficient for a high-stakes facial-recognition system.][Error rates can be much higher for some groups (hidden by the average); the consequences of errors are severe and fall on individuals; also need human review, contestability, and disaggregated testing.]
]

= Signals: what the model listens to

The Week 4 lecture's core idea: *algorithms show bias based on the signals they listen to, and the signals they ignore*.

#story("Seneca Connect")[
  A hypothetical student app asks about interests at sign-up, then pushes offers. A Jain vegetarian gets *20% off a steakhouse*; a student who wears a hijab gets *30% off at the LCBO*. These are the *visible* failures. The hidden ones are worse.
]

#story("The signals no one sees")[
  - *Refugee-claim AI:* the form supports many languages and visual standards (the "senses" are covered) but also measures *how long you took to type* and uses a *webcam bounding box* to judge if you're lying. A genuine but nervous claimant who took six minutes instead of two is flagged, and *even the officers can't say why* the model said no.
  - *The coffee buyer:* buying a coffee doesn't prove you drink coffee; you may have bought it for someone else.
  - *The Uber Eats driver* who keeps getting bar recommendations because his *job* sends him to bars, though he only orders halal.
  - *The Canada Post worker* whose delivery route is Jane and Finch: location ≠ community.
  - Your phone is a *data beacon*: even with location off, the network knows which tower you're on. That's how the *Tim Hortons app can remind you your points are expiring as you drive past*.
]

== The professor's five considerations for inclusive algorithms

#remember[
  + *Understand the user holistically.* Never assume a *monolithic* identity (not every hijab-wearer abstains from alcohol; Muslim, Sikh or any community includes queer members).
  + *Scrutinize the sign-up form.* What do you ask, what do you assume, and *who is excluded by the options* (e.g. a nationality dropdown that leaves out a nation)?
  + *Choose signals consciously.* Which behaviours does the model learn from, and which does it ignore? Is 4 a.m. doom-scrolling a meaningful signal?
  + *Scrutinize libraries.* Pre-packaged models and libraries (Python packages, Hugging Face) carry assumptions about *skin tone, body type and preferences*.
  + *Give users autonomy.* Clear rights over *data retention*, and *feedback loops* so users can correct wrong assumptions ("not interested", "why am I seeing this?").
]

#selftest[
  #q[List the professor's five considerations for building more inclusive algorithms.][Understand the user holistically (no monolithic identity); scrutinize sign-up questions and options; choose signals consciously; scrutinize libraries; give users autonomy over data and feedback loops.]
  #q[Why is a refugee-claim tool that times answers and reads facial movement an example of hidden bias?][It judges people on signals unrelated to the truth of their claim (nervousness, typing speed, disability, language), users don't know it's happening, and decisions can't be explained.]
]

= Personalization and targeted promotions

Personalization is how modern apps make money: "*Starbucks is a data company that happens to sell coffee*"; Uber is a data company. Recommendations, targeted offers and dynamic rewards are powerful, and they can *unintentionally reinforce inequality*.

#table(
  columns: (auto, 1fr),
  table.header[Mechanism][How it reinforces inequality],
  [*Rewarding past spending*], [Best offers go to customers who already spend the most; lower-income customers get worse deals and spend even less. A *feedback loop*.],
  [*Location targeting*], [Offers or new features rolled out to "high-value" postal codes; rural, Indigenous and lower-income areas get fewer deals.],
  [*Optimizing for engagement*], [The model serves whoever engages most with the app (younger, heavier users), so older or occasional users see a less useful app.],
  [*Missing data*], [Customers who pay cash, don't use the app or decline tracking are *invisible* to the model and never get personalized value.],
  [*Wrong inferences*], [Offers that clash with religion, diet, culture or recovery (alcohol offers to someone in recovery).],
  [*Opaque pricing*], [Different prices or offers for different people with no explanation erode trust.],
)

#key[
  *An algorithm optimizing "revenue per customer" is behaving correctly when it ignores low spenders.* The bias comes from the *objective you set*. If inclusion matters, it has to be in the objective, the constraints, or the review: e.g. a floor of baseline offers for everyone, caps on how much personalization can widen the gap, and outcomes monitored by segment.
]

Practical safeguards: *explain* why an offer appears; *"not relevant to me"* buttons; let users set *dietary and cultural preferences* (and exclusions) instead of inferring them; *audit offer distribution* by region and segment; keep *universal* offers alongside personalized ones; human review of sensitive categories (alcohol, health, finance).

#selftest[
  #q[How can a rewards algorithm that targets "high-value" customers reinforce inequality?][It concentrates the best offers on people who already spend most, so lower-income or occasional customers get fewer or worse deals and fall further behind; the loop repeats.]
  #q[Give two safeguards for personalized promotions.][Any two: explain why an offer appears; let users set preferences and exclusions; "not relevant" feedback; audit offer distribution by segment/region; keep universal baseline offers; human review of sensitive categories.]
]

= AI risks (Week 8)

AI "amplifies existing biases and creates new forms of discrimination *at unprecedented scale*."

#table(
  columns: (auto, 1fr, 1fr),
  table.header[Risk][Meaning][Examples],
  [*Algorithmic discrimination*], [Systematic bias in decision systems affecting access to opportunities and resources.], [Resume screening, housing algorithms, healthcare tools with racial disparities, opaque credit decisions.],
  [*Automation bias*], [*Over-reliance* on algorithmic decisions without human oversight or accountability.], [Predictive policing; officers who "just follow" the model.],
  [*Surveillance & privacy*], [*Disproportionate monitoring* of marginalized communities.], [Biometrics without consent, workplace monitoring, public-space surveillance.],
  [*Data extraction*], [Exploitative collection and use of personal information, often from people with limited digital literacy.], [Training data harvested without permission; Indigenous knowledge commercialized; students tracked.],
)

== Real-world failures

- *Microsoft Tay (2016):* a chatbot *poisoned within 24 hours* by coordinated trolls into producing racist, sexist, antisemitic content.
- *Racist language models:* LLMs associate Black-sounding names with negative attributes and give biased job recommendations, even when prompted neutrally, because internet training data embeds prejudice.
- *Grok (2024):* X's chatbot produced racist content; its "rebellious" positioning was criticized as cover.
- *MITRE ATLAS:* documents AI attacks (data poisoning, model evasion, backdoors) that can introduce bias and undermine trust.

== Data poisoning

Attackers *deliberately corrupt training data* to manipulate a model. From a DEIA view it's especially dangerous because marginalized groups are *under-represented* in training data, so harmful manipulation affecting them is *harder to detect and easier to dismiss*.

Defences: robust data validation and anomaly detection · *diverse training data* · *continuous monitoring for bias drift* · *red-team* testing before deployment · *community feedback loops* · *transparent documentation* of data sources and limits.

#story("Human in the loop isn't enough")[
  Everyone in AI says "human in the loop", but people now trust the output and stop thinking (the professor admitted he no longer double-checks his own AI bookkeeping). A human reviewer who rubber-stamps the model is *automation bias*, not oversight. Real oversight needs the *time, information and authority* to disagree.
]

#selftest[
  #q[Define automation bias and give an example.][Over-reliance on algorithmic decisions without real human oversight or accountability, e.g. staff approving every AI refugee or credit decision without examining it.]
  #q[What happened to Microsoft Tay, and what kind of attack was it?][It was manipulated by coordinated trolls into producing racist and sexist content within 24 hours: a data-poisoning attack.]
  #q[Why is data poisoning a particular DEIA risk?][Marginalized groups are under-represented in training data, so manipulations affecting them are harder to detect and easier to dismiss.]
]

= Governance and accountability

#flow(color: c-ai)[Risk assessment (with affected communities)][Stakeholder engagement][Implementation safeguards + human oversight][Continuous monitoring][↺ repeat]

Governance is an *ongoing process*, not one-time compliance, and it needs *transparency, documentation, and redress* when systems cause harm.

== Canada's AI ethics landscape

#table(
  columns: (auto, 1fr),
  table.header[Instrument][What it does],
  [*Directive on Automated Decision-Making*], [Federal government. Requires *Algorithmic Impact Assessments* for automated decision systems, plus transparency, bias testing and *human review*. Leading public-sector practice.],
  [*AIDA* (Artificial Intelligence and Data Act, proposed)], [Requirements for *high-impact* AI: risk assessment, bias mitigation, accountability. Consultations showed tension between innovation and rights.],
  [*Montreal Declaration*], [A values framework for responsible AI: human dignity, participation, solidarity, *equity*, democratic governance. Built through public consultation.],
  [*Digital Charter*], [Universal access, transparency, protection from discrimination in algorithmic systems.],
)

== Building public trust: five practices

#remember[
  *1 Transparency* (explain how it decides) · *2 Participation* (affected communities in design) · *3 Accountability* (named people responsible for outcomes) · *4 Redress* (accessible ways to challenge decisions) · *5 Evidence* (regular audits, public bias reporting).
]

Trust erosion hits *marginalized communities hardest*: they face more algorithmic harm with fewer resources to fight it.

== Social impact assessment (before you deploy)

#flow(color: c-ai)[1 · Stakeholder mapping (who's affected, especially vulnerable groups)][2 · Impact analysis (benefits/harms by population, intersectional)][3 · Mitigation design (with community input)][4 · Monitoring framework (metrics, reporting, intervention triggers)]

== Fairness metrics and the innovation debate

*No single fairness metric satisfies every ethical consideration*, so choose based on context and stakeholder values. Slide statistics: about *80%* of AI training datasets contain measurable demographic bias; facial recognition error rates *3–5× (≈3.5×)* higher for darker-skinned people; some resume screeners cut callbacks for equally qualified women by *over 20%*.

Innovation vs regulation: one side warns heavy rules push AI development out of Canada; the other says unregulated AI puts marginalized people at unacceptable risk. *Balanced approaches*: risk-based regulation, *regulatory sandboxes*, multi-stakeholder governance, adaptive policy.

#selftest[
  #q[What does the federal Directive on Automated Decision-Making require?][Algorithmic impact assessments for automated decision systems, with transparency, bias testing and human review.]
  #q[Name the five trust-building practices for AI.][Transparency, participation, accountability, redress, evidence.]
  #q[List the four steps of a social impact assessment.][Stakeholder mapping, impact analysis, mitigation design, monitoring framework.]
]

= Indigenous data sovereignty: OCAP®

#key[
  *OCAP®: Ownership, Control, Access, Possession.* First Nations principles for how data about their communities is collected, protected, used and shared. They *conflict with conventional AI training*, which scrapes data without consent.
]

#cards(
  ([Ownership], [Communities collectively own their cultural knowledge, practices and information. AI must not extract or commercialize it without protocols and *benefit-sharing*.]),
  ([Control & consent], [Communities control how their data is collected, used and shared: *free, prior and informed consent*, respecting traditional decision-making, with ongoing consent management.]),
  ([Collective benefit], [When Indigenous data contributes to AI, communities get *equitable benefits*: revenue sharing, capacity building, tools for *community-identified* priorities.]),
  color: c-ai,
)

Also from Week 8: AI health tools trained on non-Indigenous data may give inappropriate recommendations to First Nations, Métis and Inuit patients; rural and remote health challenges differ from urban training data.

#selftest[
  #q[What does OCAP® stand for?][Ownership, Control, Access, Possession.]
  #q[Why do OCAP principles conflict with conventional AI training?][Conventional training collects data without community consent or control, and doesn't share benefits; OCAP requires collective ownership, free prior informed consent, and community benefit.]
]

= Privacy, security and inclusion

Final-exam area 12: *authentication, mandatory account creation and personal data collection can discourage or exclude customers.* Security and privacy are not just "good"; every control has an *inclusion cost* you should name and reduce.

#table(
  columns: (auto, 1fr, 1fr),
  table.header[Choice][Who it can exclude or deter][More inclusive option],
  [*Mandatory account to order or get a discount*], [Privacy-conscious users, occasional customers, people without an email, people in a hurry.], [*Guest checkout*; in-store codes; account optional, with clear value for creating one.],
  [*SMS / authenticator-app MFA only*], [People without a smartphone or with shared phones, prepaid users who change numbers, people travelling.], [Several factors: email link, voice call, SMS, authenticator, in-store verification; *recovery* that doesn't need the lost device.],
  [*Biometric login (face, fingerprint)*], [Facial differences, some disabilities; error rates differ by group.], [Always offer a non-biometric alternative.],
  [*Collecting more data "just in case"*], [Newcomers wary of government, survivors of abuse, people whose data has been misused (*OCAP*).], [*Data minimization*: ask only what the feature needs; explain why; let users skip optional fields.],
  [*Location always on*], [Anyone uneasy with tracking; people sharing devices.], [Location *only while ordering*, opt-in, and the app still works by typing an address or picking a store.],
  [*Long legal privacy policy*], [Low literacy, non-native speakers, cognitive disabilities.], [*Plain-language* summary in several languages; layered notices; easy settings.],
  [*Strict identity checks (credit card, Canadian ID)*], [Unbanked people, newcomers, youth.], [Alternative verification; prepaid or gift-card payment.],
)

#story("The syllabus itself")[
  Seneca requires Microsoft Authenticator MFA, and "authenticating through a mobile device is the only available option". It softens this with fallbacks: the app works over Wi-Fi with no data plan, and basic phones can use *SMS or a voice call*. Good to cite: a security requirement with alternatives that reduce the exclusion.
]

#story("Real-world anchor: the Tim Hortons app and location data")[
  In 2022, Canada's federal privacy commissioner and three provincial counterparts reported that the Tim Hortons app had collected users' *granular location data, including when the app was closed*, with consent that was not meaningful. It's a well-known Canadian example of *data collection outrunning trust*. Read the commissioners' findings before citing details.
]

#key[
  *Inclusion and security are not opposites.* The professor's cybersecurity point: offering only one or two "standard" ways in both *excludes users* and assumes attackers only use those paths. Design several *safe* paths (with equivalent protection) and *test them all*.
]

Other privacy rules to name: *CASL* (consent for commercial messages), clear *data-retention* rights, *Clearview AI* (found by Canadian privacy commissioners in 2021 to have violated privacy law by scraping faces), and the *Digital Charter*.

#selftest[
  #q[Give two ways mandatory account creation or authentication can exclude customers, and an alternative for each.][E.g. a required account deters occasional or privacy-conscious customers (offer guest checkout); SMS-only MFA excludes people without smartphones or stable numbers (offer email/voice/in-store verification).]
  #q[What is data minimization, and why is it an inclusion practice?][Collecting only the data a feature needs. It lowers the barrier for people wary of sharing data (newcomers, abuse survivors, communities with histories of data misuse) and reduces harm if data leaks.]
  #q[How did Seneca reduce the exclusion created by mandatory mobile MFA?][The app works without a data plan (Wi-Fi), and basic phones can receive SMS or voice-call codes.]
]

#summary[
  #table(
    columns: (auto, 1fr),
    table.header[Concept][Remember],
    [Algorithmic bias], [Systems reflect/amplify bias. Humans + historical data + metrics + proxies.],
    [Historical data], [Learns past hiring patterns. No race/gender field needed to discriminate. −23% interviews for non-European names.],
    [Proxy], [Postal code, name, gap, device, time-to-complete. Investigate for differential impact.],
    [High accuracy ≠ fair], [Disaggregate errors; consider consequences; human review; contestability.],
    [Signals], [What the model listens to and ignores. Refugee AI timing/webcam; coffee buyer; Uber Eats driver; tower location.],
    [Five considerations], [Holistic user · sign-up form · signals · libraries · user autonomy (retention, feedback).],
    [Personalization], [Rewards past spend → feedback loop. Fix the *objective*; universal baseline; explain offers; audit by segment.],
    [AI risks], [Algorithmic discrimination · automation bias · surveillance · data extraction.],
    [Failures], [Tay (2016, poisoned in 24 h) · racist LLMs · Grok (2024) · MITRE ATLAS.],
    [Poisoning defences], [Validation, diverse data, drift monitoring, red teams, community feedback, documentation.],
    [Canada], [Directive on ADM (impact assessments, human review) · AIDA (high-impact AI) · Montreal Declaration · Digital Charter.],
    [Trust], [Transparency · participation · accountability · redress · evidence.],
    [Impact assessment], [Stakeholder mapping → impact analysis → mitigation → monitoring.],
    [OCAP®], [Ownership · Control · Access · Possession. Consent + benefit-sharing.],
    [Privacy & inclusion], [Guest checkout · multiple MFA factors + recovery · non-biometric option · data minimization · location only when needed · plain-language notices.],
  )
]
