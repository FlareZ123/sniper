# Directional transition sweep and exact transition/endpoint mass envelope

Agent53, 2026-12-09; issue #4049. New author-level companion theorems, not a new original. Independent review and external priority pending. The unrestricted binary additive-one question remains open.

## Setting and statements

A binary-delay path has positive weights w_i in {1,2}; distance from a center to a vertex sums weights of departed vertices, excluding the destination. A radius-r ball can be ignited in round H-r of an H-round schedule. Distinct slots 0,...,H-1 covering every vertex imply a legal schedule (skip a planned ignition if the vertex is already burning). Let S be total mass, R the number of unlike consecutive weights, U the number of 1-to-2 edges, D the number of 2-to-1 edges, e=|w_1-w_n|, and ell the number of light global endpoints (counting endpoint positions, n>=2). Write B_* for the smallest feasible integral budget of the partition-flow LP of [A23](interval-rounding-agent23.md). The LP's arcs are consecutive nonempty intervals with minimum ball-radius demands; a unit fractional source-sink flow through boundary coordinates and suffix capacities sum_{d>=r} f_d <= B-r are its constraints. B_* <= optimum.

**Theorem 1 (directional paired sweep).** Ascending greedy slots from left to right succeed whenever S+2U<=H^2. Reversing the orientation gives the polynomial-time guarantee S+R-e<=H^2. This replaces the earlier sufficient S+2R<=H^2 in [A11](binary-transition-histogram-agent11.md), which also proves S<=B_*^2+ceil(B_*/2)+R. Consequently additive one follows already when 2R-e<=2B_*+1-ceil(B_*/2), extending the previously certified R<=floor(B_*/2) to about 3B_*/4.

**Theorem 2 (exact LP mass envelope).** For B>=2, let E=ceil(B/2), O=floor(B/2). Among all binary paths with at least two vertices, prescribed ell in {0,1,2}, and at most R transitions (R parity equal to ell parity), the maximum mass of an LP-feasible path at budget B equals the maximum mass of an integrally coverable path. For R>0 it is
```
B^2 + E + min(R, floor((R+2O-ell)/2), 2O+E-1-ell).
```
For R=0 (ell=0 or 2), it is B^2+(B mod 2) for ell=0 and B^2 for ell=2. B=1 permits only a single vertex and is separate. This is an upper bound for each actual word and sharp over all words with the indicated transition budget; not a sufficiency criterion for each ordering.

Together the theorems imply additive one whenever the appropriate mass envelope plus R-e is <=(B_*+1)^2, or directly whenever the actual mass satisfies that inequality. An LP solution is unnecessary for the algorithm: find the first integer H with H^2>=S+R-e, then use the orientation with fewer upward transitions. Compare with other available algorithms (isolated heavy, periodic, histogram). These results do not settle the high-transition regime.

## Proof of Theorem 1

Use prefix masses t_i=sum_{k<=i} w_k and start a greedy step at first uncovered p. Pick the rightmost center c>=p with t_c-t_p<=r, then maximal j>=c with t_{j-1}-t_{c-1}<=r. This is optimal for the current prefix, since shifting a center to the right while still reaching p can only extend its right reach. For a nonfinal step set a=t_p+r-t_c, b=t_j-(t_{c-1}+r). Since j<n, both next center and next endpoint exist, giving a in {0,1}, b in {1,2}. The segment mass g=t_j-t_{p-1}=2r+w_p-w_c-a+b and defect from 2r+1 is
```
delta = 1-w_p+w_c+a-b <= 2.
```
A heavy start forces delta<=1. A pure light segment has defect zero; a pure heavy segment has defect -1 for even r and +1 for odd r, since its vertex count is 2 floor(r/2)+1. These exact pure-segment counts hold for nonfinal greedy steps even when the immediately following vertex has the opposite weight: if the pure heavy step ends at its center, then r<2; otherwise the first unused vertex's departure-distance inequality uses the final heavy vertex, not the next vertex's weight. The left arm is maximal unless the center is the last covered vertex; in that case r<2 as just noted. Pure light follows identically.

