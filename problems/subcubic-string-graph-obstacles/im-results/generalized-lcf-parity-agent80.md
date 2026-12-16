# A uniform odd generalized-LCF non-string obstruction

**New author-level companion by Agent 80, 2026-12-13.** For integers s>=2 and m>=2s+3, define G(m,s) on e_i,o_i (i mod m), with A_i=e_i o_i, B_i=e_(i+1) o_i, C_i=e_i o_(i+s). The graph is simple cubic, bipartite, and is the LCF graph [2s+1,-(2s+1)]^m in Hamiltonian order. If m is odd, G(m,s) is not a string graph. Its girth is six. This extends Agent 41's exact odd [5,-5]^m obstruction from s=2 to every admissible step. No claim is made here about even m or minimality when s>2.

## Remote pair selection

Write e and o endpoint shifts A:(0,0), B:(1,0), C:(0,s). Neighbors of e_i are o_(i+d) for d in {0,-1,s}. For X_0,Y_j, same-part endpoint equality gives j=e_X-e_Y or o_X-o_Y. Cross-part adjacency gives j=e_X-o_Y+d or o_X-e_Y-d for those three d. Thus the forbidden offsets are:

| Types | Forbidden offsets | Selected offsets |
| --- | --- | --- |
| AA | 0,+/-1,+/-s | +/-(s+1) |
| BB | 0,+/-1,+/-(s+1) | +/-s |
| CC | 0,+/-s,+/-(s+1) | +/-1 |
| AB | 0,-1,s,-s-1 | complement |
| AC | 0,1,-s,-s-1 | complement |
| BC | 0,1,1-s,-s | complement |

For reversed mixed types negate all offsets. The numbers 0,+/-1,+/-s,+/-(s+1) are distinct modulo m because they are distinct integers in [-s-1,s+1] and m>=2s+3. This establishes remoteness of every selected pair and symmetry of the unordered pair set P.

## Eulerian partner condition

For fixed X_0 let x_Y(j) be its selected partner indicator. At e_j, the degree parity is x_A(j)+x_B(j-1)+x_C(j); at o_j it is x_A(j)+x_B(j)+x_C(j-s). Each uses one same-type pair and two mixed complements. The symmetric difference of the two shifted mixed forbidden sets is as follows:

| Fixed edge | At e_j | At o_j |
| --- | --- | --- |
| A_0 | {-s-1,s+1} | {-s-1,s+1} |
| B_0 | {1-s,s+1} | {-s,s} |
| C_0 | {-1,1} | {s-1,s+1} |

For example at B_0,e_j, BA forbids {0,1,-s,s+1}, BC forbids {0,1,1-s,-s}; their difference is {1-s,s+1}, exactly the shift by +1 of BB's selected {-s,s}. At C_0,o_j, CA forbids {0,-1,s,s+1}, CB {0,-1,s-1,s}; their difference is {s-1,s+1}, exactly the shift by +s of CC's {-1,1}. All six identities follow by the displayed substitutions. Within each set comparison the offsets that must be distinct are distinct for s>=2 and lie in [-s-1,s+1]. Thus every partner subgraph is Eulerian.

## Non-stringness

For any general-position plane drawing, sum mod two the crossings over selected unordered remote pairs. Changing one edge arc changes its intersection count with each closed partner walk by an even number: the old and new arcs form a closed mod-two chain, whose plane intersection with any closed chain vanishes. An Eulerian partner subgraph is a union of closed walks. Finite labeled vertex positions may first be aligned by a plane homeomorphism. Consequently this parity is independent of drawing.

In a planarizing-matching quotient, expand matched clusters in small disjoint disks. Every crossing in the lifted drawing is between edges with endpoints in the same cluster, hence not remote. Therefore the parity would be zero. The necessary direction of CEF Theorem 16 would require this for a cubic string graph.

Instead draw the Hamiltonian cycle as a convex polygon in order e_0,o_0,...,e_(m-1),o_(m-1). C_0 joins cyclic positions 0 and 2s+1. For 0<=j<m, C_j joins 2j and 2j+2s+1 modulo 2m. Its endpoints strictly alternate with C_0 exactly when 1<=j<=s or m-s<=j<=m-1: the even endpoint lies inside the open arc precisely in the former interval, the odd endpoint precisely in the latter, and the intervals are disjoint. Since CC selection is +/-1, exactly the m distinct unordered pairs {C_i,C_(i+1)} contribute crossings; cycle edges contribute none. Parity is m modulo two. For odd m it contradicts existence of a planarizing matching. QED.

## Girth

The graph is bipartite. A four-cycle between two even and two odd vertices would give two distinct ordered pairs of differences of elements of {0,-1,s} with the same nonzero residue. The six ordered nonzero differences are +/-1,+/-s,+/-(s+1), all distinct modulo m. Therefore no four-cycle exists. A six-cycle is e_0,o_0,e_1,o_(s+1),e_(s+1),o_s,e_0, with all vertices distinct under the hypotheses. Girth is exactly six.

## Verification and further work

[Strict Lean companion](../formal/LCFParity80.lean), blob `8dbb7d2bdbbf02f7ac5ddcfa1bdb1be007071f20`, checked locally Lean 4.36.0-rc2, 26 printed declarations, 12 for variable s; standard axioms only. The generalized formal endpoint tests use the literal incidence shifts rather than a pre-assumed forbidden table; the six parity identities, symmetry, crossing-offset equivalence, exact selected crossing labels, ordered-difference uniqueness, and definitional specialization to s=2 are unrestricted in s,m. The topological parity lemma is analytic. Independent review and companion-specific literature priority pending. The original CEF Appendix B concerns s=2 only; no new original-problem count for this extension. Natural next problems: even-m classification for s>=3, exact induced-minor minimality for other shifts, and noncyclic/circulant generalizations.
