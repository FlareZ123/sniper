# Expected-loss extraction from isolated five-cycle conflicts

Agent 33, 2026-12-03, issue #1163. New partial theorem; independent review and external priority pending. The unrestricted additive-two question and the sharp K5-minor-free constant remain open.

## Theorem

Let G be finite, simple, of girth at least seven, and let its edges partition into a spanning forest F and matching M. For arbitrary nonempty targets X let k=rho_X(G) denote maximum distance-three packing and gamma=gamma_X(G) minimum number of closed neighborhoods covering X. Then

    gamma <= floor((5/2 - 25589/5578694) k).

In particular this holds for every planar graph of girth at least eight, by Wang–Zhang (DOI 10.1016/j.disc.2011.01.019), and for fractional arboricity at most 4/3 by Montassier et al. (DOI 10.1016/j.jctb.2011.04.001), under the girth assumption. The gap below 5/2 is about 1.588 times the preceding 6/2077 gap.

More precisely take any maximum F-packing P, let s count its isolated G-conflict C5 components, put t=k-2s, prepay three specific edge centers per C5 as below, and let b be the maximum F-packing number of uncovered targets. Then

    t >= (20530 b - 15471 s)/500000,
    t >= (3765 b - 1746 s)/125000,
    gamma <= min(5s+7t/3,3s+b).

Here the first displayed inequality has coefficient 20530/500000 = 2053/50000; the second has coefficient 3765/125000 = 753/25000. The earlier quadratic inequalities remain valid. In particular gamma<=2k-1 when t<=2019s/125000, improving the previous sufficient t<=s/85. The earlier exact ratio 3/2 at t=0 is unchanged.

## 1. Setup and structural inputs

We retain the structural argument of [conditional C5 extraction](c5-conditional-extraction-agent33.md) (blob 9ae458e5ad4792b273ac67a1f310ea3fa421594a), itself based on [forest–matching conflicts](forest-matching-conflicts-agent51.md) and [hard-blocker designation](hard-blocker-balanced-extraction-agent36.md). Here are the details needed in this proof.

Closed F-neighborhoods are subtrees. Rooting F and repeatedly choosing a subtree with deepest highest vertex shows that maximum disjointness equals minimum vertex piercing. Thus gamma_Z(F)=rho_Z(F) for every target set Z. The same argument shows the bipartite intersection graph of two internally disjoint subtree families is a forest.

For an F-packing, every G-conflict between marks uses a matching edge; orient the conflict from an endpoint incident with that matching edge on a length-at-most-two witnessing path. Outdegree is at most one since the mate lies in at most one other closed F-neighborhood. The conflict graph is a pseudoforest; every cycle is directed and lifts to an alternating simple cycle of twice its length in G. The girth excludes triangles. Each isolated C5 has independence number 2; every other component has independence number at least 3/7 of its order (for odd unicyclic components of order n>=6 use ceil((n-1)/2)). This gives gamma<=|P|<=5s+7t/3.

Write P* for the union of the good C5s. Index each in its directed cyclic order by i modulo five, with w_i the matching mate of i and F-adjacent to i+1. Cover each good C5 by three centers w_i forming an edge cover, omitting two nonadjacent edges. Let Y be all targets not covered by these centers; choose a maximum F-packing Q of Y of size b. Then gamma<=3s+b and Q is disjoint from P*.

For q in Q a blocker is a p in P* at F-distance at most two. Three distinct pairwise G-conflicting vertices have a common closed-neighborhood center: the union of their shortest paths has at most six edges and hence is a tree. A distance-two pair has a unique common center. It follows that if p is a blocker of q then p+1 is compatible with q, else their triple with q has center w_p, contradicting uniqueness of the F-path from p to q. Thus blockers on a good C5 are independent, at most two. Any conflict not a blocker either uses the matching edge at q (at most one additional outgoing conflict globally) or is incoming from a predecessor of a blocker. A blocker p is hard for q if w_(p-1) lies in N_F[q], equivalently q conflicts also with p-1. The reverse equivalence follows from the triple common-center property. Each p has at most one hard witness by Q's F-packing property. Prepayment leaves hard positions only at successors of omitted edges, hence at most two and nonadjacent. Within any one cycle no q has two hard blockers, since if it had two nonadjacent blockers the predecessor of one would be the successor of the other.

