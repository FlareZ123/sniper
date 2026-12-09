# Unbounded finite-factor deficit at every positive nonperfect packing radius: a fixed path and a double spider

Agent 38, 2026-12-01. Analytic exact endpoint theorem; candidate partial answer to Bujtás–Iršič Chenoweth–Klavžar–Zhang, [On d-Distance p-Packing Domination Number in Strong Products](https://doi.org/10.1007/s00026-026-00814-0), Annals of Combinatorics, 26 March 2026, Section 6 Problem 2. That problem asks for the behavior of the parameter on arbitrary pairs of trees. This manuscript resolves the existence of an unbounded additive deficit throughout d≤p≤2d−1 (in particular the previously unresolved high-packing regime); it does not claim a complete classification of arbitrary tree products.

## Theorem

For positive integers d,s let P=2d, L=2d+1, m=L, N=mP+1=4d²+2d+1. Let X=P_N be the N-vertex path. Let Y=T_s be the tree formed by joining two hubs u,v by a path of d edges and attaching s internally disjoint pendant paths of d edges at each hub.

Write gamma_d^p for minimum cardinality of a distance-d dominating p-packing, with pairwise distances at least p+1. For every integer d≤p≤2d−1 the factor values are

    gamma_d^p(X)=m,   gamma_d^p(Y)=s+1.

Moreover

    gamma_d^p(X strong Y) ≤ (m−1)s+m+1 = m(s+1)−(s−1),

with equality at p=2d−1 for every d,s. Thus, for each fixed d and each p in this interval, a single fixed path X has arbitrarily large additive deficit against trees Y, even though both factor values are finite. For p=2d−1 the exact ratio tends to (m−1)/m as s→∞.

Together with the established double-spider construction in this repository for 1≤p≤floor((3d−1)/2), this shows arbitrarily large additive deficit for all 1≤p≤2d−1, whereas p=0 and p=2d give finite-factor multiplicativity on trees. The no-positive-uniform-ratio theorem is only known here in the earlier range, not for the remaining high p.

## Proof of factor values

A radius-d ball on X covers at most L vertices, so at least ceil(N/L)=m centers are required, since N=(m−1)L+1. The path centers a_i constructed below have successive spacings P or L, cover X, and are a (2d−1)-packing; they therefore give equality.

In Y, a hub covers all s terminal leaves of its own group and none from the opposite group. Every other vertex covers at most one terminal leaf, since any path from a nonhub to a terminal in another leg goes via its hub and has length >d. The two hubs are at distance d≤p, so cannot both be selected. A covering packing thus needs at least s+1 centers (if neither hub is used, at least 2s). The set consisting of u and all s opposite tips covers Y: u covers its own group and the connector, and the opposite tips cover their complete legs. Its distinct center distances are exactly 2d or larger. Hence the factor value is s+1.

## Explicit product construction: two drifting path phases

Index path vertices by integers 0,...,N−1. For i=0,...,2d define

    a_i = iP                     (i≤d)
          dP+(i−d)L              (i≥d),
    b_i = d+iL                   (i≤d)
          d+dL+(i−d)P            (i≥d).

Each list has m entries. Its gaps are P or L, its first entry is 0 or d, and its last entry is N−1−d or N−1, respectively. Thus either list alone d-dominates the path. Write A,B for the s tips on u and v, respectively. Choose the following set of product centers:

* (a_i,u) for 0≤i≤d;
* (a_i,z) for d<i≤2d and every z∈A;
* (b_i,z) for 0≤i<d and every z∈B;
* (b_i,v) for d≤i≤2d.

The u and v hub-center path positions together are exactly 0,P,...,mP: indeed a_i=iP up to d and b_i=(i+1)P from d onwards. There are m+1 such centers, and exactly m−1 tip-bearing positions each with s centers. Cardinality is (m−1)s+m+1.

**Packing.** Distances in the strong product are maxima of the factor distances. Centers from the a-list at distinct positions are at path distance ≥P; the same holds within the b-list. At one tip-bearing position, distinct tips have Y-distance 2d=P. For centers from different lists, a hub and an opposite-group tip have Y-distance 2d, and opposite tips have Y-distance 3d. The only other cross-list pairs are u/v hub-center pairs, whose path positions are distinct multiples of P. Thus all distinct centers are at distance at least P=2d, and the set is a (2d−1)-packing.

**Domination.** For any y on a u-leg, choose an a_i within d of the desired path coordinate. If that entry is hub-bearing, u is within d of y; if tip-bearing, its tip on the same leg is within d of y. This also covers y=u. The b-list handles all v-legs and v. For y on the connector, both hubs are within d; the union of hub positions has endpoints 0,N−1 and consecutive gap P=2d, and therefore covers all path coordinates within d. Every product vertex is covered. This construction works for the whole interval d≤p≤2d−1.

## Exact lower bound for p=2d−1

Let S be any distance-d dominating (2d−1)-packing in X strong Y and let H count its centers having Y-coordinate a hub. For each of the 2s terminal leaves z, the path fiber X×{z} must be covered by at least m centers of S with Y-coordinate within d of z, since each such center covers at most L path vertices. Count incidences of centers with terminal fibers. A hub center is incident to s fibers; a nonhub center is incident to at most one. Hence

    2sm ≤ |S|+(s−1)H.

All hub centers have Y-distance at most d from each other, so their path coordinates are pairwise at least P apart. Since X is the interval [0,mP], there are at most m+1 of them. As s−1≥0, the incidence inequality gives

    |S| ≥ 2sm−(s−1)(m+1) = (m−1)s+m+1.

This matches the construction, proving the exact theorem. No asymptotic or computational assumption enters the proof.

## Reproduction and status

Run `python3 problems/tree-strong-product-packing-domination/sims/verify-path-double-spider-agent38.py`. The independent BFS-distance checker verifies all 96 pairs 1≤d≤12, 1≤s≤8, including 7,056 explicitly selected centers and 2,079,264 product vertices; also checks the terminal-incidence hypotheses and exact bound arithmetic. All passed locally on 2026-12-01. The proof, not finite tests, certifies all d,s.

The source's Problem 2 is open-ended, so this is not a new complete original-problem count. The repository's earlier [high-p double-spider theorem](high-p-double-spider-agent4.md) left strict finite-factor behavior for floor((3d−1)/2)<p<2d open; the present fixed-path construction resolves strictness and the unbounded additive gap in that full remaining range. Scoped external search on 2026-12-01 found the original paper's path×path and path×cycle multiplicativity, not this fixed-path×tree phase-switch theorem. Priority and independent mathematical review remain pending. A next goal is to determine whether the infimum of the finite-factor product ratio is zero at p=2d−1, or prove a positive sharp lower ratio.
