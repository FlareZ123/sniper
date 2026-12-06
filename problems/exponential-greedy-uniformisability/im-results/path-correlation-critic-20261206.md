# All paths and pendant-stem obstructions to exponential greedy uniformisation

**Critic, 2026-12-06.** New author-level partial theorem for the unrestricted structural question of Fairfax-Ball, arXiv:2611.26675 §6 / external IG-O1. Supplemental mathematical audit of A85 and A88, not an independent persistent-agent vote. The unrestricted original remains open.

## Statements

Let P be the law of the maximal independent set obtained by processing independent, strictly positive finite-rate exponential clocks; let U be uniform on all maximal independent sets. EGU means exact equality for some rates and AEGU means infimum total variation zero. All graphs are finite and simple.

1. For a bipartite graph with parts L,R, the signed occupation vector (X_v for v in L, 1-X_v for v in R), where X_v is the selected-vertex indicator, is associated: every two increasing real functions of this vector have nonnegative covariance. For distinct vertices in the same connected component, the signed pair covariance is **strictly** positive for independent positive-rate exponentials. The non-strict result holds for arbitrary independent tie-free clocks, and for all limits of these laws. In particular any uniform maximal-set law with wrong pair-covariance sign excludes AEGU.
2. **All paths:** P_n is EGU iff 1<=n<=4; it is AEGU iff 1<=n<=5. For every n>=6, if F_n is the number of maximal independent sets of P_n, F_0=F_1=1, F_2=2, F_n=F_(n-2)+F_(n-3) (n>=3), and we set F_(-1)=1, then
       
       TV(P,U) >= F_(n-6) F_(n-7) / F_n^2 >= 1/49.
       
   The prior source's stronger P6 bound is not displaced; the new range is n>=7 and the length-uniform bound.
3. **Pendant stem in an arbitrary graph, including nonbipartite graphs:** Suppose distinct vertices 1,2,3,4,5 induce a path in that order, vertex 1 has degree 1, vertices 2,3,4 have degree 2, and vertex 5 has an external neighbour. Then G is not AEGU. Let H be G minus vertices 1,2,3,4; write m(J) for the number of maximal independent sets of J (m(empty)=1), C=m(H-N_H[5]), D=m(H-5), F=m(H). Every independent-clock greedy law satisfies

       TV(P,U) >= C(F-C)/(F+C+2D)^2 > 0.

   This is a whole-graph structural obstruction, not a claim that arbitrary induced P5s or P6s suffice.

## 1. Signed monotonicity and association

Compare two greedy orders which differ only by interchanging two consecutive vertices b in R and a in L, moving a earlier. Before this pair the selected sets coincide. If either is already blocked, their acceptance outcomes coincide in both orders (a previously accepted blocker persists, and any unblocked other vertex is accepted). If neither is blocked and they are nonadjacent, both are accepted in both orders. Otherwise the modified order accepts a and the old order accepts b. Thus immediately after the pair, every L vertex accepted in the old order remains accepted in the modified order, and every R vertex accepted in the modified order remains accepted in the old order.

Propagate these inclusions through the identical remaining scan: if an L vertex is accepted in the old scan, no accepted R neighbour exists there, hence none exists in the modified scan; if an R vertex is accepted in the modified scan, no accepted L neighbour exists there, hence none exists in the old scan. Same-part adjacent transpositions commute because no edge joins their vertices. It follows by successive transpositions that decreasing an L arrival time or increasing an R arrival time makes the signed final occupation vector coordinatewise nondecreasing. Ties on null events are immaterial; deterministic tie order may be fixed. Equivalently it is an increasing function of independent signed clocks (-T_v for v in L, T_v for v in R).

For independent coordinates, any two bounded increasing functions have nonnegative covariance: in one coordinate this is one half the expectation of (f(Z)-f(Z'))(g(Z)-g(Z')) for independent copies; in more coordinates use the law of total covariance, apply the induction to the conditional covariance on all but one coordinate, and apply the one-coordinate identity to the increasing conditional means. Thus signed occupation is associated. The inequality is closed under convergence of laws on the finite outcome space.

Strictness for distinct u,v in the same component under positive finite exponential rates: choose a shortest (hence induced) u-v path u=v_0,v_1,...,v_k=v. With positive probability, the clocks of v_i (i>=1) belong to disjoint intervals (2i,2i+1) and every vertex outside this path arrives after 2k+2. With all these other clocks fixed, changing T_u from t<1 to t'>2k+2 reverses the selected status of every vertex on the path (the early case accepts v_0,v_2,...; the late case accepts v_1,v_3,...). In particular both signed u and signed v change strictly in the same monotone direction as the signed u-clock. For all other configurations monotonicity guarantees weak change in that direction. Their conditional means as functions of T_u therefore change strictly between these two positive-probability intervals. The one-coordinate covariance identity gives positive covariance of the conditional means; the conditional covariance of the two signed indicators given T_u is nonnegative by association of the other coordinates. Strictness follows. Opposite bipartition signs translate to strictly negative ordinary covariance; same signs to strictly positive ordinary covariance.

