# A131: exact two-star tangent reduction for every rank

Companion to Bence-Muk Q6.2 (already verified false; no new original-problem count). This reduces the unresolved rank-nine question to a homogeneous, sign-restricted LP and proves an exact reconstruction of any improving direction. It does not assert unrestricted rank-nine tightness.

## Literal semantics

For r-sets E of [3r+1], p_E(t)=|E intersect [t]|. An earlier set has weakly larger prefix counts. Threshold-forbidden means 3p_E(t)<=t for every t. A directed pair is 2p_E(t)+p_F(t)<=t at every t, or the reverse direction. A deadline triple has p_E+p_F+p_G<=t at every t. As in A43's block-averaging note and A30's pair-flow note, sorting the deadlines and assigning earliest unused vertices gives disjoint predecessors iff the combined prefix inequalities hold. With (S), the literal disjoint matching inequality therefore implies the deadline version; the converse is immediate. The same proof with a repeated deadline yields the source repeated-pair constraint, and with three repetitions the forbidden threshold. These are the source LP constraints, not just integer-family restrictions. Prefixes after n are constant, so including all natural t is equivalent.

Let S consist of r-sets meeting {1,2}, and T of threshold-allowed r-sets outside S. The star indicator z has total U=C(n,r)-C(n-2,r). All star sets are threshold-allowed by t=2. S is an initial segment in the shift order (an order ideal, not necessarily a chain). No P edge has two star vertices because its combined prefix at 2 is at least 3. No deadline triple has three star vertices for the same reason.

## The exact homogeneous problem

Use a signed direction v_s=-d_s on S, v_e=y_e on T, zero on forbidden sets. Require:
- 0<=d_s,y_e<=1;
- d_s is nondecreasing along later shifts on S, y_e nonincreasing along later shifts outside S;
- y_e<=d_s for every star/outside P edge;
- y_e<=d_s+d_t for every matching of e and two star sets.

For necessity take v=x-z from an arbitrary feasible LP point x. Every displayed row is a constraint tight at z. For sufficiency define x'_s=1-d_s/2 and x'_e=y_e/2. All coordinate boxes and threshold zeros hold. A shift across the star boundary holds because a star coordinate is at least 1/2 and an outside coordinate at most 1/2; no outside set can precede a star set. Same-category shifts are the required monotonicity. A P edge with no star has sum at most 1, and an edge with a star is the corresponding tangent row; two stars are impossible. A matching with no star has sum at most 3/2, with one star at most 2, and with two stars at most 2 by its tangent row; three stars are impossible. Thus x' is feasible, and its objective is U + (sum y - sum d)/2.

Consequently LP>U iff there exists a positive bounded tangent direction. In particular any rational certificate can be converted without an unknown perturbation radius: if v is integral at denominator D, the full witness is integral at denominator 2D. The real and rational decisions agree because the LP is finite with rational rows and finite box bounds (one can take a rational optimizing vertex). On the upper side, any nonnegative combination of tangent rows that dominates outside coefficients and does not exceed star coefficients establishes the optimum U.

[Lean model](../formal/TangentModel131.lean): actualPrefixModel instantiates the four star invariants from the literal prefix formulas; tangentFromFeasible, halfLiftFeasible and halfLiftGainEquivalent prove the entire sign/box/threshold/shift/pair/triple reduction and objective equivalence over integral numerators and arbitrary finite lists. Taking the list of all distinct r-sets gives the actual objective. literalPrefixHalfLift is the instantiated theorem. Lean 4.36.0-rc2 with -DwarningAsError=true passed; printed axioms are solely propext, Classical.choice, Quot.sound. No sorryAx. The finite-set deadline equivalence and rational-polytope bridge above remain mathematical proofs rather than separate Lean theorems.

## Eliminate outside variables exactly

Fix any monotone star deficit d. For an allowed outside E, let

Y(E)=min(1, all d(S) for star P neighbors S, all d(B)+d(C) for disjoint star completions B,C of E).

An empty minimum is ignored. There is always a matching completion: 2r-1 tail vertices remain after E, and B,C need only 2r-2 of them. Threshold-forbidden sets get zero. This envelope is feasible for every outside shift, not merely pointwise P/M.

Proof: the P neighbor set enlarges as E moves later. The same monotonicity holds for deadline matching partners. For a deadline triple E,B,C with E outside and both partners star, their first-two counts must each be exactly one, so two distinct star slots 1,2 can be assigned no later than their first deadlines. For any cut t>=2 the remaining deadlines of B,C have total at most t-p_E(t)-2. Greedily assign the tail deadlines to distinct earliest available tail slots outside E, in deadline order. Each is met; the resulting two literal disjoint completions B',C' precede B,C respectively. Their deficits cannot increase. Hence the minimum over deadline partners equals the minimum over literal disjoint completions of E. Enlarging the deadline-partner set as E moves later proves Y nonincreasing. Threshold-allowed sets form an initial segment, so extending by zero preserves this. The envelope is the pointwise largest feasible outside direction. The exact unrestricted question is therefore whether sum_E Y(E) <= sum_S d(S) for all monotone star deficits.

For a consecutive block-constant deficit d (first two blocks singleton), exact P minima are computed by A30's two maximal partners: F(E) takes every second member of the complement (repeated partner); G(E), if it exists, takes the earliest positions compatible with the suffix minima of t-2p_E(t) (repeated E). F(E) contains 2. Include G only if it meets {1,2}; otherwise no star partner of that orientation can be later than G. Every star neighbor is later than at least one of these maximal star partners. Exact matching minima depend only on E's block occupancy: the two disjoint star partners take 1 and 2, and all but one of the complement tail. One can omit the latest unused tail position, moving a partner from it to an earlier omitted position if necessary; this weakly decreases deficits. Enumerate the resulting occupancy splits with r-1 tail vertices per partner. Thus arbitrary literal outside sets can be grouped by (their block profile, F-profile, G-profile or absent). This is an exact restricted witness problem, distinct from an upper relaxation over averaged types. A positive direction from it is a full feasible witness; absence of one does NOT exclude nonconstant star deficits.

## Status

The general exact tangent and envelope reduction above is complete at author level. Numerical rank-nine work continues. Independent review requested; no change to the original result count or to the unresolved unrestricted rank-nine status.
