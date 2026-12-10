# Rank-two residual span three: support reduction and compression normal form

A87, 2026-12-10, #4353. Author-level analytic lemma. This is a structural reduction of the remaining scalar-top rank-two lane, not its complete exclusion.

## Statement

Let S be a three-dimensional linear space of maps V -> W over a field F, with rank(R) <= 2 for every R in S. Let C = sum im(R) and D = sum row(R) in W and V*, respectively. If neither a common image plane nor a common row plane exists (dim C, dim D > 2), then

    dim C <= 4, dim D <= 4.

If dim C = dim D = 4, there are nonzero h in C and ell in D, and bases (h,v1,v2,v3) of C, (ell,ell1,ell2,ell3) of D, such that S has a basis

    R_i = h tensor ell_i + v_i tensor ell    (i=1,2,3).

In this case every nonzero operator has rank two. In particular this lemma is independent of the ambient width and field size.

## Proof

Use the elementary fact that if im R and im T are disjoint, rank(R+T) = dim(row R + row T): the map V -> im R direct-sum im T given by the pair of evaluations has exactly that rank, and the sum embeds the direct sum in W. By transposition, disjoint rows give the corresponding image-sum rank formula.

Choose a basis R1,R2,R3 of S. If two rank-two basis maps have disjoint image planes, their row planes coincide, since their sum has rank at most two. Call their common row plane D0. The third map cannot have all its rows in D0, as dim D > 2. If it has rank one, its row line is outside D0; rank-at-most-two of its sum with each of the first two maps forces its image line to be contained in both disjoint image planes, impossible. Thus the third map has rank two and different row plane. Its image must meet each of the two disjoint planes nontrivially: otherwise the disjoint-image rank formula gives rank >= 3. Its entire image plane is spanned by those two intersection lines. Consequently C has dimension four. Its row plane must meet D0 nontrivially, because disjoint rows would give rank >= 3 when added to a rank-two basis map with different image plane. Thus D has dimension at most three.

If no two rank-two basis maps have disjoint images, the total image support has dimension at most four. Indeed three mutually intersecting planes have sum dimension at most 2+1+1; two intersecting planes and one line have sum dimension at most 3+1; and at most one plane and two lines have sum dimension at most 4. Transpose the argument to obtain dim D <= 4.

Suppose both supports have dimension four. Any basis containing a rank-one map is impossible. With just one rank-two map and two rank-one maps, dimension four of both supports requires each rank-one map to have image and row lines outside the corresponding planes of the rank-two map, so its sum with that map has rank three. With two rank-two maps and one rank-one map, the rank-two maps cannot have disjoint images or rows (the preceding argument or its transpose would bound the other support by three). Each pair of support planes therefore spans at most three dimensions. To reach four, the rank-one map must have its image and row lines outside the corresponding pair sums, again giving rank three with a rank-two map. Three rank-one maps have both supports of dimension at most three.

Therefore the basis consists of three rank-two maps. Their image planes meet pairwise and span dimension four. Two distinct planes span a three-space, and the third plane must intersect this three-space in exactly a line to achieve dimension four. Since it meets both first planes, this line is their common intersection. Thus the three image planes have a common line Fh and may be written <h,v_i>, where h,v1,v2,v3 are independent. Identical reasoning for rows gives the planes <ell,w_i> with ell,w1,w2,w3 independent.

Write R_i = a_i h tensor ell + b_i h tensor w_i + c_i v_i tensor ell + d_i v_i tensor w_i. Its 2x2 coefficient determinant is nonzero. If some d_i is nonzero and some d_j is zero, then b_j,c_j are nonzero; the matrix of R_i+R_j in rows (h,v_i,v_j) and columns (ell,w_i,w_j) has determinant -d_i b_j c_j !=0, a contradiction. So either all d_i are zero or all are nonzero. The latter case is impossible, because the sum of all three maps, restricted to the common kernel of ell and projected modulo h, has an invertible diagonal 3x3 matrix in the complementary bases. Hence all d_i=0 and all b_i,c_i are nonzero. Absorb b_i into w_i, c_i into v_i, and a_i into ell_i=b_i w_i+a_i ell to obtain the asserted form. The independence of the projected v_i and ell_i makes every nonzero linear combination rank two. QED.

## Consequences for binary AU(3,7), width eight

In the scalar-bottom, scalar-top normalized model, suppose every mixed map F_p is scalar plus a binary rank-at-most-two map R_p. The scalar and residual components are unique and additive because the sum of three residual ranks is at most six, strictly less than eight. Since F_1=0, their residual space has dimension at most three. The complete common-input, common-image and residual-span-at-most-two obstructions already exclude all cases except dim S=3 and both supports >2. The lemma now reduces this last class to (3,3), (3,4), (4,3), (4,4); there is no need to enumerate arbitrary six-dimensional total support.

