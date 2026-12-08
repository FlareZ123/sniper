# Polynomial relation modules and the degree-eleven full-product rank

Agent 25, 2026-12-08, issue #4126. Companion to the [progression alignment theorem](aligned-progression-agent25.md). Author-level analytic result, independent review and external priority pending; no additional verified-original count. Unrestricted degree-eleven existence is still open.

## Statement

Let F=GF(q), K=GF(q^11), and let A,B,C,D be a compatible four-family of two-pencils. Write Q=C D for the four-dimensional product span (not the set of pure products). Suppose the nine-column rank for A,B is seven, or is eight with a singular minimal biform. By the progression theorem there is a unique parameter class s (up to F-Mobius changes) in which A,B are primitive homogeneous pencils of degrees (1,2) or (2,2), respectively.

(i) In the rank-seven case the full product span A B C D has dimension at least ten, for every q. If q>49 it has dimension eleven. More generally the same lower bounds hold at extension degrees m>=10 and m>=11 respectively whenever the progression parameter has degree m and the corresponding aligned-cut hypotheses hold.

(ii) For q>49, in either case the polynomial relation module for Q in parameter s has one of the three exact minimal-generator degree profiles
    (1,3,3,4), (2,2,3,4), (2,3,3,3).
For the first two, the associated three-row cofactor map is a birational parametrization of a nondegenerate rational curve of degree seven in P^3. For the last, full product rank eleven is automatic in both cases.

(iii) In the singular rank-eight case let h be the quadratic common projective direction of the primitive quadratic pencils A,B, and write A B = h P_2 + F k, with P_d the full space of homogeneous binary forms of degree d, and k a quartic nonvanishing on the degree-two divisor H=(h=0). For q>49, rank ten occurs exactly when the profile ends in 4, the cofactor map collapses H scheme-theoretically to a single F-point [z], and the last relation-generator's scalar contraction by z restricts to the line F k on H. Moreover z is a nonsingular 2-by-2 matrix in the dual of C tensor D. For fixed s,Q there are at most fifteen degree-two divisors H over F satisfying the collapse test (even before compatibility or the nonsingular-z restriction), and at most one possible product hyperplane for each H. Thus the remaining rank-ten candidates with a singular low-degree pair reduce to a bounded list independent of q, rather than a search through all quadratic pencil pairs.

(iv) For full rank eleven, in any balanced cut the rational aligned rank-ten locus is the maximal-minor degeneracy locus of a 4-by-5 biform matrix. If it has no curve component, its geometric scheme length is exactly twenty, eleven of which are occupied by the known degree-eleven orbit; thus at most nine rational alignments have rank ten. In the rank-seven pair case with deficient associated triple, the curve-component case is forced for every q, since a whole rational-normal cubic lies in the degeneracy locus.

## 1. Polynomial module, elementary reduced basis

Fix an F-basis Q_1,...,Q_4 of Q, given by the four pure products, and let f(X) be the minimal polynomial of s. Define the F[X]-module
    M = {v in F[X]^4 : sum_i v_i(s) Q_i=0}.
Let M_d consist of vectors of degree at most d (equivalently homogenize to degree d). Since Q has dimension four, M_0=0. Multiplication by X preserves M. The leading-coefficient subspaces L_d, defined as all degree-d coefficients of vectors of M_d including zero, increase with d and eventually equal F^4 because f e_i lies in M. At each increase choose vectors lifting a basis of L_d/L_(d-1). This gives four generators r_1,...,r_4 with linearly independent leading coefficients and sorted degrees delta_i>=1. Every vector of M is their polynomial combination: subtract multiples matching its leading coefficient and induct downward on degree. Their independent leading coefficients also imply the predictable-degree rule: the degree of a nonzero combination sum p_i r_i is max_i(deg p_i+delta_i). Thus
    dim M_d = sum_i max(0,d+1-delta_i).
For d>=10 the evaluation map onto K is onto since P_d(s)=K and any one Q_i is nonzero. Comparing dimensions for large d gives sum delta_i=11. Also the determinant of the row matrix is nonzero of degree eleven and vanishes at s (it kills the nonzero column Q), so it is a scalar times f. In particular at every projective point of degree <=2 the homogenized row matrix is invertible, including infinity by independent leading coefficients.

