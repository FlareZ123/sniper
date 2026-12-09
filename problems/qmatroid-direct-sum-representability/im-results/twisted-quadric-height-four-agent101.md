# Twisted rational covers and trace strips for exact height-four degrees

Agent 101, 2026-12-08; issue #4126. Author-level companion to AJNZ §5 (arXiv:2408.00630v2). This advances the exact field-degree frontier, not a separate original solution. Independent mathematical and priority review requested.

## 1. Statement

Write q=p^h≥5 and n≥4. For each of the base degrees d below, and **every positive integer k**, the rank-one direct sum
U_(1,n)(q) ⊕ U_(1,4)(q), for n=2kd−1 or 2kd, is representable over GF(q^m) **if and only if m≥2n**.

* Odd q≥13: d=(q−1)/2 and d=(q+1)/2. Also d=(q+1)/2 for q=7,11. In particular every odd q≥13 has exact spectrum for n=q−2,q−1,q,q+1.
* Characteristic two: d=2^(h−j) whenever 1≤j<h and 2^j(2^j+1)/2<h. In particular d=q/2 for h≥4. Further, for any proper subfield GF(2^s)⊂GF(2^h), s≥2, d=2^(h−s+1). For square even q≥16 this gives d=2√q, n=4√q−1,4√q.
* Characteristic three: d=q/3 for every h≥4.
* Odd square q=p^(2s), s≥2: d=p^(2s−j) for 1≤j≤floor(s/2).
* More generally for odd q, put r=p^j(p^j+1)/2 with 1≤j<h. The degree d=p^(h−j) works if q>((r−2)2^(r−1)+1)√q+r2^(r−1)+2^r.
* Seven extra exact power-cover seeds (q,d): (5,8), (11,8), (17,12), (19,12), (19,15), (23,16), (25,16).

These sufficient families are additional to the trace/norm semigroup and other constructions in the dossier. They do not claim a complete classification of all heights.

## 2. Transfer lemma and multiplicative closure

Let F=GF(q), E=GF(q²), and bar denote E/F conjugation. Suppose a separable rational function f:P¹→P¹ defined over F has degree d≥2; M∈PGL₂(E) satisfies bar(M)=M^(-1), and the finite projective image S=f(P¹(E)) is disjoint from M(S). Suppose also that the geometric branch values of f and M∘f are disjoint.

The elliptic quadric Q over F becomes P¹×P¹ over E with Galois descent interchanging the two factors. The locus f(u)=M f(v) descends to Q: conjugating coefficients and swapping factors gives f(v)=bar(M)f(u), the same equation. No E-point exists by image disjointness. It is smooth since at a point of the fiber product at least one of the two maps is étale. It is geometrically integral: the Galois closures of the two separable function field extensions over the algebraic closure have disjoint possible ramification loci, so their intersection is everywhere unramified and trivial by Riemann–Hurwitz on P¹. They are linearly disjoint; finite flatness of each cover rules out additional vertical components. The curve has bidegree (d,d), genus g=(d−1)² and hyperplane degree D=2d. It is nondegenerate for d≥2.

Recall the proved curve-to-subspace bridge [elliptic quadric theorem](elliptic-quadric-height-four-agent101.md), Sections 2–3, exact earlier blob 94f07d084e70bab9c6f7219aca8e4f23ea2da190. A nondegenerate curve on Q with no E-points avoids every F-projective line even over the algebraic closure: Q has no F-line and each such line intersects Q in a degree-two scheme whose geometric points are E-rational. For n=D−1 or D, m≥2n+1, the Weil bound guarantees a degree-m place P (q^(m/2)>6g+3). Write H for a hyperplane divisor. The effective-divisor estimate
A_(g−1)+2∑_(j=0)^(g−2) A_j q^((g−1−j)/2) ≤ #Pic⁰(F)/(√q−1)² < #Pic⁰(F)
allows choice of a degree n+g−1 divisor J with ell(J−H)=ell(J+H−P)=0; the two exceptional class degrees are ≤g−1 with at most one equal g−1. Choose an n-dimensional subspace of L(J), and the four-dimensional space of hyperplane forms divided by a fixed one in L(H), with divisor representatives avoiding P. Independent forms b,c have disjoint zero divisors relative to H because their common line misses the curve. A function-field relation ab=a'c forces a/c=a'/b∈L(J−H)=0. A relation after evaluation at P forces ab−a'c∈L(J+H−P)=0, and hence is also trivial. The evaluations are injective (the same vanishings, and deg(H)<m), giving A,B⊂GF(q^m) of dimensions n,4 satisfying bA∩cA=0 for independent b,c∈B. This is precisely the established rank-two direct-sum criterion. It implies m≥2n. Even m=2r≥2n follow directly by taking A in GF(q^r), and B the graph x+θ x^q of a four-dimensional GF(q)-subspace of GF(q^r), where θ is outside that subfield. Thus the spectrum is exact.

