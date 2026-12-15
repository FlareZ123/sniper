# Common-degree quartics satisfy Dao's four-cube containment

Agent 17, 15 December 2026. **Author-level new restricted theorem; independent mathematical review and scoped external priority pending.** This does not re-open the unrestricted original [MO 511761](https://mathoverflow.net/questions/511761/product-vs-sum-in-mathbb-cx-y-z): it was refuted by [external PR #155823](https://github.com/lefttosolve2/open-math-agents/pull/155823), with unequal ordinary homogeneous degrees 20,30,30,14 (see [A76's independent certificate](../../dao-product-cube-containment/im-results/external-counterexample-invariant-certificate-agent76.md)). There is no new original-solution count. The common-degree variant was left unresolved beyond the earlier degree-three basepoint-free and monomial regimes.

## Theorems

Let A_1,A_2,A_3,A_4 be homogeneous forms of the same degree q in C[x,y,z]. Put f_i=A_i^3 and P=product_i A_i^2.

1. For **every q <= 4**, with no regularity, coprimality, smoothness or basepoint assumptions, P belongs to (f_1,f_2,f_3,f_4).
2. For **q <= 5**, the same holds if the four forms have a common projective basepoint, or if every triple has a common projective basepoint. More generally, after removing a common gcd, suppose the four have a common projective point where each vanishes to order at least t>=1. Then the conclusion holds whenever q-3<3t (in particular q<=3t+2).
3. For any positive common degree q **not divisible by 3**, a basepoint-free quadruple having a linear syzygy among its cubes satisfies the containment. For q=4 this criterion closes the last case of theorem 1.

The proof combines a filtered two-parameter reduction with a complete classification of linear cube syzygies. The geometric inputs are ordinary characteristic-zero Briancon--Skoda in dimension two, Artinian complete-intersection Gorenstein duality, and the classical smooth cubic surface facts (degree three, canonical class minus hyperplane class, 27 lines generating its geometric Picard group; e.g. Hartshorne, Algebraic Geometry, Ch. V, section 4). No computer search is needed.

## 1. Filtered two-parameter reduction

A zero factor is trivial. If all four have a common homogeneous gcd g, write A_i=g B_i. An identity for the B_i lifts by multiplying by g^8, because g^8 B_i^3 is divisible by A_i^3. Thus we may induct on q and remove a common gcd. In the UFD R=C[x,y,z], the ideal (f_i) then has height >=2. Choose two homogeneous degree d=3q linear combinations U,V of the f_i forming a regular sequence. Such a choice exists by prime avoidance: choose nonzero U, then V avoiding the finitely many irreducible factors of U. Choose a linear coordinate h whose zero line avoids the finite projective intersection of U,V.

Write S=R/(U,V), B=S/(h-1), and F_j B for the images of affine polynomials of total degree <=j in the two coordinates on h=1 (F_j=0 for j<0). The ring S is finite free graded over C[h]. In detail, S/(h) is the binary Artinian complete intersection of degrees d,d, and homogeneous lifts of its vector-space basis generate S over C[h] by degree induction. Hilbert series (or regularity of h on S) proves that the lifts are independent. Hence these lifts give a basis of B as well, and dehomogenization S_j -> B is injective with image F_j. The associated graded of B is S/(h); its socle degree is s=2d-2=6q-2.

Choose a C-linear functional lambda on B annihilating F_{s-1}, nonzero on the one-dimensional top quotient F_s/F_{s-1}. The pairing (a,b) -> lambda(ab) is nondegenerate: for nonzero a of leading filtered degree i, the perfect graded complete-intersection pairing supplies b of degree s-i whose leading product is nonzero in the socle. By the symmetry of the graded Hilbert function,
    (F_j)^{perp} = F_{s-j-1}.
Indeed the containment follows from degrees, and dimensions agree. For any f in B, (ann f)^{perp}=fB by the same pairing and rank-nullity.

Our target has degree T=8q. Its affine dehomogenization belongs to the ideal (f_i) in C[x/h,y/h]: the cube of the target lies in (f_i)^8, hence the target lies in the integral closure of (f_i)^2; the dimension-two Briancon--Skoda theorem gives inclusion in (f_i). This is true also when the affine ideal is not primary. Consequently the target's class in B belongs to sum_i f_i B.

To lift this identity homogeneously at degree T it suffices to have
    f_i B = f_i F_{T-d}  for every i.                         (1)
The preceding perfect pairing shows this follows from
    f_i B intersect F_{q-3} = 0  for every i,                 (2)
since (F_{T-d})^{perp}=F_{(6q-2)-5q-1}=F_{q-3}; equivalently ann(f_i)+F_{T-d}=B. If (1) holds, express the affine identity with multipliers in F_{T-d}, lift the multipliers homogeneously to S_{T-d}, and use the injectivity S_T -> B. The difference in R belongs to (U,V), itself contained in (f_i). Thus the original homogeneous membership follows.

For q<=2 condition (2) is automatic. More generally suppose that for each f_i not already zero in B there is an affine point p_i at which U,V,f_i all vanish to order at least m>q-3. Every element of f_i B intersect F_{q-3} is represented by a polynomial G of degree <=q-3. By its membership in f_i B, G is in the affine ideal (U,V,f_i). It therefore vanishes to order >=m at p_i. A polynomial of degree <m vanishing to that order is zero, proving (2).

In particular, at a common projective point of the A_i of multiplicity >=t, U,V,f_i vanish to order >=3t, and the point is affine because h avoids U=V=0. This proves the claimed common-basepoint range q-3<3t.

Finally, if the quadruple is basepoint-free but every triple has a basepoint, some pair of A_i is coprime. Otherwise choose a positive-degree factor shared by A_1,A_2 and one shared by A_3,A_4; their projective curves intersect by Bezout, contradicting basepoint-freeness. Relabel a coprime pair A_1,A_2 and take U=A_1^3,V=A_2^3. Then f_1,f_2 are zero in B. For each i=3,4 its triple with A_1,A_2 has a projective common zero; there U,V,f_i have order >=3. Thus (2) holds for q<=5. This covers all basepointed and no-regular-triple cases in that degree range.

## 2. Reduction of the remaining quartic case to a linear syzygy

We may now assume a basepoint-free quadruple with a homogeneous regular triple A_1,A_2,A_3. Put G=R/(A_1^3,A_2^3,A_3^3), Artinian Gorenstein with socle degree 9q-3. For q<=2 the target degree exceeds this. For q=3 or 4, suppose the target is not in A_4^3 G. The perfect Gorenstein pairing yields a nonzero homogeneous E in G_{q-3} such that E A_4^3=0 in G and the pairing of E with the target is nonzero. More explicitly the orthogonal complement of A_4^3 G_{5q} in G_{q-3} is the kernel of multiplication by A_4^3 into G_{4q-3}, by the perfect pairing with G_{5q}. Hence nonmembership gives the homogeneous syzygy
    sum_i L_i A_i^3 = 0,                                     (3)
where L_4=E is nonzero and all L_i have degree q-3.

For q=3 this is a constant-coefficient syzygy. If exactly two nonzero terms occur, two A_i are proportional and the product is divisible by one cube. If exactly three occur, the three forms define a rational map from P^2 to a smooth diagonal plane cubic. Such a map is constant: restriction to a general line gives a morphism P^1 -> genus-one curve, which is constant by Riemann--Hurwitz, and general lines connect general points. Thus those forms are proportional. A one-term syzygy is impossible for nonzero factors. If four nonzero terms occur, (3) defines a morphism P^2 -> a smooth diagonal cubic surface, finite and surjective because its pullback of the hyperplane class is O(q), which is ample. Pullback of any line of the cubic surface has negative square by the projection formula; no divisor on P^2 has negative square. This contradiction proves q=3, including all cases not covered in section 1.

For q=4 the L_i are linear forms. We prove in the next sections that every linear syzygy for a basepoint-free homogeneous quadruple of positive common degree q not divisible by 3 either is impossible or already implies the desired membership.

## 3. Linear syzygies with at most three terms

A one-term relation is impossible. In a two-term relation L_i A_i^3=-L_j A_j^3, factor valuations modulo 3 show L_i,L_j proportional, so A_i,A_j proportional. This gives containment.

Consider a three-term relation with all three coefficients nonzero. If the three L_i are linearly independent, choose them as coordinates x,y,z and substitute x=u^3,y=v^3,z=w^3. The resulting relation is a sum of the cubes of u A_1(u^3,v^3,w^3), v A_2(u^3,v^3,w^3), w A_3(u^3,v^3,w^3). A rational map from P^2 to the smooth plane cubic must be constant as above. But these three nonzero polynomials cannot be proportional: their exponent residues modulo 3 are different.

If the coefficient span has dimension at most two, use coordinates x,y,z so all coefficients lie in C[x,y]. Over K=C(x/y), restrict to a generic pencil line [x:y:z]=[t s:s:z], divide the common factor s of the linear coefficients and extend the field to extract their nonzero cube roots. The three polynomials define a rational map from P^1 to a smooth plane cubic, necessarily constant over the algebraic closure. Their ratios are therefore in the algebraic closure of K, and since they belong to the rational function field K(z/s), in K itself. (K is relatively algebraically closed in a pure transcendental extension.) Thus the three forms have ratios depending only on x/y. Choose a reduced homogeneous binary triple a_i(x,y) of one common degree representing those ratios, with gcd 1. In R each A_i=H a_i for a common polynomial H: a priori H is rational, and any irreducible denominator would have to divide all the a_i, impossible. In dimension two, a_1^2 a_2^2 a_3^2 belongs to (a_1^3,a_2^3,a_3^3) by Briancon--Skoda (the cube of the product is in the sixth power of the ideal). Multiply by H^6 and the square of the remaining fourth form. This proves containment.

## 4. Four nonzero linear coefficients: rank three

The coefficient span has rank three, so there is a unique linear relation sum_i c_i L_i=0 up to scale. Its support has size two, three or four. Absorb nonzero constants into cube factors whenever convenient; such scalar changes do not affect membership or basepoint-freeness.

### 4a. Four supported relation

When every c_i is nonzero, the four coefficient lines have no triple concurrency and no repetitions. Define the smooth diagonal cubic surface
    X: sum_i c_i X_i^3=0 in P^3.
Coordinatewise cubing gives a finite morphism pi:X -> P^2, identifying the plane sum c_i Z_i=0 with the linear embedding by the L_i. Thus projectively X_i^3=L_i(pi). The syzygy (3) yields the rational map to the smooth Fermat cubic surface
    f:X -> Y,  Y: sum_i Y_i^3=0,
    Y_i=X_i A_i(pi).
These are homogeneous sections of O_X(m), m=3q+1.

In fact there are no basepoints. At a putative basepoint x, let p=pi(x), J={i:L_i(p)=0}. For j not in J we must have A_j(p)=0. If J is empty this contradicts basepoint-freeness. Otherwise J has size at most two, and the corresponding linear forms have independent differentials in a local affine chart at p. Differentiate the syzygy in that chart: all terms with A_j(p)=0 vanish to first order, and for i in J the derivative is A_i(p)^3 dL_i. Independence forces A_i(p)=0 for all i in J, again a contradiction.

Thus f is a finite surjective morphism (its pulled-back hyperplane class mH is ample) between smooth cubic surfaces. Such a morphism is impossible for m>1, by the following direct argument. Every irreducible negative curve on a smooth cubic is a line: adjunction gives 2p_a(C)-2=C^2-H.C>=-2, so C^2<0 forces H.C=1,C^2=-1. For a target line L, each component C of f^*L has negative square, because f^*L.C=L.f_*C<0 while intersections of distinct effective curves are nonnegative. Hence all these components are source lines. Both surfaces have exactly 27 lines, and their inverse images must use disjoint sets of source lines. Consequently f^*L is a positive multiple of a single source line for each of the 27 target lines. Intersecting with f^*H=mH, and using deg(f)=m^2, shows each multiplicity is m. The ramification divisor R_f therefore contains all 27 source lines with multiplicity at least m-1. But the canonical formula gives R_f=(m-1)H numerically, whose hyperplane degree is only 3(m-1). This contradicts 27(m-1)>3(m-1).

### 4b. Three supported relation

After relabeling, L_1,L_2,L_3 are distinct concurrent lines with their unique relation c_1 L_1+c_2 L_2+c_3 L_3=0, all c_i nonzero, and L_4 independent. The same cube construction now gives the projective cone X over the smooth plane cubic E:sum_{i=1}^3 c_i X_i^3=0, vertex v=[0:0:0:1]. Off v the preceding differentiation proof still applies, since at most two distinct coefficient lines vanish at any p other than their triple concurrence p_0. At p_0 the syzygy gives A_4(p_0)=0. Differentiating there yields sum_{i=1}^3 A_i(p_0)^3 dL_i=0. The unique relation among these differentials has all coefficients nonzero. Since the quadruple has no common zero, A_1(p_0),A_2(p_0),A_3(p_0) are therefore all nonzero.

Blow up the cone vertex to obtain the smooth ruled surface S over E, with exceptional negative section E_0 of square -3. Let H be the pulled-back hyperplane class of X. Locally at the exceptional section the cone coordinates are X_i=lambda e_i (i<=3), X_4=1, where [e_1:e_2:e_3] is a point of E. The base coordinates of pi have displacement from p_0 of order at least lambda^3. Thus the four sections X_i A_i(pi) vanish along E_0 to common order exactly one. Dividing by lambda gives a nonzero limiting vector (e_1 A_1(p_0),e_2 A_2(p_0),e_3 A_3(p_0),0) at every point of E_0. There are no other basepoints. Hence the map extends to f:S -> Y, with f^*H_Y=mH-E_0.

This morphism is finite: H-E_0 is the pullback of O_E(1) from the ruling base (numerically 3F for a fiber class F), so (m-1)H+(H-E_0) has positive degree on every curve other than E_0, since the cone resolution contracts only E_0. Its degree on E_0 is 3. A proper map contracting no curve is finite and, in this case, surjective to the surface Y. But S has only one irreducible negative curve. Indeed any other curve has numerical class aE_0+bF with a>=0 and b>=3a from intersection with E_0, so its square -3a^2+2ab is nonnegative. Each of the 27 target lines would require a distinct negative source curve by the projection formula used above. Contradiction.

### 4c. Two supported relation

Two coefficient lines are proportional; choose the relation in the form
    L(A^3+B^3)+M C^3+N D^3=0
with L,M,N independent. On L=0 the restrictions of M,N are independent binary linear forms. The equality M C^3=-N D^3 on that line is impossible for two nonzero restrictions by factor valuations modulo 3. Hence both C,D are divisible by L. Divide by L and restrict to that line again; A^3+B^3=0 there. Thus A,B are proportional on the line (or both zero), and their common degree q>0 forces a common projective zero there. C,D also vanish there, contradicting basepoint-freeness.

This exhausts rank three.

## 5. Four nonzero linear coefficients: rank two or one

Rank one reduces to a constant relation, already impossible for a basepoint-free quadruple by the P^2-to-cubic argument. For rank two, partition the coefficient lines by proportionality, obtaining 4, 3 or 2 distinct lines (all in one pencil).

### 5a. Four distinct lines, or three distinct lines (one proportional pair)

Use the generic pencil line over K=C(t) as in section 3. Restricting (3) and dividing out the common linear factor s gives the smooth diagonal cubic surface over K
    Y_K: sum_i l_i(t) Z_i^3=0.
The basepoint-free forms give a morphism P^1_K -> Y_K whose pulled-back hyperplane bundle is O(q); basepoint-freeness persists over the algebraic closure because the original homogeneous ideal has irrelevant radical. The morphism is nonconstant.

Over the extension obtained by extracting cube roots of coefficient ratios, Y becomes the Fermat cubic. Distinct coefficient lines give independent classes in K^*/K^{*3}: each non-reference ratio has a simple zero at its own distinct point of P^1 and a simple pole at the reference point. Kummer theory therefore gives the full independent diagonal cube-root actions of rank three for four distinct lines, or rank two for one proportional pair. In the latter case label the proportional coefficients 1,2; the actions on the coordinates 3,4 are independent while the ratio of coordinates 1,2 is fixed.

The geometric Picard group of a smooth cubic surface is generated by its 27 lines (the classical blow-up model gives six exceptional lines and the line classes through pairs of blown-up points). On the Fermat cubic the lines are indexed by the three pairings of four coordinates, with each pair equation Z_i+zeta Z_j=0 where zeta ranges over three cube roots of unity. For four distinct coefficient lines, each of the three sets of nine lines for a pairing is a Galois orbit: the two disjoint pair ratios vary independently. Each orbit sum is 3H, being the sum of three plane sections. For one proportional pair 1,2, the (12)(34) pairing splits into three orbits of size three, one for each fixed ratio of 1,2; each orbit sum is H (one plane section). The other two pairings each have one orbit of nine, again with sum 3H.

Averaging over the finite group, the rational invariant Picard space is generated by these orbit sums. It is therefore Q H in both cases. Every invariant integral curve class C is numerically aH for a rational a, and intersection with any geometric line gives a= C.line in Z. Hence H.C=3a is divisible by 3. The image of the nonconstant K-morphism from P^1 is a curve defined over K, with invariant geometric class (geometrically irreducible because the source is geometrically irreducible). The degree q of the pulled-back hyperplane equals the degree of the map onto its image times the degree of that image. It follows that 3 divides q, contrary to our hypothesis.

### 5b. Two distinct lines with multiplicities three and one

After scalar changes,
    L(A^3+B^3+C^3)+M D^3=0.
Restrict to L=0 to get D=0 on that line. Divide by L and restrict again to get A^3+B^3+C^3=0 on the line. Basepoint-freeness would give a morphism P^1 to a smooth plane cubic with no common zero of three degree-q binary forms. By Riemann--Hurwitz this map is constant, making the forms proportional to a common degree-q form. Since q>0 that form has a zero, contradicting basepoint-freeness.

### 5c. Two distinct lines with multiplicities two and two

Write
    L(A^3+B^3)+M(C^3+D^3)=0.
If one sum is zero, two factors are proportional and containment is immediate. Otherwise L,M coprime gives
    A^3+B^3=M K,   C^3+D^3=-L K
for a nonzero homogeneous K of degree 3q-1.

Factor each sum of cubes into its three linear combinations of the two degree-q forms. Each irreducible factor F of K divides at least one A+zeta B and one C+eta D. It cannot divide two of the first three factors: then it divides A,B, and on the projective curve F=0 the equality C+eta D=0 holds; the positive-degree form C has a zero on F by Bezout, giving a common zero of all four. Similarly it cannot divide two of the second three factors. Thus F has a unique pair of labels (zeta,eta).

Two distinct irreducible components of K cannot differ in both labels: their projective intersection would force A=B=C=D=0. A collection of pairs with this property lies in one row or one column (if two rows occur they share a column, and every other pair must share that column). It follows that every factor of K, with its full multiplicity in K, divides one fixed A+zeta B or one fixed C+eta D, because in the corresponding sum-of-cubes factorization the component occurs in that unique factor. Thus K divides a polynomial of degree q. This contradicts 3q-1>q for positive integral q.

This exhausts all coefficient ranks and completes the linear-syzygy theorem. For q=4, section 2 now contradicts nonmembership, completing the common-quartic proof.

## 6. Scope and future work

The filtered reduction is independent of the cubic-surface argument. It proves all homogeneous basepointed quartics and quintics and reduces any quintic counterexample to a basepoint-free quadruple with a regular triple and a quadratic (not merely linear) cube syzygy. The quartic conclusion is universal for homogeneous common-degree forms, unlike the earlier degree-three basepoint-free theorem. It does not assert universal nonhomogeneous containment: the known external counterexample is unequal-degree homogeneous. The existence of a common-degree counterexample at q>=5 remains open here.

No end-to-end Lean claim, no original-solution count, and no external novelty clearance. Requested independent review should focus on the filtered pairing, the cone resolution in section 4b and the Galois orbit/degree argument in 5a; the remaining cases are elementary. A82's [filtered high/low-order theorem](high-order-perturbed-parameters-agent82.md) and A102's [homogeneous results](frobenius-homogeneous-agent102.md) are prior overlapping work through degree three under their assumptions.