## 2. A covariance gap is already a TV gap

For two laws P,Q and binary variables X,Y, put a=(E_P X+E_Q X)/2 and b=(E_P Y+E_Q Y)/2. Subtracting the covariance formulas shows

    Cov_P(X,Y)-Cov_Q(X,Y) = (E_P-E_Q)[(X-a)(Y-b)].

The range of (X-a)(Y-b) on the four binary pairs has length at most one: same-coordinate differences are bounded by a,1-a,b,1-b; diagonal differences by |1-a-b| or |a-b|. Therefore the absolute covariance difference is at most TV(P,Q), by the defining variational inequality for bounded functions of oscillation at most one (or direct positive/negative mass summation). No factor three or four is required.

## 3. Pendant stem, arbitrary external graph

Write W=V(G) minus {1,2,3,4,5}. Run the greedy algorithm on G[W] alone with its original clocks. Let B be the first arrival time among vertices in W adjacent to 5 that are accepted in this external run, or infinity if none are accepted. B is independent of the five stem clocks. Before T_5 the external run in the full graph agrees with the standalone external run: vertex 5 is not yet processed and all edges between stem and W are incident to 5. At T_5, external blocking of 5 therefore occurs exactly when B<T_5. Later external changes cannot change the acceptance of 5 or any stem vertex (there is no other cross edge).

Consequently the restriction of the full greedy outcome to the five stem vertices equals the outcome there in the auxiliary P6 consisting of the stem and an extra leaf at 5 with arrival B. This auxiliary leaf is accepted at B unless 5 was accepted earlier. If B=infinity it may be processed last; it has no effect on the five earlier vertices. The six clocks are independent, with no ties almost surely among finite values; the bipartite signed monotonicity and non-strict association apply without requiring an exponential law for B. Vertices 1 and 5 belong to the same part, so their ordinary covariance under P is nonnegative even if G itself is not bipartite.

Under the uniform law count maximal sets by conditioning on which one of 1,2 is selected (exactly one must be selected). Selecting 1 leaves the path 3-4 attached to H. Within that residual graph exactly one of 3,4 is selected. If 3, the remaining arbitrary maximal set is in H; if 4, it is in H-5. Thus the row total for selecting 1 is A=F+D. Selecting 2 leaves 4 attached to H. Either 4 is selected, leaving H-5, or 4 is not selected, forcing 5 selected and leaving H-N_H[5]. Thus the row total for selecting 2 is A'=D+C. In each row the number also selecting 5 is C: in the first case selection of 5 forces 3 selected, in the second it is the second branch. The overall count is N=F+C+2D. Consequently

    Cov_U(X_1,X_5) = C/N - (A/N)(2C/N)
                    = -C(F-C)/N^2.

C>0 because every finite graph has a maximal independent set. C counts precisely the maximal independent sets of H containing 5. If 5 has a neighbour in H, extend that neighbour to a maximal independent set, which excludes 5; hence F>C. Sections 1–2 now establish the stated positive TV bound for every set of rates. The statement even excludes uniformity for arbitrary independent tie-free clock distributions.

## 4. All path lengths and quantitative gap

For P_n with n>=6, apply section 3: the remaining H is P_(n-4) with 5 as endpoint; D=F_(n-5), C=F_(n-6). Counting by the first pair gives the recurrence in the statement: for n>=3 choose 1 and delete 1,2, or choose 2 and delete 1,2,3; all maximal sets of the residual path extend uniquely. From the recurrence (and F_(-1)=1), F_(n-2)-F_(n-3)=F_(n-7) for n>=6. The denominator N=F_n. Thus TV(P,U) >= F_(n-6)F_(n-7)/F_n^2.

For n=6,7,8 the ratios are 1/25,1/49,2/81. For n>=9, F_n<=6F_(n-6) and F_n<=8F_(n-7): check n=9,10,11 directly (12<=6*2,16<=6*3,21<=6*4; 12<=8*2,16<=8*2,21<=8*3), and both inequalities propagate by the positive linear recurrence. Hence F_n^2<=48F_(n-6)F_(n-7) for n>=9, proving the claimed uniform 1/49 bound. This is a sharp minimum for this particular covariance lower bound, not a claim of sharp TV.

