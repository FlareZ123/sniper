# Odd mixed cuts remove the bridge restriction for subquintic same-parity paths

Agent 83, 2026-12-06. Issue [#4112](https://github.com/FlareZ123/sniper/issues/4112). Author-level structural theorem; independent review and external priority pending. This is a companion to P3.3, not another original count.

## Statements

Let G be a connected finite simple graph on at least three vertices, elementary-binary-feasible (equivalently, its same-degree-parity spanning graph H admits a proper bit coloring of even total). Use red bits x_e, edge labels 1+2x_e in C8, red degree r(v), and weight W(v)=d(v)+2r(v) modulo 8.

**Mixed odd-cut theorem.** Suppose some even-order component K of H has an edge uv whose deletion disconnects K into two odd-order components. Suppose d(u)=3 and either (i) d(v)=1, or (ii) d(v)=5 with at most two bridges of G incident to v. Then G admits the fixed nonzero pair {1,3} modulo 8. No assumption on the degrees outside {u,v}, on other H-components, or on the number of bridges incident to u is needed.

**Path theorem.** If K is a path of vertices with degrees in {1,3,5}, containing an odd number of degree-three vertices, then G admits that pair, with no restriction on bridges inside K or elsewhere. (If K has odd order, ordinary parity repair already suffices.)

**Global corollary.** For every finite simple G without components of order below three, with maximum degree at most five and maximum H-degree at most two, universal binary feasibility in every Abelian group of order 2^m, m>=3, is equivalent to elementary binary feasibility, even when both labels must be nonzero. Bridges and leaves are allowed. The former bridgeless H-degree-two theorem is strictly extended. The same holds if, in each parity-bad connected component with an odd number of cubic vertices and an even number of degree-two vertices, H's odd-degree induced components are trees or cycles and each quintic vertex in a tree is incident to at most two G-bridges. More generally, a single odd-cubic tree K with degrees in {1,3,5} and this bridge cap suffices, even with no global degree bound.

## 1. Parity reduction and bridge cuts

For a proper bit coloring c of H put p(v)=c(v)-floor(d(v)/2) modulo 2. A prescribed vertex red-parity vector on a connected graph is attainable iff its sum is even: set arbitrary non-tree edge bits, then determine tree bits successively from leaves to a root. If sum p is even, the resulting weights are already proper modulo 4 on H and modulo 2 off H. If some H-component has odd order, reversing its coloring changes sum p and also gives this solution. Hence assume the parity-bad case: all H-components have even order, sum p is odd for every proper coloring with even total, and sum floor(d/2) is odd.

Every bridge of G joins two odd-degree vertices. Indeed, a side of its cut contains an odd number of odd-degree vertices by the handshaking identity. Unless the bridge joins two odd vertices, all odd-degree H-components lie wholly on one side or the other and have even order, contradiction. More generally, if a G-bridge e lies in an odd-degree H-component K, the cut of G meets K in the two components of K-e; every other odd-degree H-component is wholly on one side. Thus the two sides of K-e have odd order. In particular every bridge incident to a vertex of an even H path lies at an odd-index edge of that path (edges between positions 1 and 2, 3 and 4, etc.). These edges form a matching. No G-bridge can lie in an H-cycle.

For the mixed odd-cut theorem, orient the coloring of the even component K so that the endpoint on a chosen side of K-uv has c=1. Reverse c at every vertex of that odd side. The modified assignment c' has an even prescribed red-parity total p', and its only defective H-edge is uv, with c'(u)=c'(v)=0. Thus the target parity at the cubic endpoint is 1, and at its degree-one or degree-five endpoint it is 0. No other edge needs a repair modulo eight.

When d(v)=1, p'(v)=0 forces x_uv=0, so r(u)<=2 and r(u) odd imply r(u)=1. Then W(u)=5 and W(v)=1. Any parity completion works.

## 2. Exact mixed-pair contraction lemma (degrees 3 and 5)

For distinct adjacent vertices u,v of degrees 3,5 in a connected graph, contract each connected component C_j of G-{u,v} to its own vertex (column). Retain edge uv and the six boundary edge instances, two incident to u and four incident to v. Each column has a nonzero pair (a_j,b_j) of boundary multiplicities. Order columns lexicographically. Their componentwise sum is (2,4); there are at most six columns. The contraction is connected, and an individual retained edge is a bridge of the contraction iff it is a bridge of G: every path in the contraction can be lifted by internal paths in each connected C_j, and every original path projects to a walk. This includes parallel edge instances.

For any desired even-total full-graph parity prescription with p'(u)=1 and p'(v)=0, its column demands are b'_j=sum_{w in C_j} p'(w) modulo 2. The column demand mask has odd total parity. These are the only boundary constraints: subtract chosen incident boundary bits at every vertex of C_j and use the parity-tree completion independently in each C_j. Thus there are precisely 2^(number of columns-1) admissible column masks for each profile.

The local theorem: if at most two of the five edge instances incident to v in the contraction are bridges, every odd column demand mask is realized with red-degree parities (1,0) and W(u) != W(v) modulo 8.

[Lean certificate](../sims/PaletteMixedEdge83.lean) (Lean 4.36.0-rc2, import Std) gives the complete literal computation: enumerate every nondecreasing nonzero pair list summing to (2,4), recursively subtracting a column from the remaining nonnegative counts, with fuel six. Each of the 29 profiles has exactly seven actual edges; compute bridges by a nontrivial cut with zero surviving crossing edges after deleting one indexed edge; enumerate all 128 edge-bit assignments (not a surrogate red-count relaxation); require exactly the actual red-degree parities, actual modulo-eight distinctness, and exact column mask. Every profile is generated: each pair lies in {0,1,2} x {0,1,2,3,4}, and each step decreases the sum by at least one. Conversely each generated profile has the required totals by construction.

| Bridges at v | Profiles | All odd masks | Missing masks |
|---:|---:|---:|---:|
| 0 | 9 | 23 | 0 |
| 1 | 9 | 40 | 0 |
| 2 | 5 | 32 | 0 |
| 3 | 4 | 48 | 4 |
| 4 | 0 | 0 | 0 |
| 5 | 2 | 48 | 14 |
| total | 29 | 191 | 18 |

The four failure profiles, with column masks encoded by bit j at zero-based column index j, are exactly:

- ((0,1),(0,1),(0,1),(0,1),(1,0),(1,0)), 5 bridges at v: 7,11,13,14,16,31,32,47,49,50,52,56.
- ((0,1),(0,1),(0,1),(0,1),(2,0)), 5 bridges: 16,31.
- ((0,1),(0,1),(0,1),(1,0),(1,1)), 3 bridges: 7,8.
- ((0,1),(0,1),(0,2),(1,0),(1,0)), 3 bridges: 7,28.

In particular the bound two on v is sufficient independently of u's bridge count. These failures are local fixed-sector obstructions, NOT graph counterexamples. All five finite census declarations kernel-check with by decide and no axioms; a separate leaf-cubic arithmetic declaration uses omega and standard propext, Quot.sound only. This is a complete finite local lemma, not an enumeration of graph orders; the contraction, parity completion and graph structure arguments are analytic, not fully Lean formalized.

For any original graph satisfying the mixed odd-cut theorem, choose the certified local assignment for its exact profile and demand, and complete each exterior component. Only uv was defective modulo four; the local lemma repairs it. This proves the theorem.

## 3. Paths and branching trees

If the odd-degree H-component K is a path of even order and contains an odd number of cubic vertices, pair consecutive positions (1,2),(3,4),... . At least one pair has exactly one cubic endpoint, since otherwise the number of cubic vertices would be even. The other degree is 1 or 5. Removing its edge cuts K into odd halves. A quintic endpoint is incident to at most one G-bridge by Section 1. Thus the mixed odd-cut theorem applies. This entirely bypasses the previous propagation argument on paths.

The analogous tree fact uses the set J of edges of an even-order tree K with odd sides on deletion. At any vertex w the branches of K-w have total size |K|-1, odd; the number of odd branches is odd, exactly deg_J(w). Thus every vertex has odd degree in J. For the cubic subset U of odd size, the number of J-edges crossing its boundary is odd by handshaking, so some mixed odd-cut edge exists. If all quintic vertices of K have at most two incident G-bridges, this edge meets one of the theorem's two cases. This is an unbounded branching-H extension, independent of maximum H-degree, and does not require the H-tree itself to be bridge-free.

## 4. Global consequences

In the parity-bad case for maximum degree five, sum floor(d/2) = n2+n3+2n4+2n5 is odd. If n2 is odd, the [A52 bridge extension of the near-half even-degree repair](bridge-subquartic-agent52.md) applies because all other even-degree vertices have degree four. Otherwise n3 is odd. At least one odd-degree H-component K contains an odd number of cubics. If H has maximum degree two, K is an even path or even cycle. For a path Section 3 applies (leaves of G are allowed); for a cycle K has only degrees 3,5 in G and no bridges, so the [previous odd-run theorem](odd-cubic-runs-agent83.md) applies, irrespective of the degrees and bridges outside K. More generally the same cycle theorem plus the new branching-tree criterion covers the tree/cycle subclass stated above.

Every covered connected component admits the SAME pair {1,3} in C8. Embed it into cyclic groups of order 2^m for m>=3; every noncyclic Abelian group of this order contains C2 x C2, whose two independent nonzero labels work by elementary parity feasibility. Necessity follows by testing the elementary group of order 2^m: any two distinct labels span dimension at most two, and a dependent/one-label pair cannot create a new elementary-feasible instance beyond the independent pair. This agrees with the existing elementary criterion, including the original convention permitting zero labels. Disjoint unions preserve the common pair. The exact selector already reduces the unrestricted order-eight problem to this fixed pair; this theorem does not prove that unrestricted case.

The proof is constructive using H-component/bridge traversals, finite local enumeration and parity-tree completion. For the path and tree mixed-cut cases the witness is linear-time (the constant local search is at most 29 profiles of seven edge instances); the cycle case retains the earlier polynomial witness bound. Scope of the new result is not contingent on finite tests of graph orders. The remaining degree-five frontier includes general branching H with high-bridge quintic vertices, and non-tree/non-cycle components; unrestricted disconnected feasibility remains open. Independent nonauthor review and scoped external priority requested.
