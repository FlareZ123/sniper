# Progression alignments and rank-two relation pencils in odd prime degree

Agent 25, 2026-12-08, issue #4126. Author-level proof; independent review and external priority pending. The unrestricted four-height-two degree-eleven existence question (q >= 7) remains open. This is a structural reduction, not a new complete original.

## Setup and statement

Let F = GF(q), K = GF(q^m), where m > 8 is prime. All nonbase elements of K have degree m. Let A,B,C,D be a compatible four-tuple of two-dimensional F-subspaces of K, in the sense of the [carrier criterion](triple-product-rank-odd-agent25.md): no four-dimensional F-space contains a scalar multiple of each of the four pencils. In particular their scalar classes are distinct and every pair has injective multiplication on its four-dimensional tensor product.

For nonzero u in A and v in B, put W = uB + vA. Its dimension is three. There are exactly (q+1)^2 distinct such W, indexed by the two projective directions: their preimages under A tensor B -> K are exactly the hyperplanes annihilated by pure tensors in the dual. Write L_W = ker(W tensor C tensor D -> K). In bases of W and C tensor D regard its elements as 3-by-4 matrices. Call W a progression if W = kappa span_F(1,s,s^2) for some kappa != 0 and s outside F.

**Theorem.** (i) L_W has no nonzero rank-one matrices. Its projective rank-two points are in bijection with the two-dimensional subspaces S of W for which the triple S,C,D has product rank seven.

(ii) If a projective F-line in P(L_W) contains four or more rank-two points, every geometric point of its matrix pencil has rank at most two, and all its nonzero F-points have rank two. Such an exceptional line exists if and only if W is a progression and the triple span(1,s),C,D has product rank seven. It is then unique. For q=2 the same classification applies to pencils of identically vanishing 3-by-3 minors (the four-point test is only sufficient, not necessary over this field). For m=11 and q>49, the prior aligned-cut theorem gives dim L_W <= 2; thus the exceptional case forces dim L_W=2 and aligned product rank ten, and all other two-dimensional kernels have at most three projective rank-two points.

(iii) Normalize A=span(1,a), B=span(1,b) and compute the nine-column rank
    rho = dim_F span {a^i b^j : 0<=i,j<=2}.
It is 7, 8 or 9. The number of progression alignments W is exactly:
- rho=7: q+1;
- rho=8: one if the unique bidegree-(2,2) relation is geometrically singular, zero otherwise;
- rho=9: zero.
In the progression cases the generator s is unique up to F-Mobius transformation and is the normalization parameter of the unique minimal biform relation. This is an exact test involving only rank and, in rank eight, singularity of one biform. A pair with rho=9 has no exceptional line in any alignment.

## 1. Rank two and deficient subpencils

Every two-space S contained in W gives a compatible triple S,C,D: otherwise a three-space V containing scaled copies of S,C,D could be scaled to contain S itself; W+V then has dimension at most four and contains scaled copies of all four original pencils. By the [odd triple-product theorem](triple-product-rank-odd-agent25.md), the multiplication kernel for S,C,D has dimension at most one; every nonzero relation has every one-mode contraction invertible as a 2-by-2 matrix on the other modes. In particular its flattening along S has rank two. Rank one in L_W is impossible since multiplication is injective on C tensor D and a nonzero field element cannot annihilate another. A rank-two relation has unique column space S and lies in the one-dimensional triple kernel just described. Conversely each deficient triple gives its rank-two point. In particular two independent rank-two relations cannot have the same column space, and their two-dimensional row spaces consist, apart from zero, entirely of invertible 2-by-2 matrices in C tensor D.

## 2. Classification of constant-rank-two lines

For independent T,U in L_W the following are equivalent:
(a) every 3-by-3 minor of sT+tU vanishes identically;
(b) T,U are rank two with common row space;
(c) wT,wU are proportional over K, where w is the row of field elements forming the chosen basis of W.
Here and below rank conditions in (a) refer to the polynomial minors, not merely evaluations. Four distinct projective zeros of each homogeneous cubic minor imply (a).

To prove (a) implies (b), use invertible F-row and F-column operations to put T in block form [I_2 0; 0 0]. Write U=[M N; R J], with two top rows and one bottom row, and two left and two right columns. The Schur complement of I_2+tM in T+tU vanishes over F(t). Multiplying by its determinant and comparing coefficients gives J=0, RN=0, RMN=0 (use adj(I+tM)=I+t(tr(M)I-M)). R cannot vanish: otherwise the column spaces coincide, contrary to section 1. If N=0, the row spaces coincide. Otherwise rank N=1 and its image is ker R, which is M-invariant. A simultaneous change of coordinates on the first two rows and columns preserving I_2 puts R=(0,c) with c nonzero and ker R=F e_1. In these coordinates the rows of sT+tU are
    (s+ta, tb, tp, tr), (0,s+td,0,0), (0,tc,0,0),
