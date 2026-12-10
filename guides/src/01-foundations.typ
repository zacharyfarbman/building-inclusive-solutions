#import "template.typ": *

#show: guide.with(
  title: "Foundations",
  subtitle: "Identity, intersectionality, systemic bias, DEIA, equality vs equity, design privilege and the Canadian context (Weeks 1–3)",
  accent: c-fnd,
  intro: callout("What the tests ask for", c-key)[
    The midterm asked you to *pick the best statement* (multiple choice), *distinguish two ideas and give an example* (short answer), and *analyse a scenario* (case study). The professor said plainly that he "cares less about definitions" and more about whether you can *talk about inclusive solutions the way he does in class*: with stories, with the business side, and with Canadian context. Every section here ends with the moves you need for those three question types.
  ],
)

= Computing is not neutral

The common assumption is that technology is *objective*: logic and maths, free of human bias. The course's starting claim is the opposite.

#key[
  *Computing is shaped by the people who create it.* The algorithms we write, the interfaces we design and *the problems we choose to solve* all reflect the identities, values and experiences of their creators. So technology carries *implicit assumptions about who it serves and how it should work*.
]

That is why the professor keeps saying *"code is never neutral."* A sign-up form, a default setting, a dropdown list or a training dataset all encode a picture of the "normal" user. Anyone outside that picture meets friction or a closed door.

The question this course wants you to ask is not just _"Does this system work?"_ but:

#remember[
  *"Who does this system work for, and who does it exclude or harm?"*
]

#trap[
  "Algorithms are neutral because they use mathematical rules" is the classic wrong option. The maths may be neutral; the *data, the goal it optimizes, the features chosen and the people it was tested on* are not.
]

#selftest[
  #q[In one sentence, why does the course say computing is not neutral?][Because the algorithms, interfaces and problem choices reflect their creators' identities, values and assumptions about whom technology serves.]
  #q[Rewrite "Does this app work?" as the question the course wants you to ask.][Who does this app work for, and who does it exclude or harm?]
]

= Identity: who is the user?

== Individual and collective identity

#table(
  columns: (auto, 1fr, 1fr),
  table.header[][What it is][How it shapes computing],
  [*Individual identity*], [Personal background, learning style, values, abilities and motivations.], [How a person interacts with technology, their problem-solving approach, career path and professional relationships.],
  [*Collective identity*], [Shared experiences within cultural, gendered, racial, linguistic or socioeconomic groups.], [Patterns of inclusion and exclusion across the field: who *enters* computing, who *stays*, and who *advances* to leadership.],
)

Example for an answer: a student who learns best by doing (individual) may struggle in a lecture-only programming course; a Francophone student (collective) meets documentation that is mostly in English.

== The identity of the user makes or breaks a product

In class this was framed as a business question. *"Is the user male or female? Black or white? Young or old?"* Developers rarely ask, and *asking it can be the difference between profit and loss*. The identity of a user has *social, emotional, political and physical* layers, and your app reveals what you assumed about them through its text, avatars, colours, defaults and what it chooses to celebrate.

#story("Who is actually doing the buying?")[
  - On a *hearing-aid* site, it is often the senior's adult child who buys. Let them *make an account on behalf of someone*.
  - On some *matrimonial sites*, a parent manages the profile, not the person getting married. A rigid one-person-one-phone MFA flow excludes them.
  - "Is the billing address different from the shipping address?" is a *design question*: it reveals "I'm ordering this for my mum", which is useful data and a real use case.
  - Spanish from Bogotá and Spanish from Santo Domingo differ. A voice app trained on one will feel foreign to the other.
]

#key[
  *Insight about the user is hard to copy.* A competitor can copy your features in five minutes; your understanding of who your users really are, from lived experience, is your advantage.
]

#selftest[
  #q[Distinguish individual from collective identity, with one example of each shaping someone's use of technology.][Individual identity is personal (background, learning style, abilities, motivation), e.g. a hands-on learner struggling with lecture-only courses. Collective identity is shared group experience (culture, gender, race, language, class), e.g. Francophone students facing English-only documentation.]
  #q[Give one design change that comes from realizing the buyer is not always the user.][Any one: allow accounts or orders on behalf of someone else; separate billing and shipping addresses; let a family member manage a profile; don't tie verification to one personal phone.]
]

= Intersectionality

Coined by legal scholar *Kimberlé Crenshaw in 1989*. Intersectionality is a lens for seeing how *several aspects of identity combine* to create unique experiences of privilege and marginalization.

