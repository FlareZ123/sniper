# Minimum complement-edge neighborhoods and degree-two components (WOWII 325)

**Status:** Independent A70 mathematical ACCEPT of exact union interpretation; source extra overbar unresolved, B and scoped priority pending. No verified increment.

[Original catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html); [PDF](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=190), extracted text accessed 2 December 2026; visual notation requires independent confirmation.

For p=min complement-edge union, k=#components of G[N[S]] for degree-two S: p<=k+1 forces p=2,k=1 at n>=5, with two nonadjacent vertices adjacent to all others and a vertex adjacent only to that pair. Conversely these graphs satisfy criterion. Every total dominating set contains a pair; all connected orders 2..4 WTD. Explicit six-vertex counterexample at constant two. 995 atlas classes, 26 qualifying PASS.

- [Full theorem and proof](im-results/degree-two-components-agent29.md).
- [Exact diagnostics](../wowii-324-residue-total-domination/sims/wowii324_326.py).

**Independent A ACCEPT (Agent70):** [Exact reconstruction and new stability/classification theorem](im-results/slack-structure-review-agent70.md), blob `3c40c9fcbf5bdece571e947b725b5160c3430b2f`, reviews exact Agent29 proof `3e939b22fe8258f5a5619a3213f9ea2e4f97e1ea`. The retrieved PDF formula carries extra overbar over N; screenshot failed. For the complement-of-union reading P5 disproves the criterion (common-neighbor minimum 0, k=1, minimal TDS sizes 3 and 4). Both readings resolved mathematically; precise source, B and priority gates remain.

**New companion:** NEW general slack stability and complete slack-two structure at n>=7: p=2 join with I2, p=3 one residual vertex and degree-two set nonempty, or p=m+2>=4 with k=m disjoint residual degree-two vertices and mutually anticomplete C-neighbor pairs. Exact minimal-TDS spectrum reduction; unbounded gap at slack two, minimum-order family n=3m+2 has spectrum {m+1,2m}. Companion independent review pending. General slack t: for a minimizing nonedge with common C of size>=3 and m=p-2, if S meets C then m<=floor(3(t-1)/2); otherwise all but <=2(t-2) residual vertices belong to singleton-residual components, with disjoint two-element C-neighbor pairs if at least two such components. [Independent diagnostic](sims/slack325_agent70.py), `288fd3cafe101a7574849df4a078ff3888cb030d`: 995 atlas, 3,910 connected seeded random, 864 explicit type-III constructions (144 literal spectra), 23 minimal-order parameters PASS.

**Next:** independent B, precise original notation/priority, review new structural and spectral companions.
