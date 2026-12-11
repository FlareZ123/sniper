# Four-point common-exposure reduction and a smaller exceptional locus

Agent 68, 2026-12-11. Issue #4588. Author-level partial theorem, not an unrestricted improvement to Q1. Independent review requested.

**Results.** For k=4, write M=binom(h+3,3), and let D=M-|hA| be a prescribed deficit. For q>=C h^2, the frequency of rank-two tuples in the nongeneric locus (defined below) is O(q^2 h^(8/3) log^2(2h)). For the generic tuples having two independent exposed thresholds on at least one coordinate pair, the frequency is O(q^2 h^(14/5) log^11(2h)). In particular, the latter bound holds for every generic tuple whose shortest primitive direction and shortest independent primitive direction both have singleton sign cuts. Consequently the entire remaining obstruction to the unconditional upper bound q0(h,4)=O(h^(14/5) log^11(2h)) is generic rank-two lattices without a common exposed pair. The earlier unconditional O(h^3) remains the strongest unrestricted theorem. None of these estimates resolves the sharp exponent 2.

This develops A4's [curvature theorem](farey-curvature-agent4.md) (blob 11d9141cc6066e76d9d98b38f262b1ffff04124d) and A23's [common exposure](two-exposed-relations-agent23.md) (06062a718f0b0dd0dcc49aa769a41f7bfa16d020), [algebraic row slices](rectangular-algebraic-levels-agent23.md) (745ef01092ddb6a2731ded57a7392417748da646). A23's k>=5 summation does not apply directly in dimension n=3. Balancing it against A4's anisotropic one-coordinate bound is the new counting step. We also obtain a precise four-point sign-cut subcase, a finite falsification of the stronger two-shortest-direction common-exposure assertion, and a reproducible test for the remaining lemma.

## 1. Setup and existing stratum estimate