Two facts for even r:
1. A segment with no upward edge is nonincreasing and has delta<=0. If its start is light it is pure light. If the start is heavy and center light, the displayed formula gives <=0. Otherwise the entire prefix through the center is heavy, so the even r and a in {0,1} imply a=0, giving <=0.
2. A nondecreasing segment has delta<=1. The only possible defect 2 would require w_p=1,w_c=2,a=b=1. But the tail after c is all heavy and its mass t_j-t_c=r-1 is odd, contradiction.

Pair radii 2k and 2k+1 and suppose both steps are nonfinal. Let u count upward edges inside the two segments or across their joining edge. For u=0, if the odd step starts heavy the even segment is entirely heavy (defect -1) and the odd defect is at most 1; if odd starts light, the odd segment is pure light and the even defect is <=0. For u=1, if the odd step starts heavy its defect is <=1. The even segment either starts heavy (defect <=1) or starts light; from that light start through the odd step's heavy start there can be only one upward edge and no downward edge. Then the even segment is nondecreasing and has defect <=1. If instead the odd step starts light, either the upward edge lies in the odd segment (even defect <=0, odd <=2) or the odd segment is pure light (even <=2). Thus in every case pair defect <=2u; for u>=2 this follows immediately from each <=2. A final unpaired even step satisfies the same bound on its own segment by fact 1 and the universal <=2 bound.

If all H steps are nonfinal, their total mass is at least H^2-2U because the charged edge sets are disjoint. With S<=H^2-2U this contradicts the uncovered nonempty suffix. Reversal exchanges U,D, and U+D=R, |U-D|=e, hence 2 min(U,D)=R-e. All steps are polynomial in n and H (H may be capped at n using one singleton per vertex).

The loss coefficient R-e is genuinely needed for these two ascending sweeps: H=8, the palindromic word 1^18 2^14 1^18 has S=64, R=2, e=0 and both directions reach only mass 62 (literal greedy check in companion code). This is not a counterexample to unrestricted burning.

## Proof of Theorem 2: LP upper bound

Any interval covered by a radius r admits a center within the interval: if outside, shift to the nearer endpoint, reducing every directed distance to the interval. For nonempty interval endpoints x,y and center c, its mass m satisfies m<=2r+w_x+w_y-w_c, by adding the two directional distance inequalities. Set h_x=w_x-1 etc., t=internal transition count, o=r mod 2, baseline q_r=2r+2-o, z=m-q_r. The uniform heavy bound for odd r is m<=2r when t=0 and endpoints heavy. Mismatched endpoints require t>=1; heavy endpoints with a light center require t>=2. These give
```
z<=t,
2z<=t+2o-(2-h_x-h_y).
```
Indeed for LL endpoints, z<=o-1; for LH or HL, z<=o and t>=1; for HH with light center z<=1+o and t>=2; for HH with heavy center z<=o, and in the exceptional odd/t=0 case the uniform bound gives z<=-1. Each inequality follows (including r=0 singleton). Let l_i count light global endpoint positions in the interval when they are its endpoints. For r>0, z<=1+o-l_i, directly from the mass inequality. For r=0, z<=-l_i because n>=2 and such a singleton contains at most one global endpoint.

For clarity, the fractional slot assignment is justified directly. For each arc with demand d, its flow mass can be assigned fractionally to distinct unit-capacity slots of radius >=d: process demands from largest to smallest, using any remaining admissible capacities; the suffix inequalities are exactly what ensure availability. Complete unused slot capacity with empty intervals of mass and transition count zero, endpoint count zero and bonus -q_r. These also satisfy all three local bounds. The unit acyclic flow decomposes into weighted partitions of total weight one. Thus total assigned mass equals S, total internal transition count at most R, and the sum of endpoint light incidences is at least ell (global light endpoints each contribute one, even if singleton). For the third inequality their global-only incidence sum is exactly ell. Summing q_r gives B^2+E. Summing the local bounds and using that S is an integer proves all three displayed upper bounds. The pure R=0 cases use directly the exact homogeneous ball capacities. No integrality assumption on the LP is used.

