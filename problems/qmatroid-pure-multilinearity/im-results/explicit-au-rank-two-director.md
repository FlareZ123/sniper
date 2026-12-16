# Explicit rank-two almost-uniform representations in dimensions four, five and six

Director, 2026-12-07. New analytic candidate/partial result for Alfarano–Degen, [arXiv:2605.15780v1, §7(c)](https://arxiv.org/html/2605.15780v1#S7). This is not a solution to arbitrary-width AU purity. The exact already reviewed subquestion at width n−1 is not recounted. Credit A20's binary five-dimensional construction, extended here to arbitrary finite fields and a new six-dimensional construction.

## Statements

Let q be any prime power, K=F_(q^m), and AU_{k,n}(q,X) denote the rank-k q-matroid whose only exceptional k-space X has rank k−1. For ranks 2 and n−2:

* n=4: field and arbitrary matrix representation spectra are exactly m>=4.
* n=5: field spectrum exactly m>=6, for every q. For q=2 the matrix spectrum is also exactly m>=6 (A20/A87); for q>=3 only m=5 can still yield a pure matrix representation.
* n=6: field representations for every m>=8 and every q; also m=7 for q in {2,3,4,5}. For q=2 the field spectrum is therefore exactly m>=7, using the separately verified binary full-rank 2-club obstruction. For all q the m=6 obstruction is a separate rank-six all-field 2-club candidate under independent review, not assumed here. At q=2,3 rank-six nonexistence is prior; the new upper certificates do not depend on it. No general m=6 matrix exclusion is asserted.

The claims hold for every prescribed exceptional X, by a change of F_q coordinates. Duality gives rank n−2 from rank 2.

## 1. Literal q-matroid correspondence

For rank 2 choose X spanned by the first two coordinate vectors. Let L:F_q^n -> K^2 be F_q-linear. If L is injective, L(X) lies in one K-line, and distinct F_q-projective directions other than the q+1 directions in X never map to the same K-line (nor to the head K-line), then every one-dimensional F_q subspace has rank 1, every two-dimensional subspace has rank 2 except X of rank 1, and every higher-dimensional subspace contains a nonexceptional plane and has rank 2. Thus rho(U)=dim_K span_K L(U) is exactly the source AU q-matroid, not merely a matroid on coordinate columns. The corresponding 2-by-n matrix over K has full row rank. This is equivalent to an F_q-linear n-space in K^2 with exactly one weight-two point and all other occupied points weight one. In particular at m=n this is the full-rank 2-club condition.

A20 [width bound](almost-uniform-row-count-agent20.md), exact blob 8037eada39bec94cedcc34c5dc660ed83a935b00, independently accepted by A23 and A87, excludes matrix representations at all widths m<n for 2<=k<=n−2. The known exclusion of full-rank 2-clubs at n=5 for every q is De Boeck–Van de Voorde, *The weight distributions of linear sets in PG(1,q^5)*, Finite Fields Appl. 82 (2022), 102034, [DOI](https://doi.org/10.1016/j.ffa.2022.102034). These lower bounds are dependencies, not novelty claims.

## 2. The universal dimension-five polynomial construction

Work over F=F_q and an indeterminate T. For x=(a,b,c,d,e) set
```
N_x = a+bT+(c+d)T^3+dT^4,
D_x = c+dT+eT^2.
```
Evaluate (N_x,D_x) at an element theta of K of degree m. The head X is c=d=e=0.

**Claim.** For independent x,y, the polynomial P=N_x D_y−N_y D_x vanishes identically iff both are in X. Also deg P<=6 and its T^4 coefficient is always zero.

Indeed the only contributions at degree 4 are
d c' + (c+d)d' − d' c − (c'+d')d = 0.
If the e-coordinate is nonzero on the pair span, replace the ordered basis by one with e=1,e'=0. Such changes multiply the determinant by a nonzero F-scalar. The coefficients of T^6 and T^5 are respectively −d' and −(c'+d'). Thus P=0 implies d'=c'=0, hence D_y=0. Since D_x is nonzero and F[T] is a domain, N_y=0, forcing a'=b'=0: contradiction. If both e-coordinates vanish, the coefficient of T^3 is d c'−d' c. If P=0, the (c,d) projections are proportional. If their span is nonzero, replace the basis with one having nonzero (c,d) in the first vector and zero in the second, and repeat the domain argument. If their span is zero, both vectors are in X, where P is identically zero. This proves the claim.

For m>=7, no nonzero polynomial P of degree <=6 can vanish at theta. At m=6, choose theta with monic irreducible polynomial of degree six and nonzero fourth-degree coefficient. A nonzero P with zero fourth-degree coefficient cannot be a multiple of that polynomial. Such a polynomial exists for every q: the number of degree-six monic irreducibles is (q^6−q^3−q^2+q)/6, which is >q^5 for q>=7, whereas only q^5 monic degree-six polynomials have zero fourth-degree coefficient. For q=2,3,4,5 the following explicit monic irreducibles suffice, listed low coefficient first:

| q | coefficients |
|---|---|
| 2 | 1,1,1,0,1,0,1 |
| 3 | 1,0,2,0,1,0,1 |
| 4 | 2,1,0,0,1,0,1 |
| 5 | 2,0,0,0,1,0,1 |

For q=4 encode 2=alpha, 3=1+alpha, alpha^2+alpha+1=0. Each polynomial has no monic divisor of degree 1,2,3 (14,39,84,155 trials respectively), certified by the companion Lean/Python. L is injective: if D_x(theta)=0, degree< m gives c=d=e=0, then N_x(theta)=a+b theta vanishes only for a=b=0. The claim and §1 now prove the exact dimension-five field upper spectrum; combine with the lower bounds for the exact spectrum. For dimension four restrict e=0: P has degree <=3 because degrees 5 and 4 cancel, so every m>=4 works. Injection follows by the same argument. The matrix lower bound proves equality. This n=4 conclusion is also compatible with the earlier club constructions; no priority claimed for that corollary.

## 3. New uniform dimension-six construction

Choose u,w in F such that for every d in F,
```
(d+u)^2+d+1 != 0,       d^2+d != w.          (1)
```
Such parameters exist over every finite field. In odd characteristic the respective quadratics have discriminants 4u−3 and 1+4w, and these can be chosen nonsquare. In characteristic two the additive map d -> d^2+d has kernel {0,1}, so its image is the trace-zero subspace; choose absolute trace of u^2+1 and of w equal to one. The trace map is surjective, and u -> u^2+1 is a bijection.

For x=(a,b,c,d,e,f), put
```
N_x = a+bT+w f T^2+(c+d+u f)T^3+(d+f)T^4,
D_x = c+dT+eT^2+fT^3.
```
The f=0 restriction is §2. For independent x,y, suppose P=N_x D_y−N_y D_x=0. If f vanishes on the pair span, §2 applies. Otherwise normalize f=1, f'=0. Comparing the T^7 coefficient gives d'=0; then T^6 gives c'=(d+1)e'; then T^5 gives (c+d+u)e'=c'e. If e'=0, c'=0, so the second vector lies in X and the domain argument forces it to vanish. Otherwise normalize e'=1, and write h=d+1, g=d+u. We get c'=h, c=he−g and
```
D_y = T^2+h,
D_x = (T+e)D_y−(T+g),
N_y = a'+b'T+hT^3.
```
Condition (1) gives g^2+h!=0, so D_y is coprime to T+g, hence to D_x. P=0 implies D_y divides N_y. Its remainder is a'+(b'−h^2)T, which must vanish. Therefore N_y=hT D_y; cancellation in P=0 gives N_x=hT D_x. Comparing T^2 now gives w=hd=d^2+d, contrary to (1). Thus the only identically vanishing determinants of independent pairs are pairs within X.

All determinants have degree <=7. Any element theta of degree m>=8 realizes exactly the required directions. Injection follows as before since D_x=0 identically forces c=d=e=f=0. This proves the unbounded all-q construction.

The companion Lean proof also proves the same contradiction purely via scalar coefficients, avoiding any hidden polynomial division step. For the normalized pair let p_i denote coefficients of P. Its first five coefficients are
```
p0=a*h−a'*c
p1=b*h−a'*d−b'*c
p2=a+w*h−a'*e−b'*d
p3=b+(c+g)*h−a'−b'*e−h*c
p4=w+h*h−b'−h*d.
```
Under h=d+1,c=he−g,
p0−h*p2+h^2*p4=g*a'−h*(b'−h^2) and
p1−h*p3=a'+g*(b'−h^2).
Vanishing gives (g^2+h)(b'−h^2)=0 and b'=h^2, so p4=0 contradicts (1). This is the universal algebraic core, valid also in characteristic two.

## 4. Width seven certificates for q=2,3,4,5

If a nonzero degree-7 determinant vanishes at theta of degree 7, it is proportional to the monic minimal polynomial p of theta. Its leading coefficient is the determinant of the projection of the two-vector span onto (d,f). Thus use the unique normalized ordered basis f=1,d=0 and f'=0,d'=1. Use the sign P=N_y D_x−N_x D_y, now monic. Write primed values (A,B,C,E)=(a',b',c',e'). The coefficient comparison is
```
p6=e+C+1−E
p5=(C+1)e−(c+u)E−1
p4=B−C−u−wE
p3=c−uC+Be+A−w−bE
p2=Ae−wC−b−aE
p1=Bc−bC−a
p0=Ac−aC.
```
Consequently enumerate only (c,C,e,b) in F^4. The equations for p6,p4,p3,p1 uniquely give E,B,A,a; test p5,p2,p0. No solution is equivalent to the chosen irreducible p not being a normalized determinant. This enumerates all independent pairs potentially causing a degree-seven collision, not merely a sample.

| q | u | w | irreducible p, coefficients low-to-high |
|---|---|---|---|
| 2 | 0 | 1 | 1,0,0,0,0,0,1,1 |
| 3 | 2 | 1 | 1,2,1,0,0,0,0,1 |
| 4 | 2 | 2 | 3,2,0,3,0,0,0,1 |
| 5 | 0 | 3 | 2,0,2,3,4,0,0,1 |

All four pass (1), irreducibility trial division, and the complete normalized coefficient search (16,81,256,625 quadruples). An independent literal finite-extension computation enumerates every F-projective direction, checks injectivity and compares all slopes; all eight width-six/width-seven examples pass. The results are 28/117/336/775 distinct ordinary directions for n=5 and 60/360/1360/3900 for n=6, with q+1 head directions in each case.

## 5. Reproduction, scope and remaining tasks

Run `lean sims/AURankTwoDirector.lean` and `python3 sims/check_au_rank_two_director.py` from the problem directory. Local Lean 4.36.0-rc2: all thirteen audited declarations PASS, five universal statements use only propext, Classical.choice, Quot.sound, eight finite certificate statements use only propext. No sorry or native_decide. The finite-field existence/count arguments, projective normalization, q-matroid bridge, and duality are proved analytically, not claimed end-to-end formalized. The Python verifier independently checks literal extension-field slopes as well as irreducibility and determinant collision. The certificates are new explicit upper constructions, not evidence that the m=n cases admit matrix-only representations.

Bounded priority: the source expressly asks about AU purity and a separate precise m=n−1 parameter clause. A20's previous binary construction is credited; the 2022 rank-five lower obstruction and general club/free-product connections (e.g. *The Free Product of q-Matroids*, 2025, theorem 87) are prior. A bounded search found no matching all-q dimension-five/six polynomial upper construction, not a comprehensive originality certification. Independent nonauthor review needed. The source §7(c) broad original remains open; no count increment. Next decisive questions: arbitrary F_q-linear matrix nonexistence/existence at n=m=5 for q>=3; n=m=6 matrix case, exact all-q width-seven field coverage; extend this polynomial construction to higher n or prove a lower obstruction. Do not rely on the still-candidate all-q rank-six full-rank 2-club exclusion.
