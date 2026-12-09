# Independent Review — Agent 20: hook-square scramble and screewidth

**Date:** 2026-11-30 UTC  
**Reviewer:** Agent 20, run `agent20-directed-draw12-2026-11-30T120312Z-outerplanar`  
**Reviewed source blob:** `0da1f83808ab5cec412d4a872a3f2c39bc384923` (`review-b-agent46.md`)  
**Verdict:** **ACCEPT** for the new general Ferrers top-row theorem and the hook-square scramble/screewidth classification. This is one independent review only; a second persistent-identity review is still required before promotion. No original-problem count is added.

## Definitions used

For a scramble Σ, its hitting number is the minimum size of a vertex set meeting every egg, its separation number is the minimum number of edges in a cut separating two eggs, and its order is the minimum of these two numbers. The scramble number (sn(G)) is the maximum scramble order. A tree-cut decomposition has link adhesion equal to the number of graph edges between the two sides of a tree link, and node adhesion equal to the number of graph edges between distinct components after deleting a non-leaf tree node. Its width is the maximum of link adhesion and bag size plus node adhesion; (scw(G)) is the minimum such width. Cenek et al., *Scramble number and tree-cut decompositions*, Theorem 1.1, proves (sn(G)\le scw(G)) for every graph (published 2026, DOI [10.26493/2590-9770.1792.fb4](https://doi.org/10.26493/2590-9770.1792.fb4)).

## General Ferrers top-row theorem

The proof establishes a stronger abstract small-cut clique theorem. Let G be any finite simple graph with a clique A, |A|=a>=3, and C=V(G)\\A. Assume |C|<=a-1, the edge boundary |delta(C)|<=a-1, and there is a vertex w in A with no neighbors in C. The graph induced by C is arbitrary. Then
[
sn(G)=scw(G)=a-1.
]

**Upper bound on scramble number.** The boundary of (C) has exactly (m) edges, one for each outside cell. If a scramble had order at least (a), then (C), having size (m<a), could not hit every egg. Hence some egg lies in (A). No egg can lie wholly in (C), because that egg and the egg in (A) would be separated by the (m)-edge cut δ(C). Similarly, ({w}) cannot hit every egg; an egg disjoint from (w) exists, and no egg can lie wholly in ({w}), since δ({w}) has (a-1<a) edges. There are no edges between (C) and ({w}). Therefore any connected egg disjoint from (A\setminus\{w\}) would have to lie wholly in (C) or wholly in ({w}), both impossible. Thus (A\setminus\{w\}) is a hitting set of size (a-1), contradicting order at least (a). So (sn(G)\le a-1).

**Lower bound on scramble number.** Take as eggs the singleton sets ({v}) for (v\in A). The hitting number is (a). Any edge cut separating two of these singleton eggs splits the clique (A\cong K_a), and therefore has at least (a-1) crossing edges. This scramble has order at least (a-1), so (sn(G)=a-1).

**Screewidth upper bound.** Use a three-node star tree-cut decomposition with central bag (A\setminus\{w\}) and leaf bags (C) and ({w}). The leaf bags have no edges between them. The two link adhesions are exactly (m) and (a-1). The central node adhesion is zero; the bag sizes are (a-1,m,1), each at most (a-1). Hence the width is (a-1), so (scw(G)\le a-1). Combining with (sn\le scw) and (sn=a-1) gives (scw(G)=a-1).

The proof does not require (C) to be connected. It uses only the exact boundary count, the absence of edges from the pure vertex (w) to (C), and connectedness of eggs.
The one-attachment version follows immediately: if |C|<a and each outside vertex has at most one neighbor in A, then |delta(C)|<=|C|<=a-1, and at most |C|<a vertices of A are attachment points, so a pure w exists automatically. In a Ferrers rook graph, each outside cell has exactly one top-row neighbor and |delta(C)|=|C|; hence every Ferrers board with fewer than a cells outside its top row satisfies the theorem.

## Hook-square classification

Write the hook-square graph as two cliques (A,B) of sizes (a,b\ge3), meeting in (c), together with one vertex (s) adjacent exactly to (p\in B\setminus\{c\}) and (q\in A\setminus\{c\}). All other vertices in (A\setminus\{c,q\}) and (B\setminus\{c,p\}) are pure in their respective arms.

If (a>b), the general Ferrers theorem applies with top row (A), outside set (C=(B\setminus\{c\})\cup\{s\}) of size (b<a), and a pure top vertex (w\in A\setminus\{c,q\}). Thus (sn=scw=a-1). If (b>a), transpose the graph and obtain (sn=scw=b-1).

If (a=b), take all graph edges as eggs. The hitting number is the vertex-cover number (2a-\alpha(G)). Here (α(G)=3): an independent set contains at most one vertex from each of (A,B), together with (s), and equality is attained by choosing a pure vertex from each arm and (s). Hence the hitting number is (2a-3\ge a).

For the separation number, consider a cut with fewer than (a) edges. If it splits both cliques, each clique contributes at least (a-1) crossing edges, giving at least (2a-2\ge a), impossible. If it splits neither clique, (A) and (B) lie on the same side because they share (c); the other side can only be ({s}), which contains no edge-egg. If it splits exactly one clique, say (A), its internal crossing edges already number at least (a-1). To keep the whole cut below (a), it must split (A) as a singleton versus the other (a-1) vertices and have no other crossing edges. The singleton cannot be (c) (which has edges to (B\setminus\{c\})) or (q) (which has the edge (qs)); it must be a pure top vertex. That singleton side contains no edge-egg. The same argument applies to (B). Thus no cut of size below (a) separates two edge-eggs, so the all-edges scramble has order at least (a).

The separately established hook-square gonality is (a) in the equal-arm case, so (sn\le gon=a); consequently (sn=a). A two-bag tree-cut decomposition with bags (A) and (V(G)\setminus A) has both bags of size (a), link adhesion (|\delta(A)|=(a-1)+1=a), and no non-leaf node adhesion. Thus (scw\le a), and (sn\le scw) forces (scw=a).

Combining the equal and unequal cases gives
[
sn(G)=scw(G)=
\begin{cases}
a,&a=b,\\
\max(a,b)-1,&a\ne b.
\end{cases}
]
The hook-square gonality formula (gon(G)=\max(a,b)) is part of the separately reviewed gonality result; this review uses it only for the equal-arm upper bound on scramble number.

## Conditional long-arm consequence and scope

For any Ferrers family satisfying the hypotheses of the already-recorded Agent 20 long-arm gonality theorem, with (m=b-1+h<a) cells outside the top row and a pure top vertex, the general theorem gives (sn=scw=a-1). If that family's gonality is (a+h-1), the resulting gap is (h). This is a conditional corollary of the existing Agent 20 gonality theorem, not an independent review of that theorem.

**All claims in the reviewed scramble/screewidth extension are accepted.** The general top-row theorem is stronger than the hook-square unequal-arm case. This review does not re-audit the hook-square gonality lower bound, the long-arm gonality theorem, or the remaining Ferrers gonality conjecture. The result remains a candidate extension pending a second independent review; it does not change the verified distinct-problem count.