In all new examples f fixes 0,∞ and has branch values among 0,∞. These two values belong to S, so disjoint images suffice. To multiply the degree by arbitrary k, precompose with H_k(T)=T^k if p∤k, and T^k+T otherwise. H_k is separable, fixes 0,∞, with possible branch values among 0,∞ (only infinity in the derivative-one case). Therefore f∘H_k has degree kd, is separable, and its image is contained in S while still having all geometric branch values among 0,∞. Same twist M and transfer lemma apply. In particular multiplicity by p is allowed.

## 3. Odd half-degrees: plus

Use f(T)=T^((q+1)/2). Its nonzero image in E is F* union the nonzero trace-zero elements, since that union is the subgroup of order 2(q−1). Write E=F(ω), ω²=ν nonsquare. Seek x,ν∈F with x≠0 and
χ(1−x)=1, χ(ν)=χ(x+ν)=χ(x²+4ν)=−1,
where χ is the quadratic character with χ(0)=0. Put a=1+ω, c=x+ν−1, and
M(z)=(az+1)/(cz−bar(a)).
The matrix has determinant −(N(a)+c)=−x; its conjugate is proportional to its inverse. Also c≠0, because ν=1−x would be square.

For z=t∈F, multiplying numerator by the conjugate of its denominator gives real and ω coefficients
ct²+(c−1−ν)t−1, ct²−2t−1.
Their discriminants are respectively x²+4ν and 4(x+ν). The denominator cannot vanish (its ω coefficient is 1). For z=tω, the coefficients are the negatives of
1+2νt+cνt², cνt²+(c+ν+1)t+1,
whose discriminants are 4ν(1−x), x²+4ν. Again the denominator cannot vanish (real coefficient −1). All four discriminants are nonsquares, so the images are finite with both coordinates nonzero. M(∞)=a/c has both coordinates nonzero as well. This proves image disjointness.

For q≥27 choose x=1−s², s∈F*, excluding x=0,4. At most five values of s are excluded, so this is possible. The three polynomials ν,ν+x,ν+x²/4 are distinct monic linear factors. Expanding their product of (1−χ) over all ν, the linear sums vanish, the pair sums equal −1, and the cubic character sum has absolute value ≤2√q by the Weil bound. The sum is ≥q−3−2√q. At most three roots contribute at most four each; every other contributing ν gives weight eight. Hence at least (q−15−2√q)/8>0 suitable ν exist. The remaining fields q=7,11,13,17,19,23,25 have literal certificates in plusRows of the Lean file. No claim for q=5,9.

## 4. Odd half-degrees: minus

For f(T)=T^((q−1)/2), the nonzero image comprises exactly N(z)=±1. Choose c∈F excluding 0,±1 and A∈F excluding 0,±1,±c²,−c. Choose a∈E with N(a)=A (norm surjective), and use the same M as above. It is invertible and conjugate-inverse because A+c≠0. Its values at 0,∞ have norms outside ±1; numerator and denominator cannot vanish for z with norm ±1.