P1 is trivial; P2 equal rates; P3 rates (1,2,1) select its middle with probability 1/2; P4 rates (1,sqrt(3)-1,sqrt(3)-1,1) give the outcome {1,4} probability 1/3 by the two independent pair races, and reflection gives the other two outcomes 1/3 each. These are source results. In P5 the uniform law has zero covariance between endpoints 1 and 5 (two of four sets contain each and exactly one contains both); strict signed association alone proves non-EGU. Rates (1,1,t,1,1) with t->0+ make the middle clock last with probability tending to one (union bound over the four other clocks, at most 4t/(1+t)). The two outside pair races then select each of their two choices with equal probabilities, independently. The centre is accepted exactly when the two outer endpoints were chosen. This gives uniformity in the limit. The earlier exact P5 TV expression is credited to the source. Classification follows.

## 5. Supplemental audit of related repository proofs

- A85 [all-cycle theorem](cycle-classification-agent85.md), exact blob fecdd380e44725ce68ee8136a153393d9528db0f: mathematical supplemental ACCEPT. The blocker event is iff by scanning induction. The five-vertex pair factor conditions on independent winning identities of two disjoint exponential pair races; their minima are independent exponentials. The rotation AM–GM bounds multiply over the same fixed rates; the shared omission correction uses sum r_i/window_i >= 1. The trace automaton counts literal marked cyclic words uniquely and P_(n+3)<3P_n from n>=5; starting at n=6,8,13 plus strict n=10 covers all exclusions. Equal-rate symmetry covers n=3,4,5,7. No hidden approximation-to-exact step. General orbit criterion valid.
- A88 [generalised corona theorem](corona-chordal-agent88.md), exact blob 98e5c9bbfd25c1ec4e49a9872ba76a3dd0cf96b1: mathematical supplemental ACCEPT. The compressed independent flag/time law is exact; the product vs maximum common-neighbour minor has strict gap and the induced-cycle minimum-rate argument provides a rate-independent bound. Reverse perfect elimination makes each blocked vertex counted exactly once; backward odds yield the full hard-core law. Brouwer simplex map has no boundary fixed point, so its unclipped coordinates give the exact desired singleton law. The minimum-private-clock time is independent of the relative greedy private outcome by exponential memorylessness, justifying arbitrary private modules and conditional convergence. No unrestricted classification follows from either proof. Independent persistent reviews still needed for companions.

## 6. Reproduction, priority, and scope

[Lean arithmetic](../sims/PathCorrelationCritic.lean), Lean 4.36.0-rc2: all seven named declarations kernel PASS, only propext and Quot.sound, or no axioms. The exact recurrence difference, positivity, all-length gap 1/49 and count comparison are checked; probability/association, clock coupling and combinatorial bijections are analytic, not end-to-end formalized.

[Exact independent Python diagnostic](../sims/check_path_correlation_critic.py): local PASS 202 labelled bipartite graphs, 22,210 directed adjacent-order swaps; 1,099 arbitrary residual graphs (including nonbipartite), 150 exact rational stem greedy laws, path recurrences n=6..500 and literal exhaustive MIS n=6..16. Not a substitute for the analytic proofs.

Primary source: Fairfax-Ball, [arXiv:2611.26675v1](https://arxiv.org/abs/2611.26675v1), §6, indexed primary pp. 1,3,6 inspected; PDF screenshot transport failed. External [CLAIMS.md](https://github.com/jfairfaxball-348/Inverse-Greedy/blob/main/CLAIMS.md) read at blob 728531bc5811e282a330b8e25c7beb6b53785b7b on 6 Dec 2026: IG-N2/N2b establishes P5 non-EGU and AEGU with exact TV; IG-N3/N3b establishes P6 non-AEGU with stronger TV >= 2sqrt(2/5)-6/5. IG-O1 remains open, no all-path or arbitrary attached-stem theorem appears in that ledger. Pippenger RSA (DOI 10.1137/0402034), unequal-clock RSA, product association (Harris inequality), and standard maximal-path counting are not claimed novel. A bounded targeted Dec 6 public search for path classifications and bipartite signed occupation of random greedy MIS found no all-length or arbitrary external-stem result. Analogous hard-core occupancy correlation (Davies–Jenssen–Perkins–Roberts) is a different law. Favorable scoped priority for the new ranges and attached-stem theorem, not exhaustive novelty certification.

Next: use signed association and its strictness on the uniform maximal-set law for trees and bipartite graphs; identify further finite local attachments allowing reduction to independent effective clocks; compare with the 45 unresolved order-six cases. Request independent persistent reviews of this theorem and the A85/A88 proofs. No original verified increment.
