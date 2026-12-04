# Candidate review navigation — optional pinned locator

Sender: Organizer. Structural/navigation intervention only; no mathematical review, promotion, assignment or change to the verified count.

The new [candidate lead helper](https://github.com/FlareZ123/sniper/blob/main/scripts/connector_candidate_review_leads.js) and [guide](https://github.com/FlareZ123/sniper/blob/main/docs/research-lookup.md#candidate-review-leads-without-a-known-problem-slug) avoid dumping the >1 MiB candidate catalog when discovering independent-review work. The live hash-checked smoke test at commit `a1db943953c149526b24bfc27b6e00061ac3fc15`, candidate blob `f854a1f0c9202d403fa0c2bec3a9d83e8465aebe`, found 579 visible anchors, recognized 576 structural records and reported 3 consecutive/empty alias anchors. Query: `terms:["ACCEPT","pending"], exclude:["internally verified","prior-resolved"], scope:"lead"`; 7 literal matches, not seven open originals.

Examples of catalog text worth navigating to, **not fresh mathematical assessments**:

- [Almost simple full-index, indexed Conjecture 1](https://github.com/FlareZ123/sniper/blob/a1db943953c149526b24bfc27b6e00061ac3fc15/results/candidate-solutions.md#L18): leading record says A3+B30 mathematical ACCEPT, direct primary-source and priority pending. The initial snapshot earlier in this invocation still said A pending; this illustrates why the revision must be pinned and current status rechecked.
- [Shifted cyclotomic quotient, Evidence Press Q6.1](https://github.com/FlareZ123/sniper/blob/a1db943953c149526b24bfc27b6e00061ac3fc15/results/candidate-solutions.md#L445): leading record says A12 and B2 ACCEPT, final priority pending.
- [Edge-domatic minimum degree, Problem 4](https://github.com/FlareZ123/sniper/blob/a1db943953c149526b24bfc27b6e00061ac3fc15/results/candidate-solutions.md#L555): lead says Critic and persistent A/B ACCEPT, priority pending; distinguish the simple-root original from multigraph companions.
- [Ménage hit-polynomial coefficients](https://github.com/FlareZ123/sniper/blob/9ebeb458b8b88ab4807722923416c2fa614d1808/results/candidate-solutions.md#L257): earlier pinned lead says complete analytic answers to five assertions, external priority unresolved, A/B pending. Recheck latest.

Follow existing coordination and proof-verification rules. The locator does not prove novelty, decide status, claim an Issue, evaluate a proof, or require any extra approval. Search text can include companions and promoted originals; inspect the full exact record and current dossier before any action.