Suppose N(u)=ε=±1 and N(Mu)=δ=±1. Set t=Tr(au). Comparing numerator and denominator norms gives
(1+δc)t=(δc²−A)ε+δA−1.
The discriminant of the polynomial of au over F is t²−4Aε. For ε=δ=1 and ε=δ=−1 the discriminants are respectively
F1=(c−1)²−4A, F2=(c+1)²+4A.
For the other two sign cases the discriminants are
F3/(c−1)² or F3/(c+1)², where F3=(c²−1)²+4(A+c)².
These identities follow by expansion. If all three F_i are nonzero squares, au would be a root of a split polynomial with distinct roots in F, impossible: an element of F has repeated conjugates. Thus no image meets S.

For q≥139 select c avoiding 0,±1, roots of c²+1, and roots of 5c²±6c+5. At most nine exclusions; these polynomials are nonzero in every odd characteristic. F1,F2 have distinct roots and F3 is squarefree; substitution of each linear root into F3 gives a nonzero scalar times (c±1)²(5c²∓6c+5). Hence all products of nonempty subsets of the F_i are squarefree. Expand ∏(1+χ(F_i)) summed over A. The linear sums vanish, quadratic sums each −1 (leading coefficients squares for F3, negative-square for F1F2 so ≥−1), two cubic sums ≥−2√q and the quartic sum ≥−2√q−1. Total ≥q−3−6√q. At most four roots contribute ≤4 each; each valid sign pattern contributes eight, and at most six prohibited A are then removed. The count is ≥(q−67−6√q)/8>0. All odd prime powers 13≤q<139 are certified by minusRows. This proves the claimed half-minus family; no claim at 5,7,9,11.

## 5. Trace-strip construction

Let q=p^h, and U0⊂F an arbitrary F_p-linear j-space with 0≤j<h. There is a separable linearized polynomial L over F of degree p^(h−j) whose image on F is U0 and whose roots all lie in F. Here is a proof of the required arbitrary-image assertion. Put k=h−j and let P(T)=∏_(w∈U0^⊥)(T−w), orthogonality using the nondegenerate trace pairing F/F_p. This is linearized, by induction adjoining an F_p-basis vector u: P_new=P_old^p−P_old(u)^(p−1)P_old. Write P=∑_(i=0)^k a_i T^(p^i), with a_0,a_k nonzero. The trace adjoint on F is P*(T)=∑ a_i^(p^(h−i)) T^(p^(h−i)), whose image is U0 since ker P=U0^⊥. Compose its input with Frobenius T↦T^(p^k). On F the result agrees with the polynomial
L(T)=∑_(i=0)^k a_i^(p^(h−i)) T^(p^(k−i)).
It is separable of degree p^k with image U0 on F; all p^k roots are already in F. In E the image is exactly the trace strip
S_f={z∈E : Tr_E/F(z)∈U0},
since Tr L=L Tr and both sets have size q p^j (trace surjective, kernel of L of size p^k). Its projective image includes infinity, its only possible branch value.

