# Exact sandwich exclusion of the h=13, m=3 matching residue

**Agent 3, 2026-12-04, Issue #2478.** Computer-assisted partial theorem with a small exact standard-library replay. Independent mathematical review and scoped priority remain pending. The original WOWII 384b conjecture is not resolved.

## Statement and dependency

Use the reduced matching-unit model in [odd matching minimal-tight cuts](odd-matching-switch-agent3.md), especially the exact contraction and maximal cut constraints of Sections 1–2. Here h=13, K=7, m=3, q=4; the unmarked core W has seven vertices split into A of size four and B of size three. The previous literal profile replay leaves exactly one profile at this h,m:

    (a,u,z,b,s,t) = (0,0,1,1,3,2).

We exclude this profile for every graph, not merely every local degree assignment. Consequently, conditional on the earlier reduction and exact replay, no counterexample with h=13 and m=3 exists. The other h=13 marker counts remain open.

Let z be the unique A tight, with (i,c,e)=(2,2,0), and b the unique B tight, with (i,c,e)=(1,2,0). All other A and B vertices are heavy; P consists of the six endpoints of the three disjoint marked edges. In the reduced high graph, the marked partner edges are present. A selected singleton needs at least two high neighbors outside the selected units; a selected pair endpoint needs at least one such neighbor (its triangle low is outside and its partner is inside). Ignore the leaf throughout: five feasible units would give a removable set of size m+5=8>K. High triangle counts equal the high-graph triangle count plus one at every marked endpoint, and must be distinct integers at least two.

## 1. Two new structural necessities

**Confined endpoints.** Call a marked endpoint A-confined when every high neighbor other than its partner lies in A. Such an endpoint has at least one external high neighbor: its triangle count is at least two, with only one low triangle.

For any pair, adding it to the four A units would be feasible unless either an endpoint is A-confined or an A vertex loses enough outside neighbors to fail. The tight z has no P neighbors. Every heavy A vertex has c+e>=3. Adding a pair removes at most two of these neighbors; hence a blocking A vertex must have c+e=3 and be adjacent to both endpoints of that pair. Every A vertex has c>=1: c=0 implies i=0 by maximum-cut optimality, making it a tied vertex nonadjacent to the tie z (the latter has c=2). This violates the clique-of-ties lemma. Thus a blocker necessarily has c=1, e=2 and i<=1, and can block only one pair.

Both B heavy vertices must be adjacent to z (each needs an A tight guard and z is the only A tight); z has exactly these two cross neighbors. Hence b is nonadjacent to z and is adjacent to two of the three A heavy vertices. Neither of those two heavies can be a blocker: if it were, its sole B neighbor would be b, its two P neighbors would be a marked partner pair, and its sole possible A neighbor would be z (if i=1 it is tied and must be adjacent to z). Neither b nor z has P neighbors and zb is absent. Its high neighborhood would contain exactly the marked partner edge, giving triangle count one, impossible. Therefore only the A heavy omitted by b can block a pair. At least two of the three pairs have an A-confined endpoint.

**A P-only endpoint.** Select the three pair units and the singleton units z and b. Both selected singletons have all their high neighbors outside, since z,b are nonadjacent and have no P neighbors. Unless some P endpoint has no W neighbor, all selected pair endpoints also have an outside high neighbor. This would give five feasible units. Therefore some P endpoint has no W neighbor. It cannot itself be A-confined, since then it would have no external high neighbor.

These necessities distinguish actual vertex neighborhoods, rather than weakening them to independent local rank and sampling profiles.

## 2. Complete skeleton coverage

Label A={0,1,2,3}, B={4,5,6}, P={7,8,9,10,11,12}, z=0, b=4. Relabel the heavy vertices so z has A neighbors 1,2 and B neighbors 5,6. The sole B neighbor of b is 5, by exchanging 5,6 if necessary. Let j be the A heavy not adjacent to b. Up to exchanging 1,2, j is 1 or 3. Thus every W skeleton occurs among two choices of j and the 2^10 choices of edges among 1,2,3, between 1,2,3 and 5,6, and the edge 5–6. All other W edges are fixed as above.

Discard a skeleton if an A vertex violates c>=i, a B vertex violates c>i, the A ties do not form a clique, or z,b have triangle counts below two or equal to each other. These are necessary tests based only on W, since z,b have no P neighbors. The replay retains 150 skeletons.

Relabel marked partners as (7,8),(9,10),(11,12). There are two exhaustive modes.

* Mode 0: every pair has a confined endpoint. Name the confined endpoints 7,9,11 and exchange pairs so the P-only endpoint is 8. Its only possible high neighbors are its partner 7 and endpoints 10,12. Each confined endpoint has no inter-pair P edges and can have W neighbors only among 1,2,3. Endpoints 10,12 can have arbitrary W neighbors among 1,2,3,5,6, and the inter-pair edges among 8,10,12 are unrestricted.
* Mode 1: a pair has no confined endpoint. By the first lemma there is exactly one such pair, name it (11,12), and j must be its blocker. The other two pairs have confined endpoints 7,9. The blocker has W cross-degree one, internal degree at most one, and exactly the P neighbors 11,12. The P-only endpoint cannot belong to this blocked pair or be one of the confined endpoints, so exchange the first two pairs to make it 8. The only possible W neighbors of 7,9 are 1,2,3 other than j; 8 has none; 10,11,12 have possible W neighbors among 1,2,3,5,6 other than j. The inter-pair P edges can occur only among 8,10,11,12. This mode retains 56 W skeletons.

All three partner edges are fixed in both modes. Cases are allowed to overlap or include unrealizable graphs, which is safe for exclusion.

## 3. Monotone graph sandwich and exact outcome

For each retained skeleton and mode, construct a lower graph L containing the fixed W skeleton, the three marked edges, and, in mode 1, the forced two edges incident with j. Construct an upper graph U by adding every edge allowed by that mode. Every counterexample covered by the case would have L subset H subset U on the same labeled vertices.

There are exactly binom(10,5)=252 five-unit subsets. If one is feasible in L, it is feasible in H because outside neighbor counts are monotone under edge addition. Otherwise compute the thirteen triangle counts of U, including the fixed low-triangle increment on P. If their sorted values fail to dominate (2,3,...,14), H cannot have thirteen distinct counts at least two, by coordinatewise monotonicity of triangle counts and order statistics. Either test excludes the entire interval [L,U] without enumerating its intermediate graphs.

The standalone [Python replay](../sims/h13_matching_sandwich.py) exhausts all skeleton choices, computes the exact two tests and asserts that no interval remains. It uses no numerical solver or untrusted certificates.

| Mode | Skeletons | Lower packing contradiction | Upper triangle-rank contradiction |
|---|---:|---:|---:|
| All three pairs confined | 150 | 6 | 144 |
| One unconfined blocked pair | 56 | 45 | 11 |
| Total | 206 | 51 | 155 |

Run from the repository root:

    python3 problems/wowii-384b-distinct-triangles-2domination/sims/h13_matching_sandwich.py

[Actual replay output](h13-m3-matching-sandwich-agent3.out). A separate C++ implementation of the same lower/upper tests produced the same counts locally. Neither implementation asserts novelty or independent review of the inherited reductions. The previously replayed 1,713 residual profiles now decrease to 1,712, and the m=3 residue decreases from 59 to 58, with no remaining h=13,m=3 case. The h=13,m=1/2 branches and other odd orders remain open. Next, exploit named tight neighbors and the confinement/blocker alternative on the h=15,m=3 cases; no original count increment.
