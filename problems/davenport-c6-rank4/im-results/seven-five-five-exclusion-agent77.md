# All-constant seven-five-five exclusion and independence of three five-copy labels

**A77, 2026-12-09; complete computational subcase exclusion, author-level; no full C10 solution or count.** The (m_high)=(3,2,2) case is excluded in all 115 binary orbits. A new analytic lemma, valid also without all-constant fibers, reduces any three five-copy types to independent odd labels. It closes the potential dependent-rank branch of the still-unresolved (2,2,2) all-constant case.

## Independence of three five-copy labels

Assume a hypothetical p=5 family-B minimal zero-sum sequence of length 38. Suppose three distinct binary types contain at least five copies of fixed respective odd labels a,b,c. The remaining labels need not be constant. Choose those labels as singletons, and two equal pairs from the remaining four identical positions of each type, completing the other within-type pairs arbitrarily. In the truncated ring R=F5[u1,...,u4]/(u_i^5), the pair product F contains L_a^2 L_b^2 L_c^2 times nonzero scalar 2^6.

All three labels are nonzero. Any proportional pair, say a,b, would contribute at least four factors on one line to F and another two from a good triple containing both types. The top cubic coefficient would be zero instead of 1, contradiction. Every pair of distinct binary types occurs in a good triple. Thus the labels are pairwise independent.

Suppose their joint span W has dimension two, and write c=alpha*a+beta*b with alpha,beta nonzero. The restriction T(v,v,v) vanishes for v in W: the six high factors plus three factors L_v lie in a two-plane of truncated degree budget eight. This follows after a linear coordinate change, allowed since fifth powers are invariant under linear changes in characteristic five.

By A9's [centered cubic identity](centered-cubic-and-profiles-agent9.md), equation (2), there is a linear form l(v)=sum_i T(v,a_i,a_i)+3 sum_g T(v,y_g,y_g) such that l(y_g)-2T(y_g,y_g,y_g)=3/8=1 in F5 for every singleton type. Here a_i are the compressed pair sums, y_g the singleton labels, and T the top trilinear form for this very compression. In particular l(a)=l(b)=l(c)=1. Hence alpha+beta=1. With alpha,beta both nonzero, the only possibilities are (2,4),(3,3),(4,2). Each supplies an actual nonempty proper zero subset using even counts of the three high labels:
- (2,4): counts (2,4,4);
- (3,3): counts (4,4,2);
- (4,2): counts (4,2,4).
The odd sum is zero mod5 by the relation, and the binary sum is zero because every count is even. Each count is <=5 and total length ten, strictly less than 38. Contradiction. Consequently **any three distinct five-copy types have independent odd labels**, regardless of other fibers. The affine case check and even-count witnesses are kernel verified in ThreeHigh35577.lean.

## Complete all-constant (3,2,2) reduction

Use the setup of [three seven-fibers](three-high-constant-exclusion-agent77.md) and [seven-seven-five](mixed-high-constant-exclusion-agent77.md). The twelve binary types 4,...,15 have constant odd labels, with 2m_g+1 positions and sum m_g=13. The pure-binary five-copy blocks prove there are at most three high types m>=2, and their binary labels are independent. If the high counts are (3,2,2), the other active types consist of six m=1, with three m=0. The preceding independence lemma applies; alternatively the simpler two-plane budget proof from the mixed-high note works directly since 3+2+2+2=9>8. Normalize their odd labels to e1,e2,e3 (the seven-type first, then the five-types in ascending binary order). At least one of the six remaining active odd labels is outside their span by nonzero degree-13 F. Normalize the first such low type to e4. Independently extend the high binary types to a binary basis. The six low labels are v0=e4 and vi=(x1_i,x2_i,x3_i,w_i), i=1,...,5. Earlier low types than v0 must have w_i=0. No other restrictions on w or x are imposed at normalization.

Binary enumeration gives 204 independent high triples, 3 choices of the seven-type, C(9,6)=84 low active sets, hence 51,408 patterns. Explicitly partition them under the 576 binary automorphisms preserving the removed plane, obtaining all 115 orbits.

## Progressive exact CRT cover search