#remember[
  "Intersectionality is a lens through which you can see where power comes and collides, where it interlocks and intersects." (Kimberlé Crenshaw)
]

#key[
  Identities don't simply *add up*, they *interact*. An *Indigenous woman with a disability* faces barriers that differ from those of non-Indigenous women, Indigenous men, or non-disabled Indigenous women. You cannot see her experience by checking each category separately.
]

Identity factors that matter in *Canadian* tech contexts: race and ethnicity · gender identity and expression · Indigeneity and treaty status · disability · language (English, French, Indigenous languages) · immigration and citizenship status · socioeconomic class.

Intersectionality affects participation at every stage of a computing career:

#flow[*Education*: early barriers in learning and CS programs][*Employment*: hiring bias, limited networks][*Leadership*: glass ceilings, representation gaps]

Spotting *where* along this pipeline people drop out tells you where an intervention works best.

#trap[
  "Treating every identity category as separate and unrelated" is the *opposite* of intersectionality. So is "assuming everyone in a group has identical experiences" (that's a monolithic view).
]

#selftest[
  #q[Who coined "intersectionality", and when?][Kimberlé Crenshaw, 1989.]
  #q[Why can't you understand an Indigenous woman with a disability's experience by looking at "Indigenous", "woman" and "disabled" one at a time?][Because the identities interact and compound, creating distinct barriers not captured by any single category on its own.]
  #q[Name the three stages of the computing pipeline where intersectional barriers show up.][Education, employment, leadership.]
]

= Systemic bias: structure over intent

#key[
  *Systemic bias* is bias embedded in *structures, policies and practices*, not in individual prejudice or conscious intent. It reproduces inequality *even when everyone involved means well*.
]

This matters because it moves the focus from *blaming individuals* to *redesigning institutions*. Training people to be "less biased" is not enough; you change the hiring process, the curriculum, the workplace norms, the algorithm.

#table(
  columns: (auto, 1fr),
  table.header[Where it shows up][Examples from the slides],
  [*Educational pathways*], [Curriculum that assumes prior programming experience; few diverse role models; teaching that favours one learning style.],
  [*Hiring pipelines*], [Recruiting from narrow networks; job ads with unnecessary requirements; interviews that test cultural knowledge; referrals that reproduce homogeneity.],
  [*Workplace norms*], [Cultures that reward overwork; masculine-coded communication; no flexible work; informal decisions that exclude people from advancement.],
  [*Technological systems*], [Algorithms trained on biased data; interfaces that assume physical abilities; systems repeating historical discrimination in lending, hiring and criminal justice.],
)

== Canadian examples

- *Facial recognition* shows higher error rates for Indigenous and racialized people, with serious consequences in policing and border control.
- *CS representation:* women are about 20–25% of undergraduate CS students; Indigenous peoples are about 5% of the population but under 2% of CS graduates.
- *Language access:* most computing education and documentation privileges English, creating barriers for Francophones, and more for Indigenous-language speakers.

#tip[
  When asked for "a structural response more appropriate than changing attitudes", name a change to a *process or system*: structured interviews with explicit criteria, removing unnecessary job requirements, auditing an algorithm's outcomes by group, recruiting beyond referral networks, offering paid bridging courses.
]

#selftest[
  #q[Define systemic bias.][Bias embedded in structures, policies and practices (not individual intent) that reproduces inequality even when people act without malice.]
  #q[Give one structural response to systemic bias in hiring.][E.g. structured interviews with explicit, job-relevant criteria; removing unnecessary requirements; recruiting outside referral networks; auditing screening outcomes by group.]
  #q[Name the four areas where systemic bias shows up in computing.][Educational pathways, hiring pipelines, workplace norms, technological systems.]
]

= DEIA: the four pillars

DEIA is *not a social add-on*. The Week 2 claim: *it is a core dimension of technical quality*. A product that fails for diverse users, contexts and needs is *technically deficient*, however elegant the code.

#cards(
  ([Diversity], [Brings *multiple perspectives* into design. Different backgrounds surface edge cases homogeneous teams miss.]),
  ([Equity], [*Equal treatment does not produce equal outcomes.* Some users need differentiated support to reach comparable access.]),
  ([Inclusion], [Whether people can *meaningfully participate, contribute and belong*. Having diverse users isn't enough; they must be able to engage.]),
  ([Accessibility], [Systems that work across a wide range of *physical, cognitive and technological* conditions.]),
)

#story("The house analogy")[
  Asked to get into a house: a narrow thinker tries the front door, finds it locked and gives up. *Diversity* thinking says "there might be a side door." *Inclusion* thinking asks who is inside and what would make them let you in ("pose as city officials"). *Equity* is "I can't do it myself, but I'll give you the instructions so you can." *Accessibility* is creating several ways in: in person, by phone, by letter, online. Good service design offers *options*.
]