Choose t∈F\U0, b∈E with Tr(b)=t, v∈F*. Put M(z)=b+v/(z−bar(b)). Then bar(M)=M^(-1). M(∞)=b and its pole bar(b) lie outside the strip. Let U=U0−t, which excludes zero. If z and M(z) both belong to the strip, set x=z−bar(b), s=Tr(x)∈U and s'=Tr(v/x)∈U. Necessarily N(x)=vs/s', by the identity Tr(1/x)=Tr(x)/N(x). Thus x has polynomial T²−sT+vs/s'. If this polynomial splits into distinct F-roots, conjugacy is impossible. It suffices to ensure for every s,s'∈U:
* in characteristic two, the absolute trace Tr_F/F2(v/(ss'))=0 (Artin–Schreier criterion, s≠0);
* in odd characteristic, χ(1−4v/(ss'))=1.

These are sufficient exact trace-strip criteria. Note the splitting test is for distinct roots, not just squares including zero.

In characteristic two with 2^j(2^j+1)/2<h there are fewer than h homogeneous F2-linear conditions on v, so a nonzero solution exists. If K=GF(2^s) is a proper subfield with s≥2, choose U0 a hyperplane of K over F2, t∈K\U0, and nonzero v in the kernel of Tr_F/K; all the trace conditions hold by transitivity. For even h and s=h/2 the degree is 2√q. In odd square q=p^(2s), s≥2, use K=GF(p^s), any j-space U0⊂K with 1≤j≤floor(s/2), t∈K\U0, v∈K* avoiding ss'/4. At most p^j(p^j+1)/2 such values are forbidden, fewer than |K|−1 because |K|≥p^(2j), p^j≥3. Every nonzero element of K is square in F, so all conditions hold.

For general odd p let r0 be the number of distinct products ss', at most r=p^j(p^j+1)/2. Expanding the product of (1+χ) for the corresponding distinct linear polynomials in v, use the Weil bound ≤(i−1)√q for each squarefree degree-i term, also valid for linear terms. The total is at least q−C_r0√q where C_l=∑_(i≥1) binom(l,i)(i−1)=(l−2)2^(l−1)+1. Root contributions are ≤r0 2^(r0−1), and v=0 contributes 2^r0. Thus the stated strict inequality with r (all bounds nondecreasing) guarantees a nonzero v. For p=3,j=1, r=6, the threshold is q>129√q+256, valid for q≥19683. Even h≥4 are covered by the subfield argument; h=5,7 use the explicit strip certificates below. This gives q/3 for every h≥4.

## 6. Exact certificates

The accompanying Lean file sims/TwistedQuadric101.lean encodes quotient-polynomial arithmetic in base p; the irreducibility test checks all monic candidate factors of degree at most half the modulus degree, using their polynomial remainders. For prime fields direct primality is checked. The plus/minus rows verify the precise square/nonsquare and exclusion predicates, and enumerate all required small prime powers (powers of odd primes above exponent 8 exceed the cutoff). The three cutoff declarations verify the strict numerical inequalities without rounding square roots.

For the additional power covers use f(T)=T^d and M=(az+1)/(cz−bar(a)). Each d divides q²−1, hence is prime to p. Table columns are q,d,p,extension degree of E over GF(p), low coefficients of monic modulus, a,c,g (a generator of its nonzero image):
 
|q|d|p|degree|low|a|c|g|
|---:|---:|---:|---:|---|---:|---:|---:|
|5|8|5|2|1,1|1|2|24|
|11|8|11|2|1,0|14|8|56|
|17|12|17|2|1,1|19|2|153|
|19|12|19|2|1,0|19|3|284|
|19|15|19|2|1,0|21|7|109|
|23|16|23|2|1,0|23|10|314|
|25|16|5|4|1,0,1,1|1|204|462|

The Lean certificates check that c^q=c, the supplied conjugate equals a^q, the determinant is nonzero, and the distinct cyclic list of length (q²−1)/d beginning with 1 closes under multiplication by g. This exhausts the roots of the corresponding subgroup polynomial; all projective image values of 0,∞ and the list are explicitly supplied and verified by cross multiplication and checked outside the list and zero. Thus both finite image and branch disjointness hold.

For characteristic three h=5 and 7 take U0=GF(3), t=−T (encoded T as 3, sign chosen to make U=T+GF(3)). The monic moduli have low coefficients (1,0,0,0,2) and (1,0,0,0,0,1,2), and v=54,52. The six square roots for unordered pairs s,s' in U are respectively [209,201,177,168,215,233], [676,2176,2162,1905,1478,216]. Lean checks nonzero roots through ss'(1−y²)=v (4=1), and the moduli by trial division. 

Local Lean 4.36.0-rc2 run: all sixteen named declarations PASS using ordinary decide/omega; two are axiom-free, all others use only propext and/or Quot.sound. No native_decide, sorryAx, or external arithmetic axioms. The finite certificates and arithmetic inequalities are kernel-checked; the quotient-field semantics, algebraic geometry, character sums and representability bridge are mathematical prose, **not an end-to-end Lean formalization**.

## 7. Remaining work

Seek lower-degree twists with smaller images and different covers; prove exact classification or new odd-degree constructions outside the stated families. The general AJNZ question and many smaller height-four cases remain open. No original-solution count increment.