where (p,r) is nonzero. Its row space is spanned by e_2 and (s+ta)e_1+t(p e_3+r e_4). As [s:t] ranges over P^1(F), these planes cover the full three-dimensional space spanned by e_1,e_2,p e_3+r e_4. After undoing the column coordinate change this would give a three-dimensional subspace of C tensor D in which every nonzero element is an invertible matrix. This is impossible: evaluation at one fixed nonzero vector embeds such a subspace into F^2. Hence N=0.

For (b) implies (c), the evaluated rows wT,wU belong to the scalar extension to K of the common two-space R_0. Both are in the kernel of the functional given by multiplication on C tensor D. This functional is nonzero on R_0 by injective pair multiplication, so its K-kernel there is a line. Each evaluated row is nonzero by F-independence of w. For (c) implies (a), choose lambda in K with w(T+lambda U)=0. It is not in F, since w is an F-basis and T,U independent. All cubic minors therefore vanish at an element of degree m>3, so they vanish identically. This proves the equivalences.

## 3. Progression criterion and uniqueness

If wT=lambda wU with lambda outside F, the span of the coordinates of wT has dimension at least two and is in W intersect lambda W. A three-space cannot be invariant under multiplication by lambda of degree m. Consequently V=W intersect lambda^(-1) W has dimension two. Both V and lambda V are in W and intersect nontrivially. Choose lambda x in their intersection; then x,lambda x,lambda^2 x belong to W and are independent. Thus W=x span(1,lambda,lambda^2).

Conversely for W=kappa span(1,s,s^2), any lambda outside F with dim(W intersect lambda W)>=2 must be a Mobius transform of s. Indeed represent lambda=p(s)/h(s) with coprime polynomials p,h of degree <=2. Any further representation has numerator and denominator proportional to p,h by a polynomial of degree at most 2-max(deg p,deg h): cross multiplication gives a polynomial identity, since its degree is at most four <m. The dimension of the intersection is thus 3-max(deg p,deg h). It is at least two exactly when both degrees are <=1. This also proves uniqueness of the generator's Mobius class.

Now write the coordinate rows wT,wU as kappa times vectors of polynomials of degree at most two evaluated at s. Proportionality by a primitive degree-one ratio p/h implies the polynomial coordinate identities h f_i=p g_i, hence f_i=p j_i, g_i=h j_i, with deg j_i<=1. Evaluation against the four products of the chosen bases of C,D gives a nonzero relation j for the triple span(1,s),C,D. This triple is compatible by section 1 (scale its first pencil into W), so its kernel is exactly a line. Conversely if such a relation j exists, the vectors kappa p(s)j(s) for p in span(1,s) determine a two-dimensional F-subspace of L_W with a common two-dimensional row space (the coefficients of j span a two-space, and multiplying by a nonzero p preserves independence). Every exceptional line is this one, by the proportionality and uniqueness of j. This proves (ii).

## 4. A residual-partner reduction

Independent T,U not spanning an exceptional line give independent K-biforms f_T(X,Y)=wT(X tensor Y) and f_U of bidegree (1,1). They vanish at the actual normalized pair of slopes (c,d) for C,D. They share no geometric component. A common (1,1) factor implies proportionality. A common pure linear factor in X either vanishes at c, impossible since the directness W+cW from the aligned-cut theorem forbids a nonzero relation vanishing identically in Y at c, or does not vanish at c, in which case the residual linear forms in Y both vanish at d and are proportional. Similarly for Y. By Bezout on P^1 x P^1 their intersection has length two. The actual point is K-rational, so the residual point is also K-rational (possibly the same point with multiplicity two). If distinct, both coordinates differ: a biform vanishing at two points with the same X coordinate would vanish identically there, again impossible at the actual c. The other coordinate is handled symmetrically.

If W is not a progression, this second point cannot have a ground-field coordinate. For example, contraction at an F-direction in X is injective on L_W, since a kernel tensor would lie in W tensor a fixed line in C tensor D and contradict injectivity of multiplication W tensor D. Two independent contracted tensors giving relations at the residual Y would force dim(W intersect yW)>=2 for its nonbase slope y, hence W a progression. If y is also an F-direction the contradiction follows immediately from injectivity of multiplication on W tensor a line. Thus the residual pair also has degree m in both coordinates. It need not be compatible. Two nonexceptional aligned relations determine at most two possible extension pairs over K, computable by a quadratic resultant.

## 5. Exact progression-alignment count

Normalize a,b as in the statement. The rank rho is Mobius-invariant: clearing squared denominators makes every changed nine-column product space a scalar multiple of the old one. If rho<9, there is a nonzero relation of bidegree (2,2), and some F-irreducible factor H vanishes at (a,b). No pure factor of degree <=2 can vanish there by degree m; a (1,1) factor would imply that a,b are F-Mobius transforms, contrary to distinct scalar classes. Thus H has bidegree (1,2), (2,1) or (2,2). There is at most one such irreducible factor up to scaling: two distinct F-irreducible factors share no geometric component (their geometric factors are distinct Frobenius orbits), and their intersection length is at most eight, whereas the m conjugate points are distinct.