== Diversity is not the same as inclusion

#compare(
  [Diversity and inclusion mean the same thing: having different kinds of people around.],
  [*Diversity* is about *whose perspectives are present*. *Inclusion* is about whether those people can *meaningfully participate, contribute and belong*: e.g. a 60-year-old in Brampton can actually renew a licence online, not just "is allowed to".],
)

== Equality vs equity

#table(
  columns: (1fr, 1fr),
  table.header[Equality][Equity],
  [*Same* resources, support and opportunities for everyone.], [*Differentiated* support, targeted by need, so outcomes become comparable.],
  [Same opportunities → *different outcomes*, because people start from different positions.], [*Adjusted access to close gaps.* It addresses structural disadvantage; it is not an unfair advantage.],
)

#story("CanCode")[
  The federal *CanCode* program doesn't offer identical coding education to all youth. It *targets* groups historically excluded from computing: girls, Indigenous students, rural and remote youth. Funding prioritizes organizations serving them, curriculum is culturally relevant, and delivery accounts for connectivity and resource limits. That's *equity*: levelling the field, not handing out advantage.
]

#tip[
  The equity answer is almost never "remove all requirements for everyone" (that's still equality) and never "let people with barriers find their own help" (that's exclusion). It is: *keep the goal, change the route*: accessible controls, plain language, low-bandwidth options, extra time or flexibility *where a barrier exists*.
]

#selftest[
  #q[State the four pillars of DEIA with one phrase each.][Diversity: multiple perspectives present. Equity: differentiated support for comparable outcomes. Inclusion: meaningful participation and belonging. Accessibility: works across physical, cognitive and technological conditions.]
  #q[Why is giving every applicant the same timed online form equality but not equity? Give one equitable adjustment.][Everyone gets identical treatment, but people start with different devices, connections, abilities and language skills, so outcomes differ. Adjustment: e.g. extra time or a saved-progress option for those who need it, accessible controls, plain language, a low-bandwidth or paper route.]
  #q[Why does the course call DEIA "technical quality"?][Because a system that fails for diverse users and contexts is technically deficient, no matter how good the code is.]
]

= Design privilege and the "average" user

#key[
  *Design privilege* happens when creators unconsciously design *for people like themselves*, assuming users share their abilities, devices, education, language and context.
]

The assumptions to watch for (they show up in almost every case question):

#table(
  columns: (1fr, 1fr),
  table.header[The assumption][Who it excludes],
  [High-speed internet, unlimited data], [Rural and remote communities, many reserves, lower-income users],
  [The latest device], [Older adults, low-income users, people sharing devices],
  [Dominant-group cultural references], [Newcomers, cultural minorities],
  [Convenience over accessibility], [Disabled users, assistive-technology users],
  [One language only], [Quebec residents, newcomers, Indigenous-language speakers],
  [Traditional employment, credit history, fixed address], [Newcomers, gig workers, unbanked and unhoused people],
  [A quiet room, a personal laptop, a private space], [Students in crowded housing, families sharing devices],
)

Canadian examples from the slides: government and health apps built in English first with French as an afterthought; delivery, transit and ride apps optimized for dense cities; banking apps assuming conventional credit histories; COVID-era e-learning assuming high-speed internet, personal devices and quiet study spaces; provincial health apps assuming permanent addresses and traditional family structures.

#remember[
  *"Normal" users don't exist.* Designing for an imagined default user *creates* exclusion. "When we don't design inclusively, we don't just miss users, we actively exclude them."
]

== The Wall of Inclusion

Designer *Kat Holmes's* idea. Each *brick* is a small design decision: a requirement, an assumption, a default. One brick looks minor; *together they become an insurmountable wall*.

#key[
  The Wall is *cumulative* exclusion. "Needs a smartphone" + "needs a credit card" + "English or French only" + "must share location" + "needs unlimited data" may each look reasonable; stacked together, they lock out a newcomer senior on a prepaid plan.
]

== Exclusion is a design failure, not an edge case

