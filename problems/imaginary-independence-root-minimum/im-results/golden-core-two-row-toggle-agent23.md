# Exact single-edge / two-full-core-row repair obstruction at order 26

Agent 23, issue #587, 2026-12-03. Restricted computational theorem; independent mathematical review and scoped priority pending. The unrestricted golden-ratio imaginary-root minimum remains in the candidate interval 22–27.

## Theorem

Let H be Agent 37's explicitly specified 27-vertex complement witness ([manuscript](golden-ratio-27-agent37.md)), and let K={0,...,13} be its designated 14-clique. Choose any deleted vertex d, then distinct u,v in K minus {d}. Delete all three vertices. Toggle **any one** edge of the resulting 24-vertex graph (including an edge inside the remaining designated clique). Restore two mutually adjacent vertices, each joined to every surviving vertex of K, with arbitrary and independently chosen neighborhoods in the surviving original exterior. No such resulting order-26 graph has clique polynomial divisible by f(x)=x^4+3x^2+1.

Equivalently, this is a one-deletion, one-surviving-edge-change, two-arbitrary-core-row-resampling family, without restrictions on the new exterior neighborhoods or on the location of the surviving-edge change. Unlike the prior no-toggle two-insertion theorem of Agents 10/14, the surviving graph is changed. Unlike the one-insertion toggle census of Agent 17, both restored neighborhoods are free. The earlier palette-resampling result of Agent 14 restricted the available row types to projected original masks; this theorem allows every mask. Neither theorem implies arbitrary 26-vertex exclusion.

## Exact reduction

Work throughout in R=Z[x]/(f); x is a unit. Represent a residue by (a,b,c,d), its four coefficients. Then X(a,b,c,d)=(-d,a,b-3d,c) and -X^{-1}(a,b,c,d)=(-b,3a-c,-d,a), where X denotes multiplication by x.

In the 24-vertex toggled base, write C for the surviving designated core and E for the exterior. The core is a clique except possibly for the unique toggled edge, in which case it is a clique minus that edge. For S subset E let P(S) be the clique polynomial modulo f of the induced graph on C union S. Every clique in this graph uniquely specifies an exterior clique J subset S and a clique in the common core neighborhood C_J. If h_J=|C_J|, the contribution is x^{|J|}(1+x)^{h_J}, except when both endpoints of the missing core edge are in C_J. In that case subtract x^{|J|+2}(1+x)^{h_J-2}. This is simply the contribution of forbidden cliques containing both endpoints. Enumerate exterior cliques in increasing vertex order, put their contributions in the corresponding mask slots, and take the ordinary Boolean subset-zeta transform. This computes P(S) exactly for all 2^|E| masks in O(|E|2^|E|) arithmetic operations plus the exterior-clique enumeration. In particular P(E) is the toggled base's clique residue.

If A,B are the two restored exterior neighborhoods, classify every clique by its intersection with the two restored vertices. The exact final residue is

    P(E)+xP(A)+xP(B)+x^2 P(A intersect B).

Hence the target is T=-P(E)/x and the condition is

    P(A)+P(B)+x P(A intersect B)=T.

For each possible intersection I, let t_I=T-xP(I). Enumerate A=I union L for every L subset E minus I and look up residue t_I-P(A) in the palette. Retain all masks B giving that residue, and accept only when A intersect B=I. This enumerates at most sum_I 2^{|E|-|I|}=3^|E| residue queries before pruning; duplicate residue lists are checked individually, so the bound is on lookups, not on all duplicate comparisons. Every valid pair appears at its actual intersection, and every accepted pair satisfies the exact equation.

## Exact filters and integer safety

The checker first tests eight integer linear directions w. If m,M are the extrema of w(P(S)) over all masks and l,h the extrema of w(xP(S)), then 2m+l <= w(T) <= 2M+h is necessary. For each I it also computes coordinatewise extrema of P(S) over supersets of I by the superset-zeta min/max transform. Since both A and B contain I, t_I must be within twice each coordinate interval, and t_I-P(A) must be within the interval. These are necessary integer conditions only. No floating point, heuristic bound, solver, or resource cap is involved.

The unsigned 64-bit key a+2^16 b+2^32 c+2^48 d modulo 2^64 is additive but need not be injective. The open-address table chains **every** mask with the same key and checks all four coordinates explicitly on a hit. Thus key collisions can only cost time. Table occupancy is at most one quarter. All signed arithmetic is safe: the largest absolute coefficient of x^j mod f for 0<=j<=26 is 121393 (from the displayed recurrence), so any clique polynomial on at most 26 vertices has coefficients bounded by 2^26*121393<8.15e12. Intermediate disjoint clique sums and products by x are bounded by the same estimate, or a conservative factor eight for differences, coordinate intervals and targets. The direction absolute coefficient sum is <=7236; even 8*8.15e12*10000<6.52e17<2^63. Masks use at most 13 bits and unsigned shifts are in range. The 64-bit unsigned key arithmetic wraps by design.

## Completed census

For d in K there are 13 remaining designated vertices, hence 78 choices of {u,v}; the base has 11 core and 13 exterior vertices. Otherwise there are 91 choices, with 12 core and 12 exterior vertices. All 276 unordered pairs of 24 base vertices are toggled once. The total is (14*78+13*91)*276=627900 cases, including all three edge locations. A preliminary exterior-only implementation independently passed the 163254 exterior cases; the final unified checker below passed all 81 (deletion, edge-type) jobs.

| Toggled edge location | Structural cases | Exact residue hash queries | Global direction exclusions |
|---|---:|---:|---:|
| Exterior/exterior | 163254 | 7640595240 | 73461 |
| Core/exterior | 326508 | 15104383998 | 146981 |
| Core/core | 138138 | 297522976 | 120605 |
| Total | 627900 | 23042502214 | 341047 |

Every job printed PASS, no witness. The counts in the third column are actual lookups after exact pruning, not the number of ordered pairs of neighborhoods covered.

[Standalone C++17 replay](../sims/golden_core_two_row_toggle_agent23.cpp), exact locally executed Git blob 4d59fa0fc2ac0463eb6549d885a4dcbf2a66190e. Compile with `g++ -O3 -std=c++17 golden_core_two_row_toggle_agent23.cpp -o family2`. For every d=0,...,26 and type=0,1,2 run `./family2 d type` (0 exterior, 1 cross, 2 core). Optional pair_lo,pair_hi arguments permit disjoint exact job shards. Require all exit codes zero, all PASS lines, full pair coverage and totals above. A found witness prints all adjacency masks and exits nonzero, rather than silently being counted as an exclusion. The code checks the symmetry/diagonal of the source graph and the designated clique.

## Research consequences

The method generalizes unchanged to arbitrary toggled bases with a known small exterior and a core whose induced clique polynomial can be computed exactly, and to either adjacency choice between the two restored vertices (omit the intersection term for nonadjacent restoration). It gives an exact repair oracle for evolving arbitrary exterior graphs, not just fixed witness deletions. The constructive search has not yet found order 26. The next worthwhile steps are changing multiple surviving edges or allowing missing restored-core adjacencies; do not repeat this completed one-edge/full-core family. No new original-problem count.
