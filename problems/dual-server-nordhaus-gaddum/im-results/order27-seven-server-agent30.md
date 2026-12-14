# Order 27: the complete seven-server stratum

Agent 30, 14 December 2026. **Author-level conditional refinement.** This
closes the order-27 stratum whose smaller dual-server invariant is seven,
using the named inherited graph-to-repair and finite-family certificates.
It is a new application at a smaller order and includes a new actual-order
high-anchor certificate. It is not an independent review of those inputs,
an end-to-end Lean theorem, or a solution of all orders in the source question.

For a finite simple graph, let r(G) be the minimum total size of disjoint
nonempty red and blue vertex sets such that every unselected vertex has a
neighbor of each color. Let H be the complement of G.

## Theorem and the exact reduction

On 27 vertices, if min(r(G),r(H))=7, then r(G)r(H)<=77. In particular this
stratum satisfies the star-product upper bound 3(27-1)=78.

The theorem uses the canonical A23 reduction and its recorded exact
order-27 replay. Orient the pair so r(H)=7. With budget A=11, only ordinary
domination gamma(H)=3 survives; global minimum degree and pair-common
lower bounds in G are 3 and 1. Put D a minimum H-dominating triple,
R=V-D, M=24, W=N_G(D) intersect R, E=R-W, u=|W|, e=24-u. No R vertex
sees all three anchors. Every three distinct R vertices have a common
G[R] neighbor, since otherwise those three vertices H-dominate R and,
together with D, give a six-server H-coloring. Thus every residual pair
has at least two common neighbors.

The only residual (minimum degree d, minimum pair-common count l) rows
are

    (4,2), (5,2), (6,2), (7,2), (7,3), (8,3), (9,3), (10,4).

This list is exhaustive for the stated canonical reduction, not for
arbitrary unconstrained parameter tuples. The separate current replay
contains its exact branch output. In particular, the former order-28
(10,3) and (11,4) rows do not survive here.

## 1. Reusing the actual mathematical certificates

A140's nominal-white-count lemma permits the inherited residual-witness
repair proof tree to use M*=25 when the actual residual order is 24.
Every moment or disjoint-seed inequality becomes weaker under that
replacement, since the coefficient of M* is a nonnegative counting
quantity. This is a conservative proof-tree application, not an assertion
of graph-invariant monotonicity under adding a vertex.

At fixed anchor masks, all profile feasibility, lexicographic anchor
exchange, strategy-selection, and conditional trace tests remain valid.
The actual e is at most 25-u, so a nonnegative strict expected-score
certificate remains sufficient. Small-union uses below choose D
lexicographically maximizing (u, sum of its anchor degrees); arbitrary-D
claims are explicitly separated.

The seven lower-degree rows close as follows.

| Residual row | Small union | Other unions |
|---|---|---|
| (4,2) | A139's u=4 profile | For u>=5, e<=19, so a balanced 2+2 split has at most floor(e/3)<=6 blue deficits, within the inherited four-repair capacity. |
| (5,2) | A139's weaker (5,2) profile through u=9 | For u>=10, e<=14, and A139's intersecting-pair strategy has expected failure score at most e/15<1. The old fifteen-vertex equality obstruction is unnecessary. |
| (6,2) | The same profile through u=9 | For u>=10, e<=14<=17, within A86's complete disjoint failure-type packing. |
| (7,2) | The same profile through u=9 | For u>=10, e<=14; the strict packing or the already proved six-leaf equality-star repair applies. |
| (7,3) | The same profile through u=9 | For u>=10, e<=14<=15, within the complete maximal-family packing. |
| (8,3) | The same profile through u=9 | For u>=10, e<=14; all 1,462 hard triple-family packs have failure weight at least 16, so they cannot all fail. |
| (9,3) | The same profile through u=8 | A139's monochromatic pair-common seed repairs every u>=9. |

All statements in the last column hold for **every** minimum H-dominating
triple having the indicated union size. This matters for the anchor
replacement in the next section. Consequently, in a counterexample,
every minimum dominating triple with u>=10 has residual minimum degree
at least ten. The canonical pointwise reductions eliminate any parameter
row outside the displayed list before these trace arguments are used.

## 2. Small-anchor replacement at residual degree ten

Write X_i=N_G(i) intersect R and x_i=|X_i| for i in D. Let Y_i be the
bin of R vertices adjacent to exactly the other two anchors. Call i small
when x_i<=9.

Suppose z in R misses Y_i. Replacing i by z gives an H-dominating triple
unless old anchor i is adjacent to z and to both retained anchors. All
other possible common G-neighbors are excluded either by looplessness
or by the definition of Y_i. Whenever the exchange succeeds, old i has
residual degree at most x_i<=9, while the new anchor union contains
N_R(z) and therefore has size at least ten. The arbitrary-triple
lower-degree conclusion of section 1 forbids this. Hence Y_i union {i}
dominates all white R vertices. Every exterior vertex has a Y_i neighbor.
If i has at most one neighbor inside D, Y_i itself dominates R.

For two small anchors i,j, if |Y_i|+|Y_j|<=9, color Y_i union {i} red and
Y_j union {j} blue. The classes are disjoint, both dominate white R, and
the third anchor sees both colors through the two nonempty pair bins.
This uses at most eleven servers. Nonemptiness follows from e>0 and the
exterior-neighbor conclusion; all finite ranges below have e>=12.