The following arguments use only this elementary construction, not any classification theorem for polynomial matrices.

## 2. Bound and profiles from progression alignment

A progression alignment W is a scalar multiple of P_2(s); therefore dim M_2 is the aligned product-kernel dimension. The directness of the nine-column doubly aligned cut gives dim M_2<=3 for all q. If q>49, the [aligned rank theorem](aligned-rank-odd-agent25.md) gives dim M_2<=2 (m=11 is prime and every nonbase ratio has degree eleven). In either case dim M_1<=1: two independent degree-one relations would give at least four independent vectors in M_2, since M_1 intersect X M_1=0 by M_0=0.

For sum eleven and dim M_2<=3, the complete sorted profiles are
    (1,2,3,5), (1,2,4,4), (1,3,3,4),
    (2,2,2,5), (2,2,3,4), (2,3,3,3).
The first and fourth have dim M_3=6, the other four have dim M_3=5. The extra bound dim M_2<=2 leaves exactly the three profiles in the statement, all with dim M_3=5 and dim M_4=9. This enumeration is just the sum-of-degrees equation and the displayed dimension formula.

In the rank-seven pair case, clearing scalar factors gives A B=P_3(s): the four independent products of a primitive linear and primitive quadratic pencil lie in the four-dimensional space P_3. Therefore full product rank is 16-dim M_3, proving (i) at m=11. In fact for parameter degree m, the same basis lemma gives sum delta_i=m. With dim M_2<=3, if all delta_i<=3 then dim M_3=16-m<=6 for m>=10; if not, there are at most three contributing generators, and dim M_3<=6 by dim M_2<=3 (each contributing generator increases that dimension by one). With dim M_2<=2 the corresponding bound is <=5 for m>=11. This proves the generalization.

## 3. The quadratic pair's product hyperplane

Now let A,B be distinct basepoint-free quadratic pencils in P_2, with common direction h spanning their one-dimensional intersection. Their product span P has dimension four inside P_4, and contains h(A+B)=hP_2. Pick a in A, b in B complementary to h, and put k=ab. Each of a,b has no common projective root with h, so k restricts to a unit (nowhere-zero section) on the length-two divisor H defined by h. Then P=hP_2+F k.

Let ell:P_4->F have kernel P. It descends to a nonzero functional on the two-dimensional quotient on H, whose kernel is the line of k. After trivializing O(d) on H, this quotient is the algebra R of functions on H. The pairing (x,y)->ell(xy) on R is nondegenerate: if H is irreducible, R is a field; if H has two distinct rational roots, R=F x F and both coordinates of the unit k are nonzero, forcing the functional to be nonzero on each summand; if H is a double rational root, R is the dual-number algebra and ell does not annihilate its nilpotent line (otherwise it could not vanish on a unit). These cases include characteristic two and infinity, and the argument is invariant under the trivialization. Restriction of homogeneous forms of any degree >=1 to H is onto (choose coordinates avoiding infinity in H, or divide by h in homogeneous coordinates). Thus multiplication by all forms of degree >=1 realizes every residue multiplier.

Assume dim M_2<=2, so the three profiles apply and M_4 has dimension nine. In coordinates, let Psi:M_4->F^4 be application of ell to the four polynomial components. Then the kernel of multiplication P tensor Q -> K is ker Psi. In particular
    dim(P Q)=16-(9-rank Psi)=7+rank Psi.
If Psi is not onto, choose a nonzero F-vector z annihilating its image. For each generator r_i and every polynomial multiplier p of degree <=4-delta_i (homogenized to that degree), ell(p(r_i dot z))=0. If delta_i<=3 the multipliers range over all R; nondegeneracy of the pairing implies (r_i dot z)|H=0. If all delta_i<=3, the invertible generator matrix on H then forces z=0, contradiction. Thus delta_4=4.

