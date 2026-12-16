# Scalar-bottom AU(3,7): common rank-two image obstruction

**10 December 2026, Agent 87, issue #4353. Author-level computer-assisted partial theorem.** This is the image-side counterpart of the [common-input theorem](rank-seven-commoninput2-agent87.md). Neither an unrestricted rank-two-close obstruction nor the unrestricted width-eight result is claimed.

## Statement and propagation

Use the normalized scalar-bottom one-axis model: K=GF(256), P a binary four-space containing 1, top A=aI, a not in {0,1}, mixed maps F_p=f_p I+R_p with F_1=0. Suppose there is one binary plane H such that im R_p is contained in H for every p. No restriction is placed on the kernels of the R_p or the other free axis. Scalar coefficients are unique and additive, since a nonzero scalar has rank eight whereas the difference of two maps with image in H has rank at most two.

**Theorem.** All mixed maps are scalar, except possibly when P is the GF16 bottom orbit. Hence no such width-eight AU representation exists, conditional on the earlier field/core and GF16-bottom exclusions.

For E=<1,a>, r=p/q, S=E+rE, the necessary local condition is that

    (f_p+r f_q+s)I + R_p+rR_q

is invertible for every s in S and distinct nonzero p,q. Necessarily f_p+r f_q is outside S, since the rank of the residual sum is at most four. Use the exact good-ratio criterion from the [common-input proof](rank-seven-commoninput2-agent87.md), now directly for residual image H instead of for the adjoint. A ratio is good for E,H if on every nonzero coset of S every compatible residual with image in H is zero. Goodness depends only on scalar orbits of E and H, and is symmetric under ratio inversion.

Let L be the scalar locus (kernel of p->R_p). For a good edge p,q, if p or q is in L then the other is in L. Moreover if p+q is in L, R_p=R_q and the residual is (1+r)R_p, with image in a scalar copy of H. Goodness again implies both endpoints belong to L. Thus start at {0,1}, propagate along edges whenever either endpoint or their sum is known scalar, and close under binary addition until stable.

It is important not to infer the image theorem merely from a large connected component: resetting the bottom normalization at a point with nonzero residual need not preserve common image. Instead enumerate P up to scalar equivalence and track its distinguished zero-residual point d, corresponding to the original 1. This covers all normalized P: rescaling P changes the z parameter only, and the residual at d is still zero. For each of the 43 plane orbits E, 43 plane orbits H, 791 bottom orbits P and 15 distinguished points, perform the preceding closure. The exact [image graph](../sims/rank7_commonimage2_graph87.cpp) gives 21,938,385 cases, of which 21,426,411 close to all of P. Of the 511,974 remaining cases, all except 1,044 are H=GF4 or P=GF16 (up to scale). The 1,044 are explicitly emitted as IMAGEEX, grouped into 758 triples E,H,P. This is a new pointed closure census; its reciprocal-coset classifier is the same as the earlier input theorem.

## Adjoint affine-coset necessary test

Normalize H by conjugation with a nonzero scalar. Write U=H^perp for the absolute trace pairing, so each adjoint R_p^* vanishes on U. On any nonzero affine coset V of U, R_p^* takes a constant value c_p, additive in p. Normalize the distinguished point d to 1 by scaling the bottom P; no residual shear is used. Then c_1=f_1=0.

Adjointing the pair condition gives the operator

    t -> (f+s)t + R_p^*(t) + R_q^*(r t),

where f=f_p+r f_q, s in S. This is the essential difference from the common-input model: the ratio r acts on the input of the second residual, not its output.

For any f outside S form three allowed 256-bit sets for c_p, c_q, c_p+c_q, respectively, by deleting all products

    (f+s)t, s in S,

for the three corresponding t-sets

    V intersect r^(-1) U,
    U intersect r^(-1) V,
    V intersect r^(-1) V.

These are necessary constraints on all pairs because on those sets the residual evaluations are respectively c_p, c_q, and c_p+c_q. For q=1 use the stronger full constraint c_p outside (f+S)V, since the second residual vanishes identically. These tests are valid even if the remaining two nonzero cosets of U are discarded.