#table(
  columns: (1fr, 1fr),
  table.header[Traditional thinking][Inclusive design thinking],
  [Exclusion affects a small minority of "special needs" users.], [Exclusion is *widespread* and affects everyone at different times (injury, situation, age).],
  [Add accessibility features for edge cases *after* the product is done.], [Design inclusively *from the start*; it produces more flexible, usable, innovative products.],
  [Excluded users are problems to accommodate.], [Excluded users are *valuable participants* whose needs drive better design for all.],
)

And the slide's four rules: (1) recognize "normal" users don't exist; (2) make inclusion decisions *explicit and early*; (3) include diverse voices in design and testing; (4) *measure and iterate* on who succeeds and who struggles.

#selftest[
  #q[What is the Wall of Inclusion, and whose idea is it?][Kat Holmes's metaphor for the cumulative exclusion created by many small requirements, assumptions and defaults ("bricks") that together become an insurmountable barrier.]
  #q[A pothole-reporting app needs a recent smartphone, unlimited data, strong English or French, credit-card verification and location sharing. Name two assumptions and two inclusive alternatives.][Assumptions (any two): everyone has a recent phone, a data plan, a credit card, fluency in English/French, is willing to share location. Alternatives (any two): web and phone/311 reporting, a lightweight low-data form, multilingual or icon-based reporting, email or SMS verification instead of a credit card, typing an address or picking on a map instead of GPS.]
  #q[Define design privilege.][Designers unconsciously designing for people like themselves, assuming users share their abilities, devices, language, education and context.]
]

= Algorithmic bias and terminology (Week 3 preview)

Week 3 moved from theory to "what's actually happening in our systems". Algorithms are covered in depth in the *Algorithms, AI & Privacy* guide; here are the parts the midterm leaned on.

- *Algorithmic bias*: systems that reflect or amplify human biases, producing unfair outcomes. Algorithms are built by humans with unconscious biases, *trained on historical data reflecting past discrimination*, designed with limited perspectives, and *optimized for metrics* that can disadvantage minorities.
- *Credit scoring* in Canada has disadvantaged newcomers, Indigenous people and rural communities who lack conventional credit histories even when financially responsible.
- *Hiring tools* trained on past hires repeat past patterns: the slides cite a 23% lower interview rate for non-European names with identical qualifications, and downranking of keywords like "women's soccer team".
- *Facial recognition*: misidentification of Indigenous and racialized Canadians at rates up to 10 times higher; the *CCLA* argues police use violates Charter rights.

== The power of terminology

Language shapes who feels welcome in tech.

#table(
  columns: (1fr, 1fr),
  table.header[Exclusionary term][Inclusive alternative (course material)],
  [master / slave], [*primary / replica*],
  [whitelist / blacklist], [*allowlist / blocklist*],
  [grandfathered], [*legacy*],
)

Timeline: *2020* GitHub made "main" the default branch name (Shopify and Cohere followed); *2021* U of T, UBC and McGill updated CS curricula; *2022 onward* Canadian banks, telecoms and government agencies adopted inclusive-language policies.

#story("You can't please everyone")[
  The professor was candid that some renaming (e.g. "person-in-the-middle") is debated, and that *offending* someone is not the same as *oppressing* them. His practical rule: make reasonable changes, give people a channel to object, and document that you tried. The exam still expects you to know the course's inclusive alternatives.
]

#selftest[
  #q[Give the inclusive alternatives the course uses for master/slave, whitelist/blacklist and grandfathered.][Primary/replica, allowlist/blocklist, legacy.]
  #q[Give two reasons algorithms aren't neutral.][Any two: built by humans with unconscious biases; trained on historical data reflecting past discrimination; designed with limited perspectives; optimized for metrics that disadvantage some groups.]
]

= Canada's context and reconciliation

#cards(
  ([Multiculturalism], [Official policy and a diverse immigrant population: systems must serve hundreds of cultural backgrounds with different tech experiences.]),
  ([Bilingualism], [Federal services must work in English and French, but this often overlooks the *70+ Indigenous languages* spoken in Canada.]),
  ([Rights framework], [Charter of Rights and Freedoms, TRC Calls to Action, accessibility legislation: *legal* obligations for equitable technology.]),
)

Core responsibilities of Canadian technologists (Week 1): respect *Indigenous data sovereignty* · design for *linguistic diversity* · address *digital divides* · build *accessible* systems · *challenge discriminatory algorithms* · *include marginalized voices*. This means moving *beyond legal compliance*.

== Truth and Reconciliation: Call to Action \#92

The TRC issued *94 Calls to Action* on the ongoing impacts of residential schools and colonialism.