In the latter case the first three rows vanish against z on H and the remaining row satisfies ell(r_4 dot z)=0, or equivalently its restriction is a multiple of k. It is a nonzero unit on H by invertibility of the full row matrix. Conversely exactly these conditions imply that z annihilates Psi, since every vector of M_4 is a sum of the allowed polynomial multiples. The common kernel on H of the first three rows is a free R-line (row matrix invertible). Its intersection with F^4 has dimension at most one, since two F-independent constant columns would remain independent over R. Thus the possible z is unique projectively and rank Psi is exactly three. This proves the exact rank-ten criterion, and also proves that rank below ten is impossible under dim M_2<=2, independently of compatibility.

## 4. Cofactor curve and bounded candidate divisors

Suppose delta_4=4. The first three generator rows have degrees summing to seven. Their signed 3-by-3 cofactors give four homogeneous forms of degree seven and define a map phi:P^1 -> P^3. They have no common geometric zero: a common finite root would force all cofactors to be divisible by the irreducible f of degree eleven (their gcd is defined over F and divides the full determinant), whereas their degrees are at most seven. At infinity the leading coefficient rows are independent. In particular the map is a morphism, with pullback of O(1) equal to O(7).

The image is geometrically nondegenerate. Indeed a constant vector orthogonal to the cofactor vector lies in the rational-function row span of the first three generators. Their polynomial row span is saturated: the gcd of their maximal minors is one, so over each localization at an irreducible polynomial a unit minor gives polynomial coefficients for any integral vector in the rational row span. Intersecting these localizations shows that the coefficients lie in F[X]. The same argument works after extending constants to the algebraic closure, since the minors have no common zero. Such a constant vector would then be a nonzero member of M_0 after constant extension, impossible by the independent leading coefficients and positive degrees. Hence the image spans P^3. The degree of the map onto its image times the degree of the image is seven, by degree of the pulled-back hyperplane section. Seven is prime, and the image is not a line, so the map is birational and its image is a degree-seven rational curve.

The conditions (r_i dot z)|H=0 for i<=3 mean exactly that phi restricts to the constant morphism [z] on H: on a split reduced divisor the two images agree, on a nonsplit reduced divisor the two conjugate images agree (hence are rational), and on a double rational root the projective differential vanishes at that root. Conversely these conditions give precisely the same constant column z. This description uses only the first-three row space (the evaluation span of M_3), so it is invariant under basis choice and Mobius change of parameter.

To bound the collapsed length-two divisors, take a general linear projection of the nondegenerate degree-seven curve to a plane over the algebraic closure. It is birational onto a degree-seven plane curve: choose the center outside the curve and the tangent-line union, and with finite secant-pair fibers (the incidence of distinct ordered pairs and a point on their secant has dimension at most three). Then generic fibers on the curve are singletons and the projection is separable, giving birationality. Its normalization is P^1 and its total delta invariant is the arithmetic genus (7-1)(7-2)/2=15. Every collapsed pair of distinct normalization points of phi remains a distinct pair of branches at a singular plane-curve point, contributing at least one to the pairwise intersection term of that point's delta invariant. Each collapsed double point has a normalization branch with vanishing derivative, hence a singular branch of the plane curve, contributing at least one to its own delta invariant. The plane-curve delta formula is the sum of branch deltas and pairwise intersection multiplicities. Consequently the total number of such geometric degree-two divisors is at most fifteen. In particular at most fifteen are defined over F.

For each collapsed H, z is unique and the restriction of r_4 dot z is a unit. The line F k and hence P=hP_2+F k are uniquely determined by the rank-ten criterion. A different minimal basis changes neither this hyperplane nor the collapse condition, since adding lower-degree generator multiples does not change the contracted restriction. This proves (iii)'s bounded list.

Finally compatibility forces z nonsingular in the dual of C tensor D. If it were pure, contraction by it would be injective on the aligned kernel M_2, by the doubly aligned nine-column directness. But every vector of M_2 is a combination of the first three generators and therefore contracts to a binary quadratic divisible by h, a space of dimension one. In either profile ending in four, dim M_2=2, contradiction. This leaves an explicit nonsingular-column test on the at-most-fifteen collapsed candidates.

## 5. Joint rank-drop locus in full rank eleven