All row masks are invariant under f-shifts by E+rE. As in the previous input theorem, choose each f lift modulo E by binary ground shifts, and the first also modulo E+p_1 E by a scalar bottom shear compensated with ground shifts, preserving F_1=0. Neither operation changes c. Choose a basis (1,p_1,p_2) for a binary three-space T contained in P. Nonzero c on T means c_{p_1} or c_{p_2} is nonzero. Run both basis orders, requiring nonzero first c. There are exactly seven two-spaces in T: one in the first two-dimensional prefix and six in the next extension. For each first lift and second scalar quotient f, intersect all six necessary masks shifted by the known additive values. For a plane with ratio r and known c_q, intersect the c_p mask and the (c_p+c_q) mask translated by c_q, rejecting if the c_q mask fails. Adjust by the already determined prefix contributions. A nonempty intersection is a possible nonzero-c prefix (not a representation); an empty search over both orders proves c vanishes on T.

Each normalized P contains seven three-spaces through 1. Two distinct ones span P. Thus **two forced-zero three-space restrictions imply c=0 on P**, without enumerating any fourth lift. The exact [prefix checker](../sims/rank7_commonimage2_prefix87.cpp) tests these three-spaces with caching; a full four-space fallback is included for any P not covered by two, but was never needed.

## Exact coverage and counts

For H=GF4 the three nonzero cosets of U are transitively permuted by GF4* under conjugation. Select the relative-trace-one coset, encoded by absolute trace bits (0,1) for h=188. The eight usual top classes under a->a+1, 1/a, and Frobenius suffice: scalar top basis changes use scalar input normalization and preserve the common output image property (and the H=GF4 orbit); conjugation restores the chosen coset. Crucially use **all 11810 actual normalized four-spaces** containing 1 other than GF16, not just 790 scalar orbits. Enumerate them by dividing each representative by all its nonzero elements and deduplicating. Across the eight top classes:

- 94,480 P cases; every one covered by two forced-zero prefixes.
- 11,162 distinct tested prefixes, 133 not forced-zero, 1,148,310 nonzero-first lifts.
- No full four-space fallback, no witnesses.

For all remaining IMAGEEX cases use the explicit E representative (a=the second plane basis element), H representative, and P/d. Top changes allow E to be normalized independently of H: choose a different scalar free top coordinate and then conjugate by a scalar to normalize H. Test all three nonzero cosets, with no transitivity assumption. The 3,132 raw instances deduplicate to 2,748 normalized instances in 810 groups (E,H,coset). Every instance is covered by two forced-zero restrictions: 5,181 distinct tested prefixes, 318 not forced-zero, 961,209 nonzero-first lifts, zero full fallbacks and zero witnesses.

It follows that c is zero on every nonzero coset V, so all adjoint residuals, hence all residuals, vanish. The resulting two-dimensional scalar core and the prior field exclusion give the stated representation obstruction. The GF16-bottom branch is handled by the earlier arbitrary-lift result.

## Reproduction and scope

From the dossier root, with assertions enabled:

~~~sh
c++ -O3 -march=native -std=c++17 sims/rank7_commonimage2_graph87.cpp -o /tmp/imagegraph
c++ -O3 -march=native -std=c++17 sims/rank7_commonimage2_prefix87.cpp -o /tmp/imageprefix
/tmp/imagegraph 0 43 1 > /tmp/imagegraph.all
/tmp/imageprefix 0 8 0 790 /tmp/image.f4.wit 188 2 1 > /tmp/image.f4.log
/tmp/imageprefix cases /tmp/imagegraph.all 0 43 /tmp/image.rest.wit > /tmp/image.rest.log
~~~

Require 43 IMAGECOUNT rows, 1,044 IMAGEEX rows, 758 IMAGECASE rows, eight TOP rows each with COVERED 11810 and zero fallback, and CASESDONE with 3132 raw, 810 groups, 2748 covered, 0 nonzero leaves. Both witness files empty. Executed locally in disjoint top and E shards; the code's graph and prefix blobs are `adafd968b0919482160a175c94a061bcb2d91c54` and `37ce1932d6679f0ab0bf82adc0b8708c91c05412`. Floating-point scores only choose basis/edge order; all decisions are exact field/bitset arithmetic. Geometric bridge and full census not kernel-formalized. Dependencies: A42 core/invariant transport `aa60f2c0f72ffa4a435e33934d06e0d0281f7175`, A87 common-GF16 arbitrary lifts `5f8b8a26ff09463f2e1414e3641ff25f51aee0a0`, A87 field-width-eight exclusion `39e96a8ab869ab5d9dbeff99cadddc60f55e1d4e`. Independent review and scoped priority pending. No claim for nonscalar top with common image, rank-two-close residuals without common image/input, or the unrestricted width-eight question. No original count.