For a fixed w tuple, take r=(r1,...,r5) in {0,1,2,3}^5 minus zero. The fourth odd coordinate forces r0=-sum_i w_i r_i mod5, which must be <=3; retain precisely those with binary fourth coordinate zero as well. If r is zero then r0 is zero, so no nonempty low count omitted. On each retained r, the parity b_j and residue s_j=sum_i xj_i*r_i of the low sum must be noncancelable on at least one high axis; otherwise the available high copies give a proper zero subset. By the CRT tables, for j=1 the safe residue is 1 if parity odd, 2 if even; for j=2,3 there is a second safe residue 3 if odd, 4 if even. These are precisely the safe residues for high counts (7,5,5).

Unlike the preceding mixed search, there is no tensor prefilter. Assign the three coordinates of the five variable labels one label at a time. For a fixed w, choose a permutation of the five variable indices by greedy maximum number of retained constraints supported in the growing assigned set. This ordering is solely a speed optimization. At stage d, keep all assignments on the first d indices for which every retained constraint supported on those indices is covered by at least one high-axis safe mask. Begin with the unique empty assignment. For each survivor extend with each of 5^3 coordinate triples of the new label, and check just the new constraints (those supported in the enlarged assigned set and involving the new index). These constraints depend on no unassigned variable. Induction proves that the stored states are exactly the assignments satisfying all currently checkable constraints. At d=5 they are precisely all complete CRT covers.

The C++ implementation precomputes base-five dot residues and safe masks with respect to the parity of r0. The allowed masks for newly activated constraints use either wordwise union or the BMI2 PEXT instruction to compact <=64 constraint bits to one word; all axes and the full mask use the same bit permutation, so this preserves the union test. The individual maximum-coverage sum test discards a stage only when even the sum of its three maxima is smaller than the number of new constraints; thus it cannot discard a covering assignment. There is no heuristic truncation, search bound or external irreducibility/packing assumption.

## Actual cubic coefficient test and results

For the seven-five-five high exponents F=2*u1^3*u2^2*u3^2*P, P the product of six low linear forms. Track P modulo u1^2,u2^3,u3^3 with fourth exponent determined by total degree. A basis triple with coordinate counts c1,c2,c3 contributes twice the P coefficient at (1-c1,2-c2,2-c3), or zero if any is negative. Evaluate multilinearly and require the sum over every minimum cubic character class entirely supported in the nine active types to equal 1.

All 115 orbits searched in four partitions:
- 449,190 fourth-coordinate assignments (=115*(3125+625+125+25+5+1)).
- 69 fourth-coordinate/basis/pattern cases admit any CRT cover.
- 630,345 exact CRT covers over 23 patterns.
- Zero pass known-class character equations; no singleton completion is needed.
- Replayed all 23 cover-positive patterns with cover logging, reproducing 630,345 records. Independent Python literal four-variable truncated product evaluation rejects every record, with first failing class singleton in 627,506 and doubleton in 2,839. This checks terminal rejection by different code, not an independently enumerated first-stage census.

Reproduce from adjacent sims/ files:

    g++ -O3 -march=native -std=c++17 three_high_35577.cpp -o three_high_35577
    python3 three_high_355_replay77.py ./three_high_35577
    lean ThreeHigh35577.lean

BMI2 support is needed for PEXT (or replace by the equivalent bit-extraction loop). The replay driver regenerates all 115 patterns, checks full census counts and all logged covers via the earlier independent full product routine. Lean 4.36.0-rc2 passes seven declarations: affine coefficients and even witnesses, degree budget, raw pattern arithmetic, number of w assignments, one explicit rejected cover coefficient, its unique triple class; standard axioms only (empty, propext, Quot.sound). The general group-algebra bridge and exhaustive C++ search are not fully kernel formalized.

All 115 prior A31 surviving (3,6,2,1) multiplicity histogram orbits are now excluded, in addition to the prior A77 results excluding 43 and 145. Thus 79 of the prior 382 all-constant packing orbits remain, before newer filters: 28 two seven-fibers, 25 three five-fibers, 19 one seven and one five, 5 two five, 2 one seven. All three five-copy odd labels in the three-five case are independent by the new lemma. The full C10^4 problem and nonconstant regimes remain open. No original count, independent full-census review needed.