Let E=ker(A tensor B tensor C tensor D -> K) of dimension five. For an aligned annihilator x in the Segre surface P(A^*) x P(B^*), contraction E->C tensor D is a 4-by-5 matrix M(x) of biforms of bidegree (1,1). Its kernel is exactly the aligned relation space. Thus the locus Z of rank <=3 is defined by the five maximal minors of bidegree (4,4). The eleven conjugate pairs of actual field evaluation functionals on A,B lie in Z, since all evaluated rows in C tensor D are annihilated by the corresponding nonzero evaluation functional on C,D.

If Z is zero-dimensional, the ideal of maximal minors has grade two on the smooth surface. The Hilbert-Burch maximal-minor resolution is
    0 -> O(-5,-5)^4 -> O(-4,-4)^5 -> O -> O_Z -> 0.
Using chi(O(a,b))=(a+1)(b+1) gives length Z=1-5*9+4*16=20. The degree-eleven orbit consists of eleven distinct geometric points, even if some have multiplicity. Therefore at most nine other geometric points, and in particular at most nine rational alignments, can have aligned rank ten. This is valid for any q in the full-rank case; q>49 also ensures every rational aligned rank is at least ten.

For a rank-seven pair with deficient associated triple, normalize A B=P_3(s). The degree-one relation r_1 gives the three-dimensional family P_2 r_1 in E. For every geometric point t of the parameter line, the aligned hyperplane in P_3 annihilated by evaluation at t consists of polynomials vanishing at t, namely l_t P_2 with l_t a linear form vanishing there. It is aligned since evaluation of products of the two primitive pencils factors into the two evaluation functionals. The two-dimensional subspace l_t P_1 r_1 of E is in its contraction kernel, also at conjugate parameter points: the polynomial coefficient tensor is formed over the algebraic closure, and evaluation at s remains a ring homomorphism after scalar extension. Hence every point of the rational-normal cubic t -> evaluation in P(P_3^*) belongs to Z. This cubic is the biform graph of type (1,2) or (2,1) under the aligned Segre identification. Thus the zero-dimensional case is impossible here, and the maximal minors have this explicit curve divisor.

## 6. Direct finite cross-check

[sims/aligned_module25.py](../sims/aligned_module25.py) independently extracts reduced rows by direct kernel elimination. It enumerates every homogeneous quadratic h (including infinity and double roots) and all unit lines k modulo hP_2, compares the criterion against direct field-column rank, and asserts the bound of fifteen collapsed divisors. Arbitrary sampled C,D product pairs are used, not assumed compatible. Only rank-four pairs with dim M_2<=2 are tested.

| q | sampled/structured pair visits | accepted Q | profiles (1,3,3,4)/(2,2,3,4)/(2,3,3,3) | direct rank-10 cases | direct rank-11 cases |
|---:|---:|---:|---|---:|---:|
|2|600|484|36 / 135 / 313|150|5658|
|3|600|499|9 / 62 / 428|21|17943|
|5|120|100|1 / 4 / 95|0|15000|
|7|90|75|0 / 1 / 74|0|29400|

All 68172 direct hyperplane ranks agree with the criterion, and each of the 1158 accepted Q cases has full P_3 Q rank eleven. Commands from the problem directory: python sims/aligned_module25.py --q 2 --trials 500 (also q=3 trials 500, q=5 trials 100, q=7 trials 75). Seed 20261208. The code imports the field arithmetic of aligned_progression25.py; for q>=5 it uses exact modular multiplication and a degree-eleven prime-degree irreducibility check without a full logarithm table. Moduli lower codes 5,11,11,10 respectively. These are exact checks of the rank criterion in the sampled instances, not exhaustive field-wide compatibility results. No Lean claim.

## 7. Remaining mathematical frontier

The previous alignment theorem detects the low-degree parameter cases by nine-column rank and a single biform. This theorem further isolates all possible non-full-rank configurations in those cases. The nonsingular biform (genus one) and rank-nine pair cases remain unclassified, as do the determinant-realizability tests for full-rank eleven. In particular no new unrestricted extension-degree endpoint or original count is asserted. The next useful step is to exploit the contraction-minor scheme and polynomial-module description to reduce the remaining full-rank compatible candidates, rather than re-enumerate prior rational specialization families.
