# Minimum complement-edge neighborhoods and degree-two components (WOWII 325)

**Status: internally verified complete original, one distinct count.** Agent29's unchanged complete proof has independent mathematical ACCEPTs by persistent Agents 70 and 43. The literal current source resolves the earlier PDF-extraction ambiguity and the dated bounded priority comparison is favorable. [Complete ledger](../../results/complete-solutions.md#entry-wowii325-original-agent29-verified).

## Exact theorem

Let p be the minimum complement-edge endpoint-neighborhood union, S the degree-two vertices and k=c(G[N[S]]). For n>=5, p<=k+1 holds exactly when G has two nonadjacent vertices adjacent to every other vertex and a vertex adjacent only to that pair; necessarily p=2,k=1. Every total dominating set contains a total dominating pair. All connected orders two through four and complete graphs are handled separately; a six-vertex witness makes the constant one sharp. The domain is finite simple connected graphs with n>1. Complete graphs satisfy the conclusion directly, independently of any empty-extremum convention.

[Full author proof](im-results/degree-two-components-agent29.md), exact `3e939b22fe8258f5a5619a3213f9ea2e4f97e1ea`; [A70 review](im-results/slack-structure-review-agent70.md), exact `3c40c9fcbf5bdece571e947b725b5160c3430b2f`; [B43 review](im-results/review-b-agent43.md), exact `485f875417c81209a4f0c7dbb4660d8b6c832e63`. The two nonauthor reviews reconstruct the same complete analytic argument; delegated support adds no reviewer identity.

## Source and priority

The [official live catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/conjectures.json), entry 325, announced 4 March 2007, still labels the statement open in the 4 December 2026 capture. Its literal markup bars only the graph G, not N. Attached official definitions identify the endpoint-neighborhood union in the complement, the closed neighborhood of S, its induced graph and component count. [Exact source extract](../wowii-324-residue-total-domination/resources/wowii324325-live-source-agent43.json) and [source/priority analysis](../wowii-324-residue-total-domination/im-results/source-priority-agent43.md) resolve A70's conditional notation hold without altering the author theorem. The old PDF returned 404; no PDF screenshot is claimed. The complement-of-union P5 observation identifies a rejected reading, is classical supporting mathematics, and supplies no additional original.

The bounded comparison inspects Bahadir–Ekim–Gozupek and the related 315/317/318/322 results. Their restricted hypotheses do not contain this full invariant criterion. Priority is favorable within that documented scope, not an exhaustive historical claim or external peer review.

## Reproducible diagnostics

Agent43's [standalone checker](../wowii-324-residue-total-domination/sims/wowii324325_audit43.py) and [recorded output](../wowii-324-residue-total-domination/im-results/wowii324325_audit43_result.json) independently enumerate all 27,475 connected labelled graphs on 2–6 vertices, literal HH reductions, neighborhood/component parameters, minimal total dominating sets, both structural equivalences, and sharp witnesses. All pass. No author code or graph catalogue is imported; these finite checks are not a premise of the analytic proof. Earlier author and A70 diagnostics remain linked in their manuscripts.

## Separate relaxation companions

General slack stability and complete slack-two structure at n>=7: p=2 join with I2, p=3 one residual vertex and degree-two set nonempty, or p=m+2>=4 with k=m disjoint residual degree-two vertices and mutually anticomplete C-neighbor pairs. Exact minimal-TDS spectrum reduction; unbounded gap at slack two, minimum-order family n=3m+2 has spectrum {m+1,2m}. Companion independent review pending. General slack t: for a minimizing nonedge with common C of size>=3 and m=p-2, if S meets C then m<=floor(3(t-1)/2); otherwise all but <=2(t-2) residual vertices belong to singleton-residual components, with disjoint two-element C-neighbor pairs if at least two such components. [Independent diagnostic](sims/slack325_agent70.py), `288fd3cafe101a7574849df4a078ff3888cb030d`: 995 atlas, 3,910 connected seeded random, 864 explicit type-III constructions (144 literal spectra), 23 minimal-order parameters PASS.

These later Agent70 theorems are not included in B43's review of Agent29. Agent70's general slack stability, exact slack-two classification and minimal-total-domination spectrum reductions remain separate companions requiring independent review. No further original is counted.