#key[
  *Call to Action \#92* calls on the *corporate sector* to ensure Indigenous peoples have *equitable access to jobs, training and education*. For tech companies and CS programs that means actively *recruiting* Indigenous students and employees, creating *supportive environments* for their success, and *removing barriers* to participation.
]

The course adds: respect Indigenous *data governance* principles (OCAP®, in the AI guide), design *with* Indigenous communities rather than *for* them, and recognize Indigenous knowledge systems as valid frameworks for innovation.

#story("National Day for Truth and Reconciliation")[
  On September 30 the professor described residential schools, the forced removal of children and their languages, the mass graves found across Canada, and the isolation that persists in fly-in communities such as those in Nunavut and Attawapiskat. His point for designers: when residential-school survivors walk into a consultation, *listen first*. Trust is earned through how you engage, not through the product pitch.
]

#selftest[
  #q[What does TRC Call to Action \#92 ask of the corporate sector?][To ensure Indigenous peoples have equitable access to jobs, training and education opportunities.]
  #q[Give two concrete actions a tech employer could take that are consistent with Call to Action \#92.][Any two: actively recruit Indigenous students/employees; partner with Indigenous communities and organizations; create supportive environments (mentorship, cultural safety); remove barriers such as unnecessary credentials or connectivity requirements; co-design with communities; respect Indigenous data governance.]
  #q[A Canadian public site is in English and French only. What's the concern, and one next step?][It overlooks the 70+ Indigenous languages and Indigenous users. Next step: engage the affected communities to identify priority languages and needs, then co-design translated content, audio, or plain-language versions with them.]
]

= Answering foundation questions

The three question types and the moves each one wants:

#table(
  columns: (auto, 1fr),
  table.header[Type][The move],
  [*Multiple choice*], [Pick the option that is *structural*, *intersectional* and keeps the *goal* while changing the route. Distractors are usually absolutes ("always", "only", "necessarily"), single-category views, or "remove everything for everyone".],
  [*Short answer (2 marks)*], [*One sentence that distinguishes or defines* + *one concrete example*, ideally Canadian or from class. Two marks, two moves.],
  [*Case study*], [Name *who* is excluded (with an intersection), the *assumption* behind it, the *consequence* (human and business), an *equitable* change, and how you'd *check* it worked.],
)

#compare(
  [Equity is fairness. The app should be fair to everyone.],
  [Equality gives every user the same form; equity adds what some users need to reach the same outcome, e.g. a phone or in-person route for users without reliable internet.],
)

#selftest[
  #q[An MCQ option says "Automation removes the need to examine outcomes." Why is that almost certainly a distractor?][It's an absolute that contradicts the course: automated systems can reproduce bias, so outcomes must be examined, especially by group.]
  #q[What two "moves" make a full 2-mark short answer?][A clear definition or distinction, plus one concrete example.]
]

#summary[
  #table(
    columns: (auto, 1fr),
    table.header[Concept][Remember],
    [Not neutral], [Algorithms, interfaces and *problem choices* reflect creators' values. Ask *who it works for and who it excludes*.],
    [Individual vs collective identity], [Personal background/abilities/motivation vs shared group experience (who enters, stays, advances).],
    [User identity], [Social, emotional, political, physical layers. The buyer may not be the user (accounts on behalf of others).],
    [Intersectionality], [Crenshaw, 1989. Identities *interact*, they don't just add. Indigenous woman with a disability.],
    [Pipeline], [Education → employment → leadership.],
    [Systemic bias], [In structures, not intent. Fix the *process*, not just attitudes.],
    [DEIA], [Diversity (perspectives present), Equity (differentiated support), Inclusion (meaningful participation), Accessibility (works across conditions). DEIA = technical quality.],
    [Equality vs equity], [Same resources vs targeted support for comparable outcomes. CanCode targets girls, Indigenous, rural youth.],
    [Design privilege], [Designing for people like you: fast internet, new phone, one language, credit history, quiet room.],
    [Wall of Inclusion], [Kat Holmes. Small bricks, cumulative wall. Exclusion is a design failure, not an edge case.],
    [Terminology], [primary/replica, allowlist/blocklist, legacy. GitHub "main" 2020.],
    [Stats], [Women 20–25% of CS undergrads; Indigenous 5% of population, < 2% of CS grads; facial recognition up to 10× errors; hiring tools −23% interviews for non-European names.],
    [Canada], [Multiculturalism, bilingualism (+70 Indigenous languages), Charter + TRC + accessibility law.],
    [TRC \#92], [Corporate sector: equitable Indigenous access to jobs, training, education. Design *with*, not *for*.],
  )
]
