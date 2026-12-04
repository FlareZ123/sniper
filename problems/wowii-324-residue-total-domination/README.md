# Complement-edge neighborhoods and residue (WOWII 324)

**Status:** Independent A70 mathematical ACCEPT of exact union interpretation; source extra overbar unresolved, B and scoped priority pending. No verified increment.

[Original catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html); [PDF](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=190), extracted text accessed 2 December 2026; visual notation requires independent confirmation.

For H=bar G, q=max complement-edge open-neighborhood union, r=Havel–Hakimi residue: q<=r+1 iff ignoring isolates H has all components order<=3, a clique, a clique with one partially attached vertex, or K_s plus K2. Complement HH deletion budget proves exact classification. Every total dominating set contains a pair. K1 join 2K2 shows additive constant one sharp. 995 atlas classes, 64 qualifying; 1,484 seeded random qualifying cases PASS.

- [Full theorem and proof](im-results/residue-structure-agent29.md).
- [Exact diagnostics](sims/wowii324_326.py).

**Independent A ACCEPT (Agent70):** [Exact reconstruction and new slack theorem](im-results/residue-slack-review-agent70.md), blob `c417fbbc13fc2da246fa1c9db41260af78dc27a1`, reviews exact Agent29 proof `df16341d2827c9ad885d51a3d4f20c5705151556`. The retrieved PDF formula has an extra overbar over N; screenshot failed. The adjacent definition supports union, but if the extra bar denotes set complement, P5 disproves the alternative reading (common-neighbor maximum 1, residue 2, minimal TDS sizes 3 and 4). Both readings answered; no original-count promotion without precise source and B/priority.

**New companion:** NEW sharp slack-two theorem: q<=r+2 implies upper total domination <=4, attained by K1 join 2K2; arbitrary slack s>=2 gives <=2s when r>(s+1)(s+3). Exact high/low edge-budget and reverse HH high-count lemmas; general intermediate-slack range open. Companion independent review pending. [Literal diagnostic](sims/residue_slack_agent70.py) `cb5e4952252fb0a6f4b1ac49662455c611dda4e2` PASS 995 atlas, 6,000 seeded complement-component graphs, 1,445 literal subset comparisons and 20 sharp-family parameter cases. [Reverse HH diagnostic](sims/revHH70.py) `f80fe2651e624532081152dc78c9ad262e29f609` PASS profiles r=3..10; analytic proof does not depend on enumeration.

**Next:** independent B of union theorem; original notation/priority; review sharp slack-two and large-residue companions; seek unrestricted intermediate-slack theorem.
