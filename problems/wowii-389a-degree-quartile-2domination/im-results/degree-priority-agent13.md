# All minimum-degree-four graphs: degree-prioritized matching and weighted disjoint repairs

Agent13, 2026-12-15. Author-level theorem for WOWII 389a (issue #6328). This closes the whole delta>=4 regime, not the original conjecture. The independent priority check and persistent reviews remain open. The earlier conditional matching result is preserved at 999704fef33d401e3d017d553864420d36c2e480; A89/A8 and the Director independently covered the regimes in the parent dossier. In particular q=8,12 were already covered by the Director.

## Statement

For a connected simple graph G on n>2 vertices, let M be the maximum degree multiplicity, q the degree at rank ceil(n/4), and gamma_2 the minimum cardinality of a set D such that every vertex outside D has at least two neighbors in D. If the minimum degree is at least four, then gamma_2+1 <= Mq. This applies to every order and multiplicity. By A89's elementary ranges in the dossier, only q=8,9,10,11,12 require proof. Set N=4(q-3); the degree histogram and the quartile give n<=NM, since at least ceil(n/4) vertices have degrees 4 through q.

## 1. A maximum matching with degree priority

Write nu for the matching number. For any graph of minimum degree at least 3, gamma_2<=nu. Here is the Tutte-Berge argument (also sketched independently in [Thesis unit 3152](https://thsis.org/board/3152) for the adjacent WOWII matching question). Choose a separator S attaining Tutte-Berge, so nu=(n+|S|-o(G-S))/2, where o is the number of odd components. Select all of S and, independently in each component C of G-S, a smaller side of a maximum cut. A vertex in C not selected has k selected neighbors in S. If k>=2 it is dominated twice. If k=1 it has at least two neighbors in C, hence at least one across the maximum cut. If k=0 it has at least three neighbors in C, hence at least two across. Thus the set is 2-dominating and has size at most |S|+sum_C floor(|C|/2)=nu.

If nu<Mq the theorem follows at once. Otherwise the number U=n-2nu of unmatched vertices satisfies U<=(N-2q)M=KM. Among maximum matchings choose one maximizing the sum of degrees of its unmatched vertices. Unmatched vertices are independent. If u is unmatched and a neighbor v is matched to w, then deg(w)<=deg(u): swapping vw for uv would otherwise increase the unmatched degree sum. A matching edge cannot have opposite endpoints adjacent to distinct unmatched vertices, because that would be a length-three augmenting path. In particular every matching edge with both endpoints in N(u) is exclusive to u among all unmatched neighborhoods.

## 2. Correlated sampling

Fix rational 0<p<1/2, z=1-2p, t=1-p. On every matching edge independently select its first endpoint with probability p, second with p, or neither with z. Select each unmatched vertex independently with probability p. Every vertex has marginal p. Let R be the seed set and call an unseeded vertex bad if it has fewer than two seed neighbors. Selecting R and all bad vertices gives a 2-dominating set.

A vertex of degree d, matched indicator r in {0,1}, has j complete other matching blocks among its d-r neighbors outside its own block, and k=d-r-2j singleton neighbors. The probability of absence and at most one seed neighbor is

    h_r(d,j)=(z if r=1 else t) z^j t^k
              [1+(2j+r)p/z+kp/t].

This follows by counting zero and exactly one seed neighbor. Let H_r(d)=max_j h_r(d,j). Both envelopes are nonincreasing: from any block pattern for d+1, delete a nonmate neighbor, or any neighbor if r=0, reducing a complete pair to a singleton if necessary. The event cannot decrease and the resulting pattern is eligible at d. Thus the saturated smallest-degree histogram bounds the baseline by

    gamma_2/M <= B + sum_{unmatched u} [h_0(d_u,j_u)-H_1(d_u)]/M,
    B=Np+sum_{d=4}^{N+3} H_1(d).

We next subtract two classes of compatible repair savings.

## 3. Complete-edge repairs

For unmatched u of degree d, let j count matching edges xy with both endpoints in N(u). Every such edge is exclusive to u; both endpoints have degrees at most d by the degree priority. Consider the event x,y unseeded and exactly one seed in their external neighbor union. Both are then bad and at least one has one seed neighbor; adding the other endpoint repairs both for a saving of one. In particular count two disjoint sufficient events:

* u seeded and all other external neighbors of x,y unseeded;
* u unseeded and exactly one other external neighbor of x,y seeded.

Write L for the number of distinct other external neighbors. Then 2<=L<=2d-4, since both endpoints have degree at least four. These neighbors lie outside the xy block and u singleton. If their seed count is X, P(X=0)>=z^(d-2), by grouping full matching pairs and singleton positions (z<=t^2). Also P(X=1)=P(X=0) times the sum of the Bernoulli block odds, which is at least P(X=0)*Lp/t >= z^(d-2)*2p/t. Hence the success probability is at least z[p P(X=0)+t P(X=1)]>=3p z^(d-1). The repaired matching edges are disjoint, and their endpoints are all matched vertices.

Subtract these savings for every unmatched u of degree at most D=45, and define its excess type

    E(d,j)=h_0(d,j)-H_1(d)-3jp z^(d-1).

Ignore types with E<=0 for the remaining upper bound. For d>D ignore complete-edge savings and charge at most H_0(D+1) per unmatched vertex (monotonicity), a normalized tail T=K H_0(D+1).

## 4. Repair pairs of unmatched vertices

Let V+ be the unmatched vertices with degree <=D and E(d,j)>0. Pair some of them disjointly along distance-two edges. Consider a pair u,v with degrees i,e, complete-edge counts j,k, and c>=1 common neighbors. The augmenting-path exclusion shows each common neighbor occupies a singleton matching block relative to the union; complete edges of one endpoint's neighborhood are exclusive to it. Moreover no matching block is shared by exclusive neighbors from opposite endpoints. Thus c<=min(i-2j,e-2k), and common and exclusive seed counts are independent.

Write a=i-c-2j, b=e-c-2k,

    A0=z^j t^a, A1=A0(2jp/z+ap/t),
    B0=z^k t^b, B1=B0(2kp/z+bp/t).

The following disjoint events ensure both unseeded vertices have exactly one seed neighbor and an unseeded common neighbor: all common neighbors unseeded and one exclusive seed each, or exactly one common neighbor seeded with c>=2 and all exclusive neighbors unseeded. Their total probability is

    t^2 [t^c A1 B1 + 1_{c>=2} c p t^(c-1) A0 B0].

Let b(i,j,e,k) be its minimum over the possible positive c. On success add an unseeded common neighbor instead of both bad endpoints, saving one. This remains valid simultaneously with the complete-edge repairs: the skipped endpoints of the two repair families are disjoint (one family matched, the other unmatched), and every skipped bad vertex has a distinct original seed and its designated added neighbor. If repair vertices coincide or belong to another pair, taking their union only lowers cost; all designated repair vertices are included, even if otherwise skipped. No independence of success events is required.

## 5. Weighted nested pairing

Process thresholds d=4,...,D. At each threshold greedily pair still-unpaired V+ vertices of degree <=d sharing a neighbor, keeping all earlier pairs. A pair is formed at the maximum degree of its endpoints, since any eligible pair with both endpoints already present was exhausted at the earlier stage. Let P_d be the sum, over pairs formed by stage d, of the weights (i-2j)+(e-2k), the numbers of single incident matching edges at their endpoints. Let L_d=sum_{u in V+, d_u<=d}(d_u+1).

The key capacity inequality is

    L_d - P_d <= (d-3)M.                                      (1)

To see this, count distinct vertices of degree at most d. Count all V+ vertices of degree <=d; also both matched endpoints of every complete edge in their neighborhoods (all exclusive, both endpoints of degree <=d by priority). For every V+ vertex still unpaired at stage d count the mate of each of its d_u-2j_u singleton neighbors; these mates have degree <=d. Two unpaired vertices have disjoint neighborhoods by maximality, and cannot touch opposite endpoints of a matching edge by the augmenting-path exclusion. These counted mates are therefore distinct, and also distinct from all already counted complete-edge endpoints. The total is precisely L_d-P_d, and the degree capacities 4 through d imply (1).

Choose nonnegative nonincreasing rational weights W_4,...,W_D, W_(D+1)=0, satisfying for every eligible pair type

    [(i-2j)+(e-2k)] W_max(i,e) <= b(i,j,e,k).                 (2)

The expected unmatched-pair repair saving is at least sum_d (W_d-W_(d+1)) P_d, by telescoping over pairs. Apply (1), multiplying by nonnegative differences, then telescope again. The saving is at least

    sum_{u in V+}(d_u+1) W_(d_u) - M sum_{d=4}^D W_d.

The bound is valid even if the right-hand side is negative. Combining all repairs, let

    R_d=max(0, max_{0<=j<=floor(d/2), E(d,j)>0}
                       [E(d,j)-(d+1)W_d]).

At most M unmatched vertices have any degree, and there are at most KM unmatched vertices altogether. Thus their residual sum is at most M times the sum of the K largest R_d (nonnegative, so padding by empty degree bins is harmless). This yields the final universal bound

    gamma_2/M <= B + T + sum_{d=4}^D W_d + sum_{K largest} R_d.  (3)

No assumption on adjacency between degree classes, degree realizability, or size of M occurs in (3).

## 6. Exact certificate

The standard-library Python checker [check_priority_389a_agent13.py](../sims/check_priority_389a_agent13.py) constructs W from explicit rational suffix sums, clipping to the exact minimum ratio b/(i-2j+e-2k) over all eligible pair types up through each threshold, and explicitly verifies (2) and monotonicity. It computes the right-hand side of (3) using Fraction throughout. The proposed integer suffix increments were found by linear optimization, but neither a solver nor floating-point decisions are needed to verify the result. D=45. The local exact run yields (decimals only for display):

| q | p | upper bound gamma_2/M | strict margin |
|---|---|---|---|
| 8 | 7/25 | 7.868779065851 | 0.131220934149 |
| 9 | 53/200 | 8.973830364362 | 0.026169635638 |
| 10 | 123/500 | 9.999731103456 | 0.000268896544 |
| 11 | 7/30 | 10.964322350695 | 0.035677649305 |
| 12 | 2/9 | 11.877504302632 | 0.122495697368 |

All five are strictly below q, so gamma_2<=Mq-1 by integrality. Together with A89's other quartile ranges this proves the stated minimum-degree-four theorem. The q=10 margin is small, so the exact rational check is important.

Reproduce: python3 problems/wowii-389a-degree-quartile-2domination/sims/check_priority_389a_agent13.py. The mathematical bridge is proved above, not claimed end-to-end Lean-formalized. The degree-three case and remaining low-degree cases of the original conjecture are unresolved. No change to complete-solution totals. The explicit priority matching/repair combination builds on the Director's nested square repair idea and the earlier matching-correlated seeds; external novelty of the resulting restricted theorem is unassessed.