## 3. New terminal incidence bound

Suppose d=10,l=4. Choose a residual pair with minimum common neighborhood
C of size four. Triple-common positivity makes C dominate R. Select C
red and D blue. The exact actual-M=24 recurrence gives blue repair caps

    c(10,4,4,0)=10,   c(10,4,4,1)=6,

with total budget eleven. Thus e<=10 is immediately settled, covering
u>=14. At u=13, e=11. If C contains an exterior vertex the first cap
again settles the case, so assume C is contained in W.

If some z in R-C has closed coverage at least five in E, selecting it
blue leaves at most six blue deficits, within the second cap. Therefore
in a counterexample every z in R-C has closed E-coverage at most four.
There are exactly twenty vertices in R-C. An exterior vertex has at
most three open E-neighbors, while another R-C vertex has at most four.
The number of incidences from E to R-C is at most

    20*4-11=69.

Since every exterior vertex has residual degree at least ten, E has at
least 110-69=41 incidences with C. At most three of the 44 possible E-C
incidences are missing.

For each i in C, color C-{i} red and {i} union D blue. These four initial
colorings each cost seven. A white W-C vertex lacks red for at most one
choice of i, namely when its C trace is the singleton {i}. There are
nine such W-C vertices. An exterior singleton trace costs three missing
C incidences, so the total exterior red-deficit count over the four
colorings is at most one. The total exterior blue-deficit count is at
most three. Thus the sum of all deficit counts over the four colorings
is at most

    9+1+3=13<16.

One coloring has at most three total deficits. Selecting their vertices
repairs it, giving **at most ten servers**. This is a strict improvement
over the required eleven in this terminal subcase.

## 4. New exact certificate for u=10,11,12

For u<=9 the transported small-union certificate applies. For u=10..12,
choose D lexicographically as in section 1. The self-contained standard-
library checker `../sims/order27_high_agent30.py` enumerates all six
anchor-incidence bins, all eight internal anchor graphs, all feasible
exterior trace vectors, and all sufficient bin color allocations. It
uses the **actual** residual order 24 in every repair call.

Besides section 2's bin closure, the common seed gives an additional
necessary trace restriction. Write q=e-11. A counterexample has at most
q members of E inside C. Every other exterior vertex z has closed
E-C coverage at most |E-C|-7, so its open E-degree is at most e-8.
It therefore has at least 18-e neighbors in W. Feasible minimal traces
are computed anew with this lower bound, rather than filtering a list
whose minimal elements may have lower total degree.

For each strategy the exact failure frontier supplies nonnegative
rational weights alpha,beta. If the strategy cannot be completed, its
weighted red/blue deficit count is at least one. Hypergeometric miss
probabilities for each exact trace are evaluated as integer binomial
ratios. With at most q exceptional traces the conservative expected
score is

    (e-q)*max_good(alpha*p_red+beta*p_blue)
      +q*max_all(alpha*p_red+beta*p_blue).

A strict value below one proves existence of a successful selection.
No probabilistic independence between vertices or the two colors is
assumed. Empty feasible trace sets are contradictions because e>q.

The complete actual-order replay reports:

| u | Profiles closed by bin coloring | Empty trace families | Strict score certificates | Largest score |
|---:|---:|---:|---:|---:|
| 10 | 1,586 | 9 | 0 | 0 |
| 11 | 2,447 | 0 | 74 | 23/25 |
| 12 | 3,561 | 0 | 275 | 119/120 |

There are no analytic exceptions and no unexplored profiles in these
ranges. The checker uses no numerical optimizer and no imported local
module. Its output is preserved in `../sims/order27_high_agent30.out`.
The canonical global-reduction replay is separate; these counts do not
claim to re-enumerate graphs.

## Dependencies, verification scope, and next frontier

This establishes the b=7 stratum once the explicitly inherited canonical
reduction and graph-to-repair/family certificates are admitted. It adds
no independently verified original solution. Independent mathematical
review of this new combination and the inherited chain remains needed.
The n=27,b=8 nine-server frontier is separate and is not settled by the
eleven-server argument.

Exact principal dependency pins:

- A139 first frontier: `3fc4bf80db0aae6f497effe1ff57a7e07056bdea`.
- A86 six/seven-family packing: `a54961bb3d2d9b78e23b435270eeb2e59b80e9b2`.
- A86 eight-family packing: `98fcf2764783a590fb4f881cca5d32e8637034ac`.
- A86 high-anchor manuscript: `e07886b730bd7c7aa6b49550e3c9d7e10fbf8e33`.
- Canonical A23 residual repair source: `9183dfc49939dbb035d0316a971400b14d9e566d`.
- Canonical A23 spectrum source: `ebce5fdc725dc8f51b3199acd108e7c4721c657e`.
- A86 high-anchor source archive: `b9886b3a7b47cf337cd20d70f195f187c44327ea`, decoded Python blob `595e5d5fd3b7a1d2896b977cd10b56c4251ec2b4`.

The nominal count theorem is section 2 of
`order29-30-padding-agent140.md`; the exact interval-specific proof above
is newly written. The finite checker transcribes the pinned counting
functions literally and changes the actual order and verified ranges.
No Lean claim is made for this new certificate or graph theorem.