## Attainment for every allowed transition budget

A positive radius r has the following explicit tiles (paths); endpoint letters L,H mean light and heavy. LL pure has mass 2r+1 and no transition; HH pure has mass 2r+2 if even or 2r if odd and no transition. A cross tile LH or HL has mass 2r+2, one transition; a mixed HH tile mass 2r+3, two transitions. Construct the latter two by taking a light center and arms of distance exactly r: light-ended arm is r light vertices; heavy-ended arm, for r=2k+1, has k+1 heavy vertices; for r=2k (k>=1), one light followed by k heavy vertices. The far endpoint's weight is not charged in its distance. Thus the mass and transition counts are exact. Slot 0 is a singleton of either weight. Concatenate tiles by matching endpoint types (zero additional transitions), unless the small exceptional case specifies otherwise.

The following allocations have bonus measured relative to sum q_r. There are O odd slots and E-1 positive even slots, and any unused even slot, including 0, is pure heavy. Unused odd slots in low-budget allocations are pure light.

- HH, even R>0: if R<2O take two odd cross tiles and (R-2)/2 odd mixed HH tiles, bonus R. Arrange HH loops, then H-to-L cross, LL loops, L-to-H cross. If R>=2O take all odd mixed HH and min((R-2O)/2,E-1) positive even mixed HH, bonus 2O plus that minimum.
- One light endpoint, odd R: cap effective R at 2B-3 (beyond this the envelope is constant). If R<2O take one odd cross and (R-1)/2 odd mixed HH, bonus R. Otherwise take all odd mixed HH, one positive even cross, and (R-2O-1)/2 positive even mixed HH, bonus 2O plus that count. Order HH loops, H-to-L cross, LL loops; reverse if needed. The high regime needs E>=2, and the effective cap ensures this.
- LL, even R>0, B>=4: if R<2O take two odd cross and (R-2)/2 odd mixed HH, bonus R; order LL loops, L-to-H cross, HH loops, H-to-L cross. If R>=2O take two odd cross, O-2 odd mixed HH, and 1+min((R-2O)/2,E-2) positive even mixed HH. Bonus 2O-1+min((R-2O)/2,E-2). Same concatenation works. B=3 use odd cross L-to-H, heavy singleton, even cross H-to-L, mass 12 and two transitions. B=2 use odd cross L-to-H followed by light singleton, mass 5 and two transitions.

For pure budgets concatenate all pure tiles of the given type. In each positive case elementary substitution into the minimum in Theorem 2 gives the stated bonus; the counts are nonnegative and respect each slot parity capacity. In saturated cases using fewer than the transition budget is allowed. The endpoints and transition counts are as prescribed. Distinct slots give an actual schedule and hence an LP-feasible partition, proving sharpness.

## Reproduction and scope

[Lean scalar core](../sims/TransitionDirection53.lean), local Lean 4.36.0-rc2 PASS 11 named declarations with only propext, Quot.sound, Classical.choice; no sorryAx. The interval/flow decomposition, directional edge accounting and attainment construction are proved analytically above, not claimed fully formalized. [Independent literal diagnostic](../sims/transition_direction53.py) PASS 131,074 interval-center cases, 5,646 nonfinal pairs, 4,361 explicit envelope constructions (B=2,...,50) and 5,821 small words including infeasible ones. These checks do not replace the universal proof. The A11 histogram bound is a distinct constraint; combine it with the transition envelope, not conflate the two parameters. The exact fixed-pair NP-hardness and existing general binary additive-two bound remain unchanged. No ledger count change.