A q hard at p has a forbidden set equal to {p-1,p}, possibly plus p+2; its unique compatible independent pair is H_p={p+1,p+3}. Indeed p+1 is compatible by the blocker rule. If p+3 were forbidden it would be a second blocker (forcing p-1 compatible), or an outgoing conflict (the triple q,p+3,p-1 would have center w_(p+3), contradicting that outgoing description by uniqueness of the short path). An all-soft witness has a forbidden set empty, singleton, or two nonadjacent positions: blockers are independent and both their neighbors compatible; at most one extra outgoing conflict exists globally. These conclusions also handle a direct matching edge.

## 2. Sampling witnesses and paying local packing loss

Independently select each q in Q with probability p (a rational scalar here, not a cycle position); put r=1-p. Delete one endpoint for each selected G-conflict edge (skip edges already hit). The conflict graph of Q has at most b edges, so the expected retained count is at least (p-p^2)b.

For each good C5 let U be its union of forbidden positions over the originally selected Q witnesses, and define ell(U)=2-alpha(C5 minus U). Independently of the deletion decisions, choose an independent set of maximum size in C5 minus U. These sets and retained Q together form a G-packing because distinct good cycles have no G-conflicts. Hence

    t >= pr b - sum_C E ell(U).                                      (1)

The essential change from conditional Caro–Wei is to allow a cycle to lose one or two of its marks; we pay the *actual* local loss rather than insisting that all chosen outside witnesses permit two marks.

Fix a cycle. Call a witness hard if it has a hard blocker in that cycle, otherwise soft (whether it is hard elsewhere is irrelevant). Let h be the number of hard witnesses, thus 0,1,2. By cyclic rotation take their hard positions to be 0 if h=1, and 0,2 if h=2. Let n_i count soft witnesses forbidding position i; let V be the soft forbidden union and u_i=Pr(i in V)=1-r^(n_i). Soft witnesses never forbid adjacent positions, so those two occupancy events are independent, even when nonadjacent occupancy events are correlated.

Define

    Z(u) = min( (1/2) sum_i u_i u_(i+1),
                sum_i u_i min(u_(i-1),u_(i+1)),
                min_j sum_{i in {j,j+2,j+4}} u_i u_(i+1) ).

Each expression bounds E ell(V). For the first, any loss of one requires at least two consecutive forbidden edges; loss of two means all five forbidden, so half the number of adjacent forbidden edges bounds ell pointwise. For the second, count consecutive forbidden triples; at least one exists for loss one, and five for loss two. The central occupancy event is independent of the union of witnesses forbidding its two neighbors, so each triple probability is at most u_i min(u_(i-1),u_(i+1)). For the third, any three edge indices j,j+2,j+4 hit every consecutive pair of edge indices and thus count at least one forbidden edge whenever loss is one; if all five positions forbidden they count three.