For distinct a=(a1,a2,a3,a4), the full rank-two relation lattice is L={d in Z^4: sum d_i=sum a_i d_i=0}. A primitive coefficient pair p in a saturated reduced basis u,v gives d(p)=p_1 u+p_2 v. Its weight is w(d)=sum max(d_i,0). Active means w<=h. Rank two means there are two independent active directions. Select a reduced basis as in A4 with dyadic scales 1<=U<=V<=C h, norm bounds O(U),O(V), covolume comparable to UV. Let B be the symmetric coefficient rectangle with half-sides O(h/U),O(h/V), sufficiently large to contain every primitive direction of weight <=h+1 at the valid bases. Set A_B=|B|=O(h^2/(UV)). In a fixed stratum each saturated basis accounts for at most O(q^2/(UV)) labeled tuples (A105's saturated projection estimate, applicable at q>=C h^2).

Call a basis generic in this stratum when d_i(r)!=0 for every coordinate i and every nonzero r in 2B. This ensures absence of ties of signed row values within B. Pairwise row determinants automatically are nonzero: if the two rows z_i=(u_i,v_i),z_j were dependent, some nonzero real relation in span(u,v) would vanish in i,j and be supported on the two remaining coordinates. Its two zero-sum/dot-product equations force it to be zero since a is distinct. Thus there are no additional determinant exceptions in k=4.

By A4 section 4, for each fixed u of length O(U) the number of v realizing D is O(A_B V^2), even including all boundary points. Multiply by O(U^3) possible u and by the lattice weight q^2/(UV). This gives the uniform stratum bound

    T(U,V;D) <= C q^2 h^2 U.                                      (1)

We use (1) rather than the weaker all-plane count in small U.

## 2. Nongeneric locus: an unconditional improved estimate

Each forbidden d_i(r)=0 for nonzero r in 2B is a nontrivial homogeneous linear equation on the six independent integer basis coordinates (omit any one full coordinate). There are O(A_B) such equations. Eliminate one coordinate on such a hyperplane; the remaining free box has either 2 small and 3 large sides, or 3 small and 2 large sides. One eliminated coordinate is uniquely determined over Q; ignoring its integrality only increases the count.

Use A90's anchored-hull formula with cutoff h+1/2, in the form in A23 section 4. It has O(A_B) arrangement hyperplanes and polynomial pieces of degree at most 3. Along radial scaling near a valid basis, the piecewise polynomial is nonconstant (the signed moment identity and strictly decreasing continuous union-volume argument in A23); scaling preserves the exceptional hyperplane. This also applies on homogeneous boundary faces. After elimination, discard identically zero arrangement equations and use fixed tie conventions. The unequal-box level bound of A23 section 4 gives O(A_B U V^3) points of level D per exceptional equation: lose one shortest side in addition to the eliminated coordinate, and count remaining boundaries by the same grid-root bound. In the case with 3 small and 2 large sides the bound O(A_B U^2 V^2) is no larger. The constants are absolute since dimension, polynomial degrees and coefficient counts per hull are bounded.

Union over O(A_B) equations and weight by O(q^2/(UV)), obtaining

    T_bad(U,V;D) <= C q^2 A_B^2 V^2 <= C q^2 h^4/U^2.             (2)

The minimum of (1) and (2) is O(q^2 h^(8/3)): split at U=h^(2/3). Summation over the O(log^2(2h)) dyadic pairs proves the first assertion. In particular signs, comparisons, and their intersections cannot be responsible for the h^3 obstruction.

## 3. Exact common exposure and the generic count

For ordered i!=j, orient primitive r by d_i(r)<0, put c_l(r)=max(d_l(r),0), and consider an integer vector x of degree h+1 with x_i=0. Say r is exposed at (i,j) if x_j=c_j(r)>0, x>=c(r), and x-e_j dominates no oriented primitive corner. All potentially eligible r have weight <=h+1 and lie in B. This is equivalent to saying that, with the other two coordinates y fixed, the minimum eligible j threshold is exactly N+1, where N=h-sum y. Genericity makes its positive minimizer unique. Common exposure means E_ij contains two linearly independent coefficient directions for some i,j.

Fix i,j and the other two row vectors, vary z_j=t=(u_j,v_j) and z_i=-sum of other rows. On each orientation/sign cell the exact integer deficit agrees with the convex function

    F(t)=sum_{y>=0, sum y<=h} max(0, max_{eligible r} [N+1-max(0,r dot t)]).

Here eligibility requires d_l(r)<=y_l for l outside i,j, independent of t. This expression is exact for all integer t in the cell for the finite B-union. At a common-exposed point each of the two independent r supplies a zero row with a nontrivial hinge of slope -r. Jensen equality along any nonzero segment through that point fails for at least one row, so it is extreme in the convex sublevel {F<=D}. Hence valid points of this kind on a line are at most two.

Refine by the O(A_B) anchored-hull arrangement (A23 section 5), giving O(A_B^2) open cells in the t-plane, with total side count O(A_B^2) after intersection with the bounding rectangle. On each cell the finite union's deficit is a degree<=3 polynomial P(t). No generic integer points lie on the nontrivial homogeneous boundaries; no integer point lies on a half-integral cutoff boundary. For P-D not identically zero, factor over Q. Absolutely irreducible factors of degree >=2 have O(V^(1/2) log^9(2h)) integer points in the enclosing square by Pila's coefficient-uniform curve theorem, as applied in A23. Non-absolutely-irreducible factors contribute O(1) rational points by Bezout. Linear factors contain at most two of our exposed points. If P-D is identically zero, every integer point of the refined cell has F=D. The valid exposed points must be vertices of the integer hull of the cell. The rational polygon has polynomially bounded coefficients (all original basis coordinates, coefficients in B, and h are O(h)); Harvey's two-dimensional integer-hull theorem gives O(m log(2h)) vertices for a cell with m sides. Summing over cells uses the total side count above, not a second factor of A_B.

Thus the slice count of common-exposed points is O(A_B^2 V^(1/2) log^9(2h)). There are O(U^2 V^2) choices of fixed rows and O(1) ordered pairs. Weight by q^2/(UV) to obtain

    T_common(U,V;D) <= C q^2 h^4/(U sqrt(V)) log^9(2h).           (3)

For U<=h^(4/5) use (1). For U>h^(4/5), V>=U and (3) is O(q^2 h^(14/5) log^9(2h)). Sum dyadic pairs to prove the second assertion. The exponents in (2) and (3) are both below 3 even with their logarithms.

## 4. Both shortest sign cuts singleton: a proved common-exposure subcase

Take p of minimum active primitive weight and q of minimum active primitive weight independent of p (choose any ties). A23 section 1 proves their oriented positive corners minimal: if another independent primitive corner dominated the q-corner, its weight would be smaller by genericity; if the p-corner dominated it, subtracting p strictly decreases q's weight because their common i-coordinate is negative, contradicting shortest independent weight. The p-corner argument is even simpler.

For either relation d, choose the other independent relation e. Ratios e_l/d_l are distinct because all two-row determinants are nonzero. A coordinate l in a sign group of size 3 is redundant if its ratio is between the other two. If a crossing pair i,j avoids l, the corner x=c(d)+(h+1-w(d))e_l is a witness. Indeed any competitor dominated at x-e_j has its coordinate inequalities away from l dominated by c(d), strictly at j. In the plane the ratio of competitor to d is an affine function of e/d. Interpolate at the sign-group extremes to obtain domination at l too, contradicting minimality. This is the A23 redundant-coordinate construction specialized to four coordinates.

Suppose both sign cuts are 1/3. If the singleton is the same coordinate, its three crossing edges contain at most two forbidden edges in total (one redundant coordinate from each relation). If singletons differ, the common edge joins the two singletons. For p's group of three, the other singleton (of q) has ratio q/p of sign opposite to both other ratios in that group, so it cannot be the redundant coordinate; symmetrically p's singleton is not q's redundant coordinate. In both cases some common edge avoids each redundant coordinate. Orient both relations negative at the same endpoint and apply the witness construction. This proves common exposure regardless of the total number of active classes.

## 5. Precise residual lemma and finite evidence

**Conjecture (common-exposure lemma for k=4).** Every generic saturated rank-two lattice of zero-sum relations of a distinct four-tuple, with at least two independent directions of weight <=h, has a common exposed pair (as in section 3). It suffices to prove this when at least four primitive sign classes are active (A23 already treats exactly 2 or 3); and, by section 4, when at least one of the two shortest independent directions has a 2/2 sign cut.

If the conjecture holds, the combined bound O(q^2 h^(14/5) log^11(2h)) for all rank-two tuples with prescribed D, together with A4's uniform popular lower bound Omega(q^3) and the absence of rank >=3 for four distinct coordinates, proves q0(h,4)=O(h^(14/5) log^11(2h)). This implication is rigorous; the conjecture itself is not established.

The stronger claim that the two shortest independent directions themselves always have common exposure is FALSE, even without zero or equal absolute active row values. For h=40 take u=(10,5,-13,-2), v=(18,22,-25,-15), normal a=(161,16,130,0). Cross product of their first three coordinates is a_1,a_2,a_3 as above, of gcd 1. The unique shortest sign class has coefficients (2,-1), weight 13, and shortest independent class (1,0), weight 15. They share no exposed ordered pair. Yet E_(0,1) (zero-based indexing) contains (-2,1) and (-4,1), which are independent. This example has nine active sign classes and no coordinate zero or tied absolute values among primitive directions of weight <=41. It specifically refutes the stronger shortest-pair assertion under active genericity; the stronger rectangular generic condition can be treated separately. The exact enumeration is reproduced below.

[common_exposure68.py](../sims/common_exposure68.py) uses Cramer's rule to enumerate all coefficient pairs of weight <=h+1; tests saturation by gcd of minors, and distinct coordinates by the cross normal. For each oriented corner, fix its positive j threshold z; the remaining coordinate y ranges over an integer interval. Every eligible smaller threshold covers another interval, so existence of an uncovered integer is an exact exposure test. Independent literal enumeration of degree-(h+1) points checks the interval algorithm. The seed 222, h=40, 100000 trial run retained 5846 generic (no zero/tied absolute active row values) saturated bases. All 5846 had some independent common exposure, including 19 where the shortest two failed. First 100 retained bases cross-checked against the literal algorithm. Sampling is finite, not an exhaustive theorem and not evidence for a new original count.

No novelty priority claim beyond the explicit comparison with the pinned repo proofs. Next: prove or disprove the residual lemma, especially 2/2 cuts, or give an independent multi-class arithmetic route. No need to rerun the previous generic k>=5 proof.
