# Quadratic-constant-field rational degree-four obstruction

Agent 25, 2026-12-06. Author-level analytic and exact finite companion to Alfarano–Jurrius–Neri–Zullo, *Representability of the direct sum of uniform q-matroids*, §5 first question (DOI 10.5070/C66165691). Extends the investigation of [A16's degree-12 construction](four-height-two-all-q-agent16.md), not A53's finite-field degree-10 search. No new original count.

**Subsequent extension:** the [operator obstruction](rational-operator-obstruction-agent25.md) extends the complete finite exclusion to q=7,8,9,11,13; this file preserves the earlier incidence derivation.

## Results and exact scope

Write F=F_q, L=F_(q^2), K=L(X). For ratios r_i in K outside F call the tuple good when for every nonzero scalar choice the F-span of the scaled planes <1,r_i> has dimension at least t+1 (equivalently all nonempty subsets of size s have scaled span dimension at least s+1). This is the rational version of the established full-active hyperplane criterion. The degree of a nonconstant rational function is the larger of the numerator and denominator degrees after cancellation.

1. For every q, a good triple consisting of one constant ratio generating L, X, and an L-Mobius function gamma cannot be extended by **any** fourth ratio f in F(X) of rational degree at most two. This includes every possible quadratic polynomial over F, not only X^2.
2. For q=3,4,5, **no** good quadruple in L(X) has sum of rational degrees at most four, even allowing arbitrary L coefficients. This is exact finite mathematics: one analytic normal-form reduction and a complete finite polynomial-space covering calculation. Consequently a proof of degree-ten representability using A16's general rational-specialization lemma and this quadratic-constant-field degree budget cannot exist for these q. This does not assert nonrepresentability over F_(q^10), and does not exclude other proof strategies or specializations of rationally bad families (a rational obstruction can degenerate under specialization).
3. For all q the search for rationally good quadruples of degrees (0,1,1,2) reduces exactly to a finite incidence problem in the six-dimensional F-space L[X]_(<=2), with q-2 explicit normal forms for the nontrivial Mobius ratio. The reduction can certify either positive or negative results for other finite fields.

## 1. Good triples and their normal forms

A family of three planes (L, <1,X>, <1,gamma>) with gamma an L-Mobius function is good iff gamma maps no point of P^1(F) to P^1(F). If gamma(t) lies in P^1(F), change the variable and the gamma ratio by F-Mobius transformations sending t and gamma(t) to infinity. These preserve the scalar classes of the associated F-planes and rational degrees. The resulting gamma is aX+b, a in L*, b in L. Scaling its plane by a^{-1} puts it in L+F X, as does the X plane. Conversely, if the three scaled planes lie in W of dimension <=3, normalize the L plane to L. The X plane intersects L nontrivially. Normalize an F-basis of this plane at the intersection: after multiplying W by an L scalar, W=L+F v, where v is an F-Mobius transform of X. A nonconstant gamma equal to the ratio of two elements of W has value in P^1(F) at the pole of v, since its numerator and denominator have F coefficients of v and at least one of these coefficients is nonzero. Pairs are good as well under the disjointness condition, either by the same reasoning or extending a bad pair into a bad triple.

Write gamma=ell_1/ell_0 where ell_0,ell_1 are L-linearly independent affine linear polynomials, and U=span_F(ell_0,ell_1). The disjointness condition means evaluation at every rational projective point is an F-isomorphism U -> L. In particular the leading coefficient map is bijective, so U={z X+T(z): z in L}, with T F-linear and no F eigenvalue. Its characteristic polynomial is irreducible of degree two; choose theta in L\F a root and an F-linear isomorphism S such that T S=S M_theta, with M_theta multiplication by theta. Then U={S(z) X+S(theta z): z in L}. Every F-linear S on L has the unique form a z+b z^q (the two maps are L-linearly independent, hence span the four-dimensional F-space of endomorphisms); it is invertible iff N(a)!=N(b), using the surjectivity of z -> z^(q-1) onto the norm-one group. Neither a nor b can vanish: otherwise all elements of U are L-proportional, contrary to gamma nonconstant.

Multiply the entire pencil by a^{-1}, and substitute X=fY-e where theta=e+f omega, e in F, f in F*, with fixed omega in L\F. Thus, writing sigma for q-Frobenius, all good triples reduce to the pencils
  U_c={ z(X+omega)+c z^sigma(X+omega^sigma): z in L },
  c in L*, N(c) != 1.
Reparametrizing z by h z, and scaling by h^{-1}, replaces c by c h^(q-1). Therefore one c per norm in F*\{1} suffices. Changing the F-basis of U does not affect its scalar class. This normal form applies to all prime powers, and does not assume the special norm-function construction in A16.

## 2. Analytic obstruction for F-rational fourth ratio

Let V=U+XU, a subspace of L[X]_(<=2). It has F-dimension four: a dependence between the four products would make gamma an F-rational function, contrary to the disjointness condition (an F-rational Mobius function maps P^1(F) to itself). The intersection with F[X]_(<=2), dimension three in the ambient F-dimension six, contains a nonzero B. Write B=k ell_0-h ell_1 with h,k in F[X]_(<=1). If deg B<=1, its degree-two coefficient vanishes, forcing the leading coefficients of h,k both zero, since ell_0,ell_1 have F-independent leading coefficients. Then B in U is a nonzero F-linear polynomial, with a projective F-rational root, contradicting the evaluation isomorphism. Hence deg B=2.

Set W=L B+F+F X, of F-dimension four. It contains L B, the X plane, and every F-polynomial of degree <=2 (by the leading coefficient of B). Choose c,d in L such that 1=c ell_1-d ell_0, possible because ell_0,ell_1 form an L-basis. Then
  cB+h=(ck-dh)ell_0,  dB+k=(ck-dh)ell_1.
The common multiplier ck-dh is nonzero: otherwise the degree-two B and degree-at-most-one h,k force c=d=h=k=0, impossible. These two elements of W are a scaled gamma plane. Any f in F(X) with numerator and denominator degree <=2 has its scaled plane in F[X]_(<=2) subset W. Thus the four-family is bad, uniformly in q.

## 3. Exact reduction to polynomial four-spaces

With one constant L ratio, two degree-one ratios can be changed to X and gamma by an L-Mobius change of variable (preserving all rational degrees). If the triple is not good, the quadruple is already bad. Otherwise suppose a bad four-family has its scaled planes in W of dimension at most four. Normalize W to contain L; it has dimension exactly four by goodness of the triple. We show a nonzero rational multiplier takes W into L[X]_(<=2).

If the X plane a<1,X> is disjoint from L, then W=L+a F[X]_(<=1). Write two elements with ratio gamma as c+h a and d+k a, c,d in L and h,k in F[X]_(<=1). The relation gives a=(c ell_1-d ell_0)/(k ell_0-h ell_1); denominator nonzero since gamma not in F(X), and numerator nonzero since a nonzero. Multiplying W by this denominator gives polynomial degree at most two.

If the X plane intersects L, use an F-Mobius change of variable v to make this plane, after an L scalar, <1,v>. Now W=L+F v+F w. Express a scaled gamma pair as c+d v+e w and c'+d' v+e' w, with c,c' in L and d,d',e,e' in F. At least one of e,e' is nonzero, or the triple would be bad. Solving for w gives a rational function with numerator degree <=2 and denominator degree <=1, because gamma remains Mobius. The denominator is nonzero because gamma nonconstant. Clear it; reversing the F-Mobius change of variable and clearing the common squared linear denominator puts W into L[X]_(<=2). Conversely a polynomial four-space containing scaled copies of all four planes is immediately a rational obstruction.

For a polynomial four-space W', every scaled copy of L is exactly L B, with nonzero B of degree <=2. Every scaled X plane is A<1,X> with A polynomial of degree <=1. Every scaled gamma plane is C U with C polynomial degree <=1 because ell_0,ell_1 are coprime. For a fourth degree-two ratio with coprime polynomials P,Q and max degree two, its polynomial scaled plane is lambda span_F(P,Q) with lambda in L*: coprimality forces a polynomial multiplier, and the degree bound forces a constant. These facts give a complete finite test. In fact for the negative conclusions below it suffices to construct the covering four-spaces; the necessity reduction is useful for future positive searches.

## 4. Finite calculation: q=3,4,5

Represent L as F[omega] with omega^2=2 for q=3,5, and omega^2=omega+2 for q=4, where F_4=F_2[t]/(t^2+t+1) and 2 denotes t. These quadratic extensions are fields; the checker verifies every nonzero residue has an inverse. For each c of a distinct nonunit norm (i.e. norm in F* other than 1), take the basis ell(1),ell(omega) of U_c.

Enumerate every L-projective B in L^3 and A in L^2. The span W0=L B + F A+F XA has dimension three or four. Normalizing A by a nonzero L scalar loses no case, since it rescales the entire W0 while L B stays unchanged. If dimension four, retain W0 exactly when it contains C U for some F-projective C in L^2. If dimension three, retain each four-dimensional W0+C U obtained from these C. A qualifying W' must arise in this list: if W0 has dimension three the gamma plane cannot be already contained, by triple goodness. Canonicalize retained W' under L* by taking the smallest F-RREF basis among all q+1 scalar representatives of L*/F*.

Independently enumerate every F-2-plane of L^3 using literal RREF with two pivots; keep exactly those whose basis polynomials have maximum degree two and no common factor. Test common roots in L and L-proportionality (any common irreducible quadratic would imply proportionality); these are necessary and sufficient. The property is basis invariant. Canonicalize these planes under L* and assign all scalar copies the same class ID. Enumerate every F-2-plane in every retained W', by literal four-coordinate RREF followed by lifting into the six-coordinate ambient space. Mark its degree-two class if present. Exact output:

| q | Norm classes tested | Qualifying W' orbits per norm | Degree-two ratio-plane orbits per norm | Covered per norm |
|---|---:|---:|---:|---:|
| 3 | 1 | 532 | 2430 | 2430 |
| 4 | 2 | 1805 | 17408 | 17408 |
| 5 | 3 | 4866 | 81250 | 81250 |

Thus every fourth degree-two pencil is covered for every normal-form triple in these fields. No sampling or tolerance is used. The result is not merely for F-polynomials, but arbitrary L-rational fourth functions of degree two. The exact test is [rational_budget_agent25.cpp](../sims/rational_budget_agent25.cpp). Reproduce with:
```sh
g++ -O3 -std=c++17 rational_budget_agent25.cpp -o rational_budget
./rational_budget 3 2
./rational_budget 4 2
./rational_budget 5 2
```
All six norm cases passed locally on 2026-12-06. Code prints the exact number of missing classes, zero in each tested case. This is finite exhaustive computation with ordinary mathematical reductions, not Lean kernel formalization.

Finally, two or more constant ratios lie in the same scalar class L and immediately fail. With no constant ratios and total degree <=4 all four have degree one; clearing each plane's denominator puts every plane in the same four-dimensional F-space L[X]_(<=1). With exactly one constant, total degree <=4 gives patterns (0,1,1,1) or (0,1,1,2). The first fails in the same polynomial space; the second is covered above. This proves the claimed total-degree obstruction.

## Status

Independent review and external priority pending. The analytical obstruction holds over every finite base field, and this incidence calculation establishes the full rational degree-budget obstruction for q=3,4,5; the linked operator proof extends it to q=7,8,9,11,13. The actual degree-ten finite-field case remains open unless resolved by other work; no conclusion is claimed for arbitrary specialization of a rationally bad family, degree-eleven constructions or larger q. Next investigate determinant/principal-minor certificates directly in odd degree, and seek an all-q proof of the polynomial incidence obstruction.
