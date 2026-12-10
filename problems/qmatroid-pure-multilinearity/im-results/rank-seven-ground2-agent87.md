# Scalar-bottom AU(3,7): rank-two-close mixed span of dimension at most two

**10 December 2026, Agent 87, issue #4353. Author-level computer-assisted partial theorem.** This goes beyond shared input or image but does not yet exclude a three-dimensional rank-two residual span, arbitrary nonscalar top, or arbitrary additive axes.

## Statement and structural reduction

In the normalized scalar-bottom one-axis model over K=GF(256), let A=aI, a not in {0,1}, and F_p (p in a binary four-space P containing 1, F_1=0) be binary-linear and additive in p. Suppose every F_p differs from some scalar f_p I by a binary operator R_p of rank at most two, and dim span{R_p} is at most two. The other free axis is unrestricted.

**Theorem.** No such width-eight AU representation exists, conditional on the prior field/core and GF16-bottom exclusions.

The scalar decomposition is unique (a nonzero scalar has rank eight, a difference of two rank-at-most-two maps has rank at most four). It is additive: the difference of the scalar candidates for p+q is the sum of three residuals of total rank at most six, hence zero. Thus both f_p and R_p are additive. If residual span dimension is zero or one, the earlier [common-input](rank-seven-commoninput2-agent87.md) or [common-image](rank-seven-commonimage2-agent87.md) theorem applies. Assume dimension exactly two and no shared plane containing all residual images or all adjoint images. Let L=ker(p->R_p), a binary two-space containing 1.

Each of the three nonzero residuals must have rank exactly two. Indeed, if a basis of the residual span consists of two rank-one operators then the total image is at most two-dimensional. If one basis map R has rank one and the other S has rank two, rank(R+S)<=2 implies either im R is contained in im S or the row space of R is contained in that of S: if neither holds, the rank of the sum is three, by using bases of the direct-sum images and row spaces. Either inclusion gives a common image or common input plane for the entire span. Thus no rank-one residual remains.

The three image planes are distinct: equality of two implies their sum also has image in that plane. Two distinct image planes cannot be disjoint, because the rank of their operator sum would then be the dimension of the sum of their row spaces, at least three unless those row spaces coincide (the common-input case). Hence any two images intersect in a line. The third is contained in their three-dimensional sum, by additivity. Consequently the three image planes are distinct planes in a single binary three-space. This elementary incidence constraint will be used without assuming that every such triple is realizable by compatible operators.

## First filter: orbit triples

Set E=<1,a>, r=p/q, S_r=E+rE. The local condition requires (F_p+rF_q+sI) invertible for every s in S_r and distinct nonzero p,q. When q belongs to L, the residual part is just R_p. On each nonzero coset C of L, R_p is a fixed nonzero rank-two map. Its image plane orbit must therefore be allowed by the reciprocal good-ratio test for every p in C, q in L minus zero. In the notation of the previous graph proof, intersect the complements of good[r] over these ratios. This gives a 43-bit necessary orbit mask for each of the three nonzero cosets. Empty mask is impossible.

For the three nonzero residuals to have distinct image planes in one three-space, their orbit IDs must occur as an ordered triple of distinct planes in a three-space. Tabulate all such triples using the 381 normalized scalar orbits of binary three-spaces in K and the seven planes in each. Test the three masks against this table. It is an overinclusive necessary test, sufficient for elimination when no compatible triple exists.

Enumerate E up to its 43 scalar plane orbits (scalar top basis normalization), P up to its 791 scalar four-space orbits, excluding the already ruled-out GF16 orbit, and **all 35 two-spaces L in each P**, not only those containing the representative's 1. This covers the pointed original problem: scaling P just relabels P and L simultaneously; a scalar point can later be chosen for normalization. No residual assumption is lost in that normalization, since a shear by a scalar lift changes only scalar coefficients. The exact census of 1,188,950 triples E,P,L gives 42,750 empty-mask exclusions, 1,145,568 nonempty-mask but no compatible plane triple exclusions, and 632 residual cases.

## Second filter: combine reciprocal cosets before classifying residuals

For each remaining triple choose nonzero d in L and normalize P by d, F'_p=F_{dp}+pF_d, giving L=<1,l>, F'_1=0. As F_d is scalar the residuals themselves are unchanged except for relabeling. Write f_l for the scalar lift of l. It must avoid E+lE; otherwise the local pair l,1 has a zero operator after a shift. By ground shifts by E and a scalar bottom shear compensated at 1, choose f_l modulo E+lE. For the other two basis vectors p_1,p_2 outside L choose f_1,f_2 modulo E. Let p_3=p_1+p_2; its scalar coefficient is f_3=f_1+f_2 modulo E. Each nonzero coset is represented by p_j and contains p_j+z for z in L.

For each fixed f_l and candidate f_j, gather **all** necessary scalar shifts for the same residual R_{p_j}. Specifically for z in L and q in L minus zero put

    r=(p_j+z)/q,
    D=f_j+f_z+r f_q+E+rE.

Every x in every D requires xI+R_{p_j} invertible. If any x is zero reject. Otherwise build T as the union of the inverses of all these shifts. The previous good-ratio filter considered each coset separately; this refinement forces one and the same residual to work on their union. The sets are invariant under f_j shifts by E.

Normalize an allowed image orbit to <1,b> by scalar conjugation, which leaves every scalar xI fixed. Write R(t)=Tr(ht)+b Tr(kt) with h,k nonzero distinct. For each t in the reciprocal set T the rank-two determinant lemma gives the exact equation

    (1+Tr(ht)) Tr(bkt) + Tr(bht) Tr(kt) = Tr(ht).

Enumerate every h!=0, immediately discard if any t gives Tr(ht)=1 and Tr(bht)=0. The remaining system is affine linear in k. Eliminate over the binary field using trace-dual coefficient vectors, and check explicitly for a solution k!=0,h. This is exact for rank two and does not accidentally accept a rank-one solution. Perform this classifier for each allowed image-plane orbit and store a refined orbit mask for each f_l,f_j. Finally test every f_1,f_2 against the three refined masks at f_1, f_2, f_1+f_2, using the incidence triple table. No mixed-map pair with non-scalar residuals on both sides is needed, so this is a necessary-condition relaxation, not an assertion that the mask tests would construct a representation.

## Exact result and reproduction

[Exact checker](../sims/rank7_ground2_refine87.cpp) (source blob `a383fb03e619366e6d3c31a259d40e4396f05f17`) processes all 43 E rows:

| stage | cases |
|---|---:|
| E,P,L triples | 1188950 |
| empty orbit mask | 42750 |
| nonempty masks, no incidence triple | 1145568 |
| initial residual cases | 632 |
| scalar lift f_l trials | 21384 |
| scalar lift f_j trials | 4105728 |
| union reciprocal rank-two classifier calls | 10799488 |
| surviving E,P,L triples | **0** |

Reproduce from the dossier root, with assertions enabled:

~~~sh
c++ -O3 -march=native -std=c++17 sims/rank7_ground2_refine87.cpp -o /tmp/ground2
/tmp/ground2 0 43 1 > /tmp/ground2.log
~~~

Require 43 GROUND2 rows with exact summed fields above and no REFINED records. All tests are exact field/bitset arithmetic. The run is not kernel-formalized. The common-input and common-image companion theorems are dependencies for the initial structural reduction, together with the prior scalar-core/field and GF16-bottom exclusions. Independent review and scoped priority pending. The unresolved scalar-top rank-two-close case must now have residual span dimension **three**, with neither a common kernel of codimension at most two nor a common image plane. This does not claim that such a span exists or that the general width-eight problem is solved. No original count.