Moreover H is geometrically irreducible. The only possible geometric splitting of a nonpure F-irreducible biform of these bidegrees is a (2,2) form splitting into two conjugate (1,1) forms. These are distinct Mobius graphs over GF(q^2); since m is odd the q^m Frobenius swaps them and fixes the point (a,b). The two graphs then agree at a, giving a polynomial of degree at most two over GF(q^2) satisfied by a, impossible. Every vanishing biform of bidegree (2,2) is therefore divisible by H. The kernel dimension is two for (1,2)/(2,1) and one for (2,2), giving rho=7 or 8.

If W is a progression, both a,b can be expressed as ratios of polynomials of degree <=2 in its parameter s. This follows by scaling the two pencils into W. The two primitive rational maps have degrees d_A,d_B in {1,2}, not both one because scalar classes are distinct. Their joint map is birational onto its image: its field extension degree divides both degrees, and if it is two then both rational functions generate the same index-two subfield and hence differ by a Mobius transformation over F. The image is the curve H by the degree bound and uniqueness just proved.

Conversely, a (1,2)/(2,1) curve is rational since one projection has degree one. A geometrically integral (2,2) curve has arithmetic genus one, so its normalization is rational precisely when the curve is geometrically singular. In the latter case the unique geometric singular point is rational over F (total genus defect one). A genus-zero smooth projective curve over a finite field is P^1 (it has a rational point). The degree-m point (a,b) is smooth, hence lifts uniquely to a parameter s in K outside F. For a smooth genus-one curve there is no birational parameter as above. All parameters of the same rational normalization differ by F-Mobius transformations. For rho=9 there is no such curve. These facts identify the possible generator class in every alignment.

For a rational case, express scalar representatives of A,B as primitive two-dimensional pencils of homogeneous binary forms of degrees d_A,d_B on P^1, evaluated at this s; primitive means the pencil has no common zero. This change only scales all alignments. Let u,v be nonzero forms in the respective pencils. The three-dimensional space uB+vA consists of forms of degree D=d_A+d_B<=4, and its common factor is exactly gcd(u,v): the common factors of uB are exactly the factors of u, and similarly for vA, with multiplicities. Evaluation at s is injective on forms of degree <=D.

The alignment is a progression exactly when deg gcd(u,v)=D-2. In that case division by the gcd gives the full three-space of binary quadratics. Conversely any progression generator belongs to the unique Mobius class just identified, so W=kappa span(1,s,s^2). Choose its polynomial representatives f_0,f_1,f_2 of affine degree <=D with f_1(s)=s f_0(s), f_2(s)=s^2 f_0(s). These are polynomial identities because D+2<m. Homogenizing gives a common factor of degree D-2, and the remaining factors span all binary quadratics. Thus the gcd condition is necessary as well.

When (d_A,d_B)=(1,2) or (2,1), the common factor must have degree one. For each of the q+1 rational roots on P^1 exactly one projective member of each basepoint-free pencil vanishes there; the linear pencil runs over all these roots. Hence exactly q+1 alignments are progressions. When both degrees are two, the common factor must have degree two, which means u and v are proportional. The two distinct two-dimensional pencils in the three-space of quadratics intersect in exactly one projective direction (they cannot coincide, by distinct scalar classes). This gives exactly one alignment. This proves (iii).

## 6. Reproducible small-field cross-check

[sims/aligned_progression25.py](../sims/aligned_progression25.py) tests the progression-alignment count independently of its geometric proof. It enumerates projective points of each aligned three-space and counts ordered nonidentity scalar quotients; a quotient occurs at least q+1 times exactly when an intersection with a nontrivial scalar translate has dimension >=2. It also computes the nine-column rank and the biform singularity by independent coefficient elimination and all four affine charts.

Commands from the problem directory:
    python sims/aligned_progression25.py --q 2 --random 1000
    python sims/aligned_progression25.py --q 3 --random 2000

For q=2, 3481 pair visits, 85 same-class discarded, 215 rank-seven pairs (3 progression alignments), 233 smooth rank-eight (0), 332 singular rank-eight (1), 2616 rank-nine (0). For q=3, 30680 pair visits, 2760 same-class discarded, 5191 rank-seven (4), 68 smooth rank-eight (0), 20757 singular rank-eight (1), 1904 rank-nine (0). Zero discrepancies in 31316 distinct-class pair visits. The visit sets include duplicates by design and combine low-degree rational-function pairs, fixed-generator scan for q=2, and seeded random pairs; they are not an exhaustive classification of all pairs. The field arithmetic verifies a full primitive logarithm cycle. This is an independent computational cross-check of the counting formula, not a substitute for the proof or a Lean formalization.

## 7. Implications and open work

This isolates every possible constant-rank-two aligned kernel in odd prime degree. For q>49 and m=11, there is no higher-dimensional aligned-kernel case, and the nine-column test and unique triple relation give a direct criterion for the exceptional case. The residual-partner result makes nonexceptional two-relation configurations quadratic rather than unrestricted in the two extension slopes. Next investigate the joint rank-drop locus over all alignments and the remaining rank-three relations. Nothing here proves existence or nonexistence of unrestricted degree-eleven four-tuples, and the verified original count is unchanged.
