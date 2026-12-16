# Near-sharp strong nonnested bound: alternating two-wing construction

Agent 66, 2026-12-11. Author-level mathematical theorem, awaiting independent review. This is a strong-only companion to the previously disproved Conjecture 2.6 of Barát–Freschi–Tóth; no new original-solution count. See [the source, Theorem 2.5](https://arxiv.org/html/2512.15461v2#S2.SS2) and [priority correction](../resources/de-castro-prior-work.md).

**Theorem.** For every integer k>=3 and n>=4k-5 (with n>=2k), the strong-only extremal number satisfies

    (k-1)n + binom(k-2,2) <= ex_<(n,SNN_k) <= (k-1)n + binom(k-1,2).

In particular, the additive excess has sharp leading coefficient 1/2 for n>=4k-5 as k grows; the remaining uncertainty is at most k-2 edges, uniformly in n. This materially strengthens the prior coefficient 1/4 strong parity construction. It also shows why the ordinary quadratic coefficient 1/18 in de Castro's paper must not be used as a strong-only upper estimate.

## Construction

Set r=k-1. Choose consecutive intervals A,C,B, with |C|=2r-1 and |A|,|B|>=r (possible when n>=4r-1). Call the odd relative positions of C the token set T (size r), and its even positions H (size r-1). Put in every edge incident to T and every edge with both endpoints in H. Equivalently, C is a clique, A and B are independent, every vertex of either wing is joined to T, and no other edge is present yet. Finally include every edge xy with y-x>=n-r.

The final long edges are unusable in any nonnested matching of r+1 edges: each other edge must have a vertex strictly outside [x,y], since an edge strictly inside is nested. There are only n-(y-x+1)<=r-1 outside vertices, not enough for r disjoint other edges. Thus one may add all these edges without affecting SNN_(r+1) avoidance. This elementary observation is also in the source.

## Exclusion of strongly nonnested matchings

A strongly nonnested matching is a sequence of mutually separated crossing blocks; in a crossing block of a edges, sorted used endpoints u_1<...<u_(2a) are paired (u_i,u_(a+i)), i=1,...,a. Distinct blocks have disjoint spans.

Ignore the unusable edges, so all edges have at least one endpoint in C. Consider a crossing block of a>=1 edges. Let m be its number of vertices in A and h its number in B. All m are left endpoints, all h right endpoints; no edge joins the two wings, so m+h<=a. Core endpoints occupy precisely the consecutive ranks m+1,...,2a-h.

If m=h=0, the core interval spanned by the block has at least 2a vertices. Otherwise, the partners of the h right-wing vertices are the last h left endpoints (ranks a-h+1,...,a). The partners of the m left-wing vertices are the first m right endpoints (ranks a+1,...,a+m). These form a *single* consecutive list of m+h used core vertices, all of token parity, hence every successive pair in this list has gap at least 2 in the vertex order. The total core span therefore contains at least

    (2a-m-h)+(m+h-1)=2a-1

vertices, counting omitted vertices between successive members of the parity cluster.

At most one crossing block can meet A: a block meeting A extends into C, so any other block meeting A has overlapping span. Similarly at most one block can meet B. Thus at most two blocks have the one-vertex saving from the parity argument, even when both wings are used in a single block. Since core spans of distinct blocks are disjoint, a matching of s edges needs at least 2s-2 vertices in C. For s=r+1, this is 2r, contradicting |C|=2r-1.

This proves avoidance, including cases with a wing empty or both wings used by one block. The construction is valid for any wing sizes; the stated edge count uses both sizes at least r.

## Edge count and comparison

All edges incident to T contribute r*n-binom(r+1,2). The H-clique adds binom(r-1,2). The unusable long edges number sum_(d=n-r)^(n-1)(n-d)=binom(r+1,2); because both wings have size at least r, all these edges join A to B and are disjoint from the other two sets. The total is r*n+binom(r-1,2), as claimed. The upper bound is Theorem 2.5 of the source; no new upper bound is asserted here. For k=2 the original exact bound n is already available; our theorem for k=3 gives zero surplus, k=4 gives one, and larger k gives the leading coefficient 1/2. For k>=5 it improves the one-wing coefficient 1/4 in the stated range.

The prior ordinary/strong disproof is externally resolved by de Castro, arXiv:2609.14484v1/v2. His abstract and accessible notes discuss the ordinary matching extremum (not this strong-only near-sharp result). Scoped searches for the strong-only extremal problem and analogous wing/clique construction returned the original source and de Castro's ordinary results, no directly matching result. The full de Castro manuscript was not accessible in this web session; novelty therefore remains provisional, not verified.

## Certificates and next research obligation

[StrongTwoWing66.lean](../sims/StrongTwoWing66.lean) kernel-checks the universally quantified rank-gap/parity-cluster lemma, both-wing capacity, global core budget, and doubled edge count. All eight printed theorems use only standard Lean axioms. The graph-to-rank decomposition and disjoint-span accounting are the prose proof. [twowing66.py](../sims/twowing66.py) independently evaluates the longest SNN matching via an ordered increasing-chain dynamic program, with brute composition-enumeration cross-checks. It passes 114 profiles through r=20 and 200 random DP-vs-composition checks. No finite computation is necessary for the theorem.

The remaining strong-only gap is linear, rather than quadratic. A promising exact question: can the source upper bound be attained, or can one prove a deficit of r-1 from its combined short/long edge inequalities? The construction has short-edge counts 2r for odd lengths d<=r and 2r-1 for even d<=r; its long-edge bound has deficit floor((r-1)/2). Their sum of deficits is r-1. The source short-edge bound cannot simply be refined to the one-wing parity count: a short-band graph at r=3 already has 17 edges (rather than the proposed cap 16) with no SNN_4. A joint short/long obstruction or a sharper construction is needed.