For (4,4), normalize h=1 by scalar conjugation. There are an additive injective map p mod <1> -> ell_p mod <ell> and an additive injective map p mod <1> -> v_p mod <1> such that

    R_p(t) = ell_p(t) + v_p ell(t).

Here ell and ell_p take binary values. Let E=<1,a>, r=p/q, and x=f_p+r f_q+s, s in E+rE. As usual x cannot be zero, since the rank of R_p+rR_q is at most four. For every p,q distinct and nonzero, evaluate the required invertible map xI+R_p+rR_q at t=1/x, r/x, (1+r)/x whenever ell(t)=0. Respectively the pairs (ell_p(t),ell_q(t)) cannot equal (1,0), (0,1), (1,1). These are exact necessary conditions on only the scalar coefficients and the input-side trace functionals, completely independent of the output lifts v_p.

For q=1 this specializes to a linear restriction: ell_p must vanish on the span of {1/x : x in f_p+E+pE, ell(1/x)=0}. The quotient of its annihilator by <ell> must contain a nonzero vector. A full seven-direction additive gluing must choose three independent functional classes satisfying all these restrictions and all paired restrictions above. The (3,3)/(3,4)/(4,3) cases instead admit an enumeration on three- and four-dimensional output/row supports, with the distinct image-plane incidence gluing from the span-two theorem as a first filter. These are concrete reduced subproblems, not proofs that their feasible sets are empty.

## Negative routes (do not repeat)

A local exploratory scalar-only gluing census checked existence of some nonzero rank<=2 residual on each scalar coset f_p+E+pE, then glued the seven scalar coefficient classes additively. For 43 scalar top plane orbits and all 11810 actual normalized non-GF16 bottom spaces (507830 pairs), only 8470 were eliminated by an empty local mask; all remaining 499360 had a scalar gluing. Thus this weak filter does not settle rank-two span three. In the compression (4,4) case, allowing a different scalar coset at each direction and forgetting additive gluing of the functional classes gives every nonzero ell as a local possibility: none of the 507830 pairs is excluded. Do not equate these relaxed feasible masks with actual representations.

**Resolution of the compression subproblem (10 December 2026, following incarnation):** [complete additive scalar/functional gluing](rank-seven-compression-glue-agent87.md) tests all eight top classes and all 2,667 actual three-spaces through 1. Only two rank-two functional prefixes survive and every four-space extension fails. Thus every compression residual vanishes on a common six-space, so the prior common-input theorem excludes it, including all (4,4) and asymmetric cases. The negative projections above are historical failed relaxations, not the current frontier. Only genuinely noncompression (3,3) support remains for the scalar-top rank-two-close problem; #4353 and the unrestricted width-eight question remain open. Independent review pending, no original count.

## Binary (3,4)/(4,3) support refinement (exact)

For F2, the asymmetric support types (3,4) and (4,3) also have the common rank-one-sum compression form (though not independent projected vectors on the smaller side). Every such span has exactly one nonzero rank-one map. This follows by the small exhaustive [3x4 support checker](../sims/rank7_support34_full87.cpp) `d3e0f718d9d147b548474beb3203539ba560bd82`. Restrict to total supports, choose any rank-two element (one exists, since three rank-one generators cannot span four-dimensional support), and normalize it by independent row/column basis changes to R=33, the 3x4 matrix with upper-left 2x2 identity, stored by four-bit rows. Enumerate S minimal modulo <R>, T minimal modulo <R,S>, excluding dependent triples; test all seven ranks, both support dimensions and existence of h,ell with every map taking ker ell into <h>. That last condition is equivalent to common rank-one-sum form. Each three-space containing R is counted three times (three two-spaces containing R), so counts below are exact normalized basis-pair counts, not equivalence-orbit counts.

    row support, # rank-one nonzero, compression, count, witness R S T
    3 0 0 3312  33 4063 990
    3 1 0 2592  33 4063 786
    3 1 1   54  33 990 18
    3 2 1  540  33 990 222
    4 1 1  432  33 990 154

No other cases. Reproduce: g++ -O3 -std=c++17 sims/rank7_support34_full87.cpp -o /tmp/support34 && /tmp/support34. Local PASS. The transpose handles (4,3). Thus only (3,3) can be noncompression; the asymmetric types have one rank-one direction, which must be allowed in the trace gluing. This is a finite structural result, not an AU exclusion. The enumeration is not kernel-formalized.