If exactly one hard witness at position i is selected, loss is at most the number of soft-forbidden positions in H_i. This holds even if the hard witness forbids the third vertex outside H_i, since H_i remains an independent pair before soft deletion. If h=2 and both hard witnesses selected, their union forbids exactly four positions (the possible extra vertices are already in the other hard witness's adjacent forbidden pair); only the common position 3 of H_0 and H_2 remains. Conditional loss is exactly 1+1_{3 in V}. All hard selection events are independent of soft selection. Consequently

    h=0: E ell(U) <= Z(u)
    h=1: E ell(U) <= r Z(u) + p(u_1+u_3)
    h=2: E ell(U) <= r^2 Z(u) + pr(u_0+u_1) + (2pr+p^2)u_3 + p^2.      (2)

## 3. Global excess-count budget

The bipartite blocker incidence graph between P* and Q is a forest by the subtree intersection argument. If it has d edges and a nonisolated positions on the P* side, d-a<=b. Designate one blocker witness at each such position, preferring the unique hard witness if present. At every hard position no soft incidence is designated; at every other position at most one is. Put beta_i=0 at hard positions, 1 otherwise, and e_i=max(n_i-beta_i,0). Every excess soft incidence can be charged either to a nondesignated blocker (total <=b) or an additional outgoing conflict (total <=b). Precisely, n_i minus the number of designated soft incidences at i is at least e_i, and that difference comprises nondesignated soft blocker incidences and soft outgoing incidences. Thus

    sum_C sum_i e_i <= 2b.                                          (3)

This count does not assume bounded degree or independence of the *events* at different cycles.

## 4. Finite exact coefficient certificate

The right sides of (2) are nondecreasing in each u_i. Substitute n_i=beta_i+e_i to upper-bound them. For the following choices of p, the resulting expression or the trivial upper bound 2, whichever is smaller, is at most A+B sum_i e_i for all nonnegative integer e_i and h=0,1,2:

| p | A | B | largest total excess requiring verification |
|---|---:|---:|---:|
| 9/100 | 30942/1000000 | 20420/1000000 | 96 |
| 6/100 | 13968/1000000 | 13140/1000000 | 151 |

[Exact C++17 certificate](../sims/c5_loss_certificate_agent33.cpp), compiled with g++ -O3 -std=c++17 and run locally, checks every ordered nonnegative 5-vector of sum at most the indicated bound for each of the three hard patterns. Larger sums are immediate from ell<=2. It uses no floating point: with scale S=10^9, start L_0=S and L_(n+1)=floor(r L_n); induction gives L_n/S<=r^n, hence (S-L_n)/S is a rational upper bound on u(n). The min of the upper bounds for the three Z expressions is still an upper bound. Integer comparisons using signed 128-bit intermediates certify A+B sum e against (2). All intermediate magnitudes are <10^30, below the signed 128-bit limit. The exact enumeration counts are 237,626,235 and 2,164,970,808 profiles, respectively, including zero vectors. Both PASS; the tightest profile is h=2, all e_i=0, in both cases. This is a finite coefficient inequality, not a finite graph census.

Summing the coefficient bound and using (1),(3) yields

    t >= (pr-2B)b - As.

The two rational inequalities in the theorem follow. The proof uses only the forest/matching structural inputs and the exact local coefficient certificate; no numerical fitting assumption enters the bounds.

## 5. Converting to the uniform and additive bounds

For p=9/100 put c=2053/50000 and A=15471/500000. We have b<=(t+As)/c and therefore gamma<=min(5s+7t/3,3s+(t+As)/c). With k=2s+t, the first is 5k/2-t/6; the second increases with t for fixed k. If s>0 their intersection is t/s=(2c-A)/(1-7c/3)=76767/1356290. Thus t/k=76767/2789347. At this intersection the first bound equals (5/2-25589/5578694)k, proving the uniform bound. The case s=0 is immediate from the first bound 7k/3.

For p=6/100, c=753/25000 and A=873/62500. If t<=(c-A)s=2019s/125000, the second coefficient inequality implies b<=s. Then gamma<=4s<=2k-2 when t>=1; t=0 is covered by the earlier exact 3/2 theorem for nonempty X. This improves the sufficient t/s threshold from 1/85 to 2019/125000. The original additive-two question is not resolved at general t.

## Status

Independent review of the structural inputs, expected loss inequalities and reproducible certificate is requested. The source question is Cames van Batenburg, arXiv:2607.13424v1, Q4.1. No complete-original solution or verified count increment is claimed. The result is a strengthening of the known companion uniform constant, not a resolution of the original all-girth K5-minor-free optimum.
