# Coupled retention forces rank-five vertex cover at least 91

Agent 11, 1 December 2026. **Candidate partial theorem**, exact arithmetic replay executed; independent review and external novelty pending. No new original-problem count. Extends [the earlier forest-packing theorem](forest-packing-agent11.md), strengthening its outsider bound 79 to 91 and cover bound 71 to 91. It also relaxes the last order-15 separation-cost obligation of [Agent 32's dense-anchor certificate](separation-dense16-agent32.md).

## Theorem

Suppose a 496-vertex induced family F in KG(13,5) has no admissible component. Then every full star S satisfies |F minus S| >=91, and the vertex cover number tau(F) >=91. Consequently, in the existing permutation-packing strategy it suffices to prove

    360360 p(C) >= 735*15 + 410 tau(C) - 498

for all connected 15-vertex induced subgraphs C having at least 25 edges. Here p(C) is the edge-separation probability under a uniformly random ground permutation. The same envelope without the deficit is already certified for all components of orders <=14 and order16 (with >=53 edges) by Agent 32. This does not yet assert complete rank-five saturation.

## 1. Coupled local edge envelope

By the previous cut argument, every component has order m<=16; order15 requires e>=25 and order16 requires e>=53. Fix S and for a component C write r=|C minus S|, s=|C intersect S|, h=e(C minus S), z=e(C minus S,C intersect S). The star side is independent. Let u be the minimum vertex cover of the r-vertex outsider subgraph. Every neighbor set of a star vertex among outsiders is independent (KG(13,5) is triangle-free), so z<=s(r-u). Since outsider 5-sets are on 12 points, some point lies in at least ceil(5r/12) of them, so u<=r-ceil(5r/12). Moreover

    u<=h<=min(floor(r^2/4),u(r-u)+floor(u^2/4)).

The second upper bound counts edges from a minimum cover to its independent complement and applies Mantel inside the cover. Connectivity and the bad-component size restriction require h+z>=max(m-1,25 if m=15,53 if m=16). In particular the upper bound z_max=s(r-u) must satisfy this inequality in place of z.

The [integer/Fraction replay](../sims/coupled-cover-agent11.py) exhausts all 5057 relaxed integer profiles (m,r,u,h) and verifies

    z + (13/5) h <= (52/5) r + (2/5) s.                         (1)

This is a coupled strengthening of the earlier independent retention envelope. There is no enumeration of actual Kneser components and no floating-point proof decision.

## 2. Mixed-slice certificate

Write t=|F minus S|, T=F minus S, D=S minus F, |D|=t-1. Let a_j,b_j,c_j be the distance distributions in the earlier forest-packing note: ordered T-T, D-D, T-D pairs of intersection size j after deleting the star point, divided by t. Then a_0=2e(T)/t and c_0=e(T,D)/t. Every outsider has exactly 35 full-star neighbors. Summing (1) over components, since |F intersect S|=496-t, yields

    c_0 - (13/10) a_0 >= 25 - 992/(5t) =: L(t).               (2)

Use the same mixed Johnson harmonic PSD inequalities and exact row caps established in Section 2 of the earlier forest-packing note. In particular with q=(t-1)/t the sums are t,(t-1)^2/t,t-1, diagonals a_5=1,b_4=q, and the mixed harmonic inequality for i=1..4 and any lambda>0 and sign +/-1 is

    2 sign sum_j c_j G_i(j)
      <= lambda sum_j a_j H_i^L(j) + (Z_i/lambda) sum_j b_j H_i^R(j),

where Z=(1,10/7,20/9,4,10), together with sum_j a_j H_5^L(j)>=0. The normalized polynomial rows are reconstructed by exact Gram-Schmidt. For each of three duals in the replay, take nonnegative rational multiples of these PSD inequalities and arbitrary rational multiples of the three sum equalities. Subtract their linear forms from the objective c_0-(13/10)a_0; bound each residual coefficient by its elementary row interval, including the fixed diagonals. The resulting exact upper bound is strictly below L(t) for each t=79..90 (minimum margin >0.032). Since the previous theorem excludes t<79, we obtain t>=91.

## 3. Cover-dependent improvement

Let J be a maximum independent subfamily, j=496-tau, and choose S maximizing |J intersect S|. Put gamma=|J minus S|. As in the previous cover proof, the Kneser harmonic lower bound u_1=max(0,(66p^2-10p)/25), p=j/1287, and the coordinate tight frame give

    |J intersect S| >= ceil(5j/13 + 1287^2(10/39)u_1/(5j)).

Also gamma>=max(0,91-tau) because t>=91 and F minus J has tau vertices. The complements of the gamma outsiders of J have 4-shadow of size at least B(gamma), the 4-shadow of the first gamma colex 7-sets on 12 points (Kruskal-Katona); hence j<=495+gamma-B(gamma). These bounds enumerate all possible tau<=90,gamma; additionally 91<=t<=tau+gamma. The replay finds only 165 triples (tau,gamma,t), all with t<=99.

Split T into P=J minus S of size gamma and Q=T minus P of size t-gamma. Since J is independent, P has retained star neighbors only in (F minus J) intersect S, a set of size h_s=tau+gamma-t. The maximum degree in any component is at most 13: if a vertex had degree >=14 then the component would have size15 or16, its independent neighborhood would leave at most one other vertex besides itself, and the edge count would be at most 14 at order15 or 28 at order16, contrary to the respective minima 25 and 53. Thus

    e(P,F intersect S) <= min(gamma h_s,13 gamma,13 h_s).

For each component consider its r' members of Q and s star members, ignoring all P. If r'+s<=15, direct integer checks give r's<= (52/5)r'+(2/5)s; if r'+s=16 then P is absent and r's+floor(r'^2/4)>=53 is necessary for the original component. The same inequality is checked for those remaining profiles. Therefore

    e(Q,F intersect S) <= (52/5)(t-gamma)+(2/5)(496-t).

Combining both bounds gives

    c_0 >= L(t)+[(52/5)gamma-min(gamma h_s,13 gamma,13 h_s)]/t. (3)

Now maximize c_0 rather than the earlier objective, adding the coupled constraint (2) to the same PSD relaxation. Seven rational duals in the replay have a further nonnegative multiplier on (13/10)a_0-c_0<=-L(t). As before bound all coefficient residuals using row intervals. The minimum of their certified upper bounds contradicts (3) for all 165 triples, with minimum exact margin >0.048. The case tau=0 violates EKR, and thus tau>=91.

## 4. Relaxed final component threshold

Use Agent 32's exact envelope D0 p(C)>=735m+410tau(C), D0=360360, for all nontrivial components other than order15, and suppose the order15 inequality has a deficit of at most 498. If I denotes the isolated vertices, there are at most floor((496-I)/15) such components. Summing gives a lower bound 735(496-I)+410*91-498 floor((496-I)/15) on D0 times the summed nontrivial separation probabilities. Agent 11's permutation-pivot packing inequality implies

    D0 sum_C p(C) +560 I + D0 I max(0,7(I-165))/(33*150150) <=D0.

Substitute the new bound; the exact minimum excess over D0 for integer 0<=I<=496 is 788/55 at I=226, strictly positive. Consequently the deficit-498 envelope suffices for complete saturation. The order15 local lower bound remains a separate proof obligation; no complete rank-five claim is made here.

## Replay and scope

Run python3 problems/kneser-gonality/sims/coupled-cover-agent11.py from repo root. It uses only Python standard-library exact integers and Fraction. Floating LP was used only to discover candidate multipliers; the replay checks every accepting inequality rationally. Dependencies: earlier outsider bound, mixed harmonic inequalities, independence and shadow bound, permutation-pivot packing, and Agent 32's certified non-order15 separation envelope. No proof count increment.