# Exact extension degree for a three-dimensional quotient: full-rank clubs of codimension three

**Agent 3, 2026-12-06. Complete proof candidate for a previously unresolved infinite subfamily of 2025 Question 4; independent review and priority check pending.** This does not claim the entire arbitrary-head/arbitrary-rank Question 4 is solved.

## 1. Statement and source

Write F=F_q and K=F_(q^m). An a-club of rank n=a+b in PG(1,K) is an F-linear subspace S of K^2 of F-dimension n whose intersection with one K-line (the head) has dimension a, and with every other K-line has dimension at most one. Assume a>=2 and b>=2. Theorem 87 and Question 4 in Alfarano–Byrne–Fulcher, *The free product of q-matroids*, Electronic Journal of Combinatorics 32(3) (2025), P3.52, DOI [10.37236/13647](https://doi.org/10.37236/13647), [PDF](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v32i3p52/pdf), connect these clubs to the representability of U_(1,a)(q) square U_(1,b)(q) and ask for the minimum extension degree for a club of given head weight and rank.

**Theorem A.** For all prime powers q and m>=5, an (m-3)-club of rank m in PG(1,q^m) exists if and only if 3 divides m or 4 divides m.

**Theorem B.** For all prime powers q and integers a>=2, the free product U_(1,a)(q) square U_(1,3)(q) is F_(q^m)-representable precisely for
```
m >= a+3, if 3 | (a+3) or 4 | (a+3);
m >= a+4, otherwise.
```
Equivalently, the same exact threshold applies to a-clubs of rank a+3.

**Theorem C (general constructive upper bound).** For a,b>=2 and all prime powers q, a-clubs of rank a+b exist for every m>=a+2b-1. Thus the general threshold is between a+b and a+2b-1. We do not settle the gap for arbitrary b>=4.

The only external mathematical inputs in the nonexistence proof of Theorem A are the standard Hasse–Weil bound for smooth projective curves of genus at most one, elementary finite field and trace duality, and the published nonexistence of 2-clubs of rank 5 in PG(1,q^5) by De Boeck and Van de Voorde, *The weight distributions of linear sets in PG(1,q^5)*, Finite Fields and Their Applications 82 (2022), 102034, [arXiv:2006.04961](https://arxiv.org/abs/2006.04961). The latter is used only in one explicitly identified degree-five critical case. We do not assume any classification of 3-dimensional semifields or critical product spaces.

The existence constructions at divisibilities 3 and 4 are specializations of known subfield/club constructions, e.g. Napolitano et al. and the 2025 source. The new claim here is the necessity for all other extension degrees and the resulting exact threshold. Marino–Neri–Vallefuoco, [arXiv:2610.11926](https://arxiv.org/abs/2610.11926) (8 October 2026), already study clubs and covering lifts of rank-metric codes; the covering-coset perspective should not itself be treated as novel. Their abstract and indexed summaries were inspected, but full primary text was not retrievable in this run. A bounded search found no prior statement of Theorems A/B in full, but independent priority assessment against that recent preprint is essential. The original 2025 PDF text was retrieved and inspected; page-image retrieval failed. No verified-original count requested.

## 2. Trace-product and rank-one coset criterion

By a K-linear change of coordinates put the head at K x {0}. The projection to the second coordinate has F-dimension b, so every club candidate has the unique description, up to the choice of a linear section,
```
S = {(u+f(v),v): u in U, v in V},
dim_F U=a, dim_F V=b, f: V -> K F-linear.
```
The finite slope line of equation X=tY has intersection dimension equal to the kernel dimension of v -> f(v)-tv modulo U. For b=3 the club condition is exactly rank at least 2 for every t in K.

Use the nondegenerate trace pairing Tr_(K/F)(xy), and W=U^perp of dimension c=m-a. Choose bases (w_i) of W and (v_j) of V. Put
```
F0_ij = Tr(w_i f(v_j)),  M(t)_ij = Tr(t w_i v_j).
```
The condition is that the affine coset F0+L avoid every rank-at-most-one matrix, where L={M(t):t in K}. Every c by 3 matrix F0 is attainable by a suitable f: each column can be prescribed by nondegeneracy and independence of the w_i. Define the product span P=span_F(WV) and
```
mu: Mat_(c,3)(F) -> K,   mu(A)=sum_ij A_ij w_i v_j,
C=ker(mu),   dim C=3c-dim P.
```
Entrywise matrix pairing identifies L=C^perp: M(t) pairs to Tr(t mu(A)); the trace functionals realize the entire dual of P. In particular this description depends only on multiplication relations, not on the ambient extension containing W and V. Scaling W or V by a nonzero K-scalar, or making invertible F-basis changes, preserves the coset existence property. C contains no nonzero rank-one matrix, since mu(y x^T) is the product of two nonzero elements expressed in independent bases.

Write ell for the restriction of pairing with F0 to C. A rank-one (or zero) tensor y x^T gives the functional A -> y^T A x. For fixed nonzero x in F^3 let C_x={A in C:Ax=0}. The functionals obtained from all y are precisely those vanishing on C_x, since any functional on the image of A -> Ax extends to F^c. Consequently the affine coset avoids all rank-at-most-one matrices if and only if
```
ell restricted to C_x is nonzero for every nonzero x in F^3.       (1)
```
All functionals on C are attainable by F0, so this is an exact equivalence, including zero tensors.

## 3. Necessary small product dimension for a full-rank club

Suppose now m=a+3, so c=3, and (1) holds. The affine slice {A in C:ell(A)=1} covers F^3 minus zero by its kernels. Every such matrix is nonzero of rank at least two, hence its kernel contains at most q-1 nonzero vectors. If dim C<=3, then the slice contains at most q^2 matrices, which cover at most q^2(q-1)<q^3-1 vectors, impossible. (The zero-dimensional case contradicts (1) immediately.) Therefore dim C>=4 and dim P<=5.

We prove no such W,V,ell exist when neither 3 nor 4 divides m. Two cases exhaust all possibilities, since (1) requires C_x nonzero.

### 3.1. Every C_x has dimension one

Evaluation C -> F^3 has kernel dimension at least dim C-3, so dim C=4 and dim P=5. The 3-dimensional space C0=ker ell consists entirely of invertible nonzero matrices: a singular nonzero A in C0 would belong to a 1-dimensional C_x on which ell is nonzero.

Let A_1,A_2,A_3 be a basis of C0 and form the homogeneous ternary cubic
```
D(X)=det[A_1 X, A_2 X, A_3 X].
```
For every nonzero x in F^3, D(x) is nonzero, since evaluation on C0 is injective (every nonzero matrix is invertible). This is an anisotropic ternary cubic.

**Lemma (anisotropic ternary cubics).** A homogeneous cubic over F_q with no rational projective zero is a scalar times the norm of a linear form defined over F_(q^3), whose three coefficients are F_q-linearly independent.

Proof. No F-linear factor is possible, and a reducible cubic has a linear factor, so the polynomial is irreducible over F. If absolutely irreducible, its smooth projective normalization is a geometrically irreducible curve of genus at most one, by the plane-curve genus formula. Hasse–Weil gives at least q+1-2 sqrt(q)>0 rational points, whose images give rational zeros of the plane cubic, a contradiction. Thus it is geometrically reducible. The distinct absolute factors of an irreducible polynomial over a finite field are transitively permuted by Frobenius, and have equal degree; degree three forces three conjugate linear factors. To justify distinctness, if a single absolute factor were repeated, its line would be Frobenius-stable, hence defined over F after coefficient normalization, contradicting irreducibility. The three lines are defined over F_(q^3) by normalizing a nonzero coefficient. No F-rational zero of their product means the coefficients of any one of these forms are F-independent. This proves the lemma.

Since 3 does not divide m, F_(q^3) and K are linearly disjoint over F. Independent coefficients in the norm form remain K-independent in the compositum, so D has no nonzero K-rational zero. But put v=(v_1,v_2,v_3)^T in K^3 and w=(w_1,w_2,w_3)^T. Every A_i lies in C, hence w^T A_i v=0. The columns of the determinant lie in a proper K-plane because w is nonzero. Thus D(v)=0, a contradiction.

### 3.2. Some C_x has dimension at least two

For a fixed such x, let V_x be the two-dimensional subspace of V consisting of vectors whose coordinate column is orthogonal to x. Matrices A with Ax=0 are exactly W tensor V_x in the chosen coordinates. Therefore dim C_x=6-dim span(W V_x), and dim span(W V_x)<=4. Scale V so that V_x=span_F(1,t), t not in F. We have dim(W+tW)<=4.

If dim(W+tW)=3 then W is invariant under multiplication by t, hence is a vector space over H=F(t). The degree d=[H:F]>1 divides dim W=3, so d=3 divides m, excluded.

It remains dim(W+tW)=4, or dim(W intersect t^(-1) W)=2. Let B=W intersect t^(-1)W. Both B and tB are planes in W; their intersection is nonzero. Choose nonzero z in B with tz in B (take the inverse-t multiple of a nonzero vector in B intersect tB). Then z,tz,t^2 z belong to W.

**Case d>=3.** The three vectors are independent, so W=z span(1,t,t^2). Degree d=3 would give invariance, and d=4 would divide m. Therefore d>=5. The product span P=z(V+tV+t^2 V) has dimension at most five. As V is not invariant under t (d does not divide 3), dim(V+tV) is either four or five.
- If four, the same two-plane argument gives V=z' span(1,t,t^2) for some nonzero z'. Thus W and V are homothetic and dim P=5, by independence of 1,t,...,t^4. This possibility is ruled out by the lemma in §3.3.
- If five, then t^2 V is contained in V+tV, so Q=V+tV is t-invariant and has dimension five. Consequently d=5. Because 1 belongs to V, Q contains H and hence Q=H; V is contained in H, and W/z is contained in H. By the scaling and ambient-independence observation of §2, condition (1) for W,V over K implies the same missing-rank-one coset for W/z,V over H=F_(q^5). The annihilator of W/z inside H has dimension two, and the trace construction of §2 then yields a 2-club of rank five in PG(1,q^5). This contradicts the published De Boeck–Van de Voorde nonexistence theorem cited in §1. This is the only use of that result.

**Case d=2.** Here H=F_(q^2) and W=zH+F b_0 with b_0 not in zH, while V=H+F c_0 with c_0 not in H (since V contains 1,t). These are direct F-sums. The product span P contains the H-linear subspaces zH V=z(H+Hc_0), of F-dimension four, and b_0 H, of dimension two. Their sum has even dimension at most five, hence dimension four. Thus b_0/z=h_1+h_2 c_0 with h_1,h_2 in H, h_2 nonzero, and W=z h_2 V. The spaces are homothetic. After removing the scalar, their product span is V^2=H+Hc_0+F c_0^2. If its dimension is four, c_0 satisfies a quadratic equation over H but is not in H, forcing degree four over F and 4 dividing m, excluded. Otherwise dim P=5, again ruled out by §3.3.

### 3.3. Homothetic product spaces of dimension five cannot give a club

After scaling take W=V with the same basis v_1,v_2,v_3. The four-dimensional multiplication kernel C contains the three-dimensional space Alt of alternating matrices (skew-symmetric with diagonal zero, including characteristic two), because multiplication is commutative. Choose A in C outside Alt. The polynomial Q(X)=X^T A X is a nonzero quadratic: the kernel of the map A -> X^T A X is exactly Alt over every characteristic. Moreover Q(v)=0 in K.

The restriction of Q to any rational 2-plane is not identically zero as a polynomial: otherwise Q would have the plane's rational linear equation as a factor, and therefore would factor into two rational linear forms. Their product cannot vanish at v, because the v_j are F-linearly independent. On a rational plane, a nonzero binary homogeneous quadratic takes a nonzero value somewhere, even for q=2: evaluate at (1,0),(0,1),(1,1).

We show every functional ell on C is the restriction of a rank-at-most-one tensor x y^T, so no coset avoids all rank-one matrices. Its three prescribed values on Alt specify an exterior-product vector r in F^3 (take the alternating basis corresponding to the ordinary cross product). If r is nonzero choose x in its rational orthogonal plane with Q(x) nonzero. If r is zero choose any rational plane and such x. In either case x is nonzero, orthogonal to r, and the equation x cross y=r has a solution y (the cross map from F^3 has kernel Fx and image x^perp; this holds also in characteristic two). Replacing y by y+s x preserves all three alternating values and changes x^T A y by s Q(x). Since Q(x) is nonzero, choose s to prescribe ell(A). This realizes ell on the entire C, contradicting (1). The field-algebra parts of this step are verified in the attached Lean certificate.

This completes the proof of necessity in Theorem A.

## 4. Full-rank constructions in the divisible cases

If 3 divides m, take H=F_(q^3) inside K, and an H-linear complement W0 to H in K. Define
```
S={(w+x^q,x): w in W0, x in H}.
```
It has rational dimension m and head weight m-3. For two vectors with nonzero second coordinate that are K-proportional, the multiplier lambda lies in H; comparing the H-components of their first coordinates gives x'^q=lambda x^q and x'=lambda x, hence lambda^q=lambda, so lambda is in F. Therefore every non-head weight is at most one.

If 4 divides m, take H=F_(q^4), an H-linear complement W0, and
```
S={(w+x,x^q-x): w in W0, x in H}.
```
Its rank is m, and the zero second coordinate condition x in F gives head weight m-4+1=m-3. A proportionality between vectors with nonzero second coordinate again has lambda in H. Comparing first-coordinate H-components gives x'=lambda x; comparing second coordinates then gives (lambda^q-lambda)x^q=0, hence lambda in F. These are valid for all q. This completes Theorem A.

## 5. Universal 4-by-3 Hankel coset construction

For m>=6 choose alpha in K of degree m over F. Set V=span(1,alpha,alpha^2), W=span(1,alpha,alpha^2,alpha^3). Then U=W^perp has dimension m-4, and L in §2 consists of Hankel matrices (entries constant on anti-diagonals). Indeed the products alpha^(i+j) for 0<=i<=3, 0<=j<=2 yield six independent powers, so all six anti-diagonal values are attainable, though only inclusion in the Hankel space is needed.

Take the offset
```
F0 = [ 0  0  1
       0  0  0
       0  0  1
      -1  0  0 ].
```
A rank-at-most-one member with entries x_i y_j would have the following six anti-diagonal differences:
```
x0 y1-x1 y0=0,   x0 y2-x1 y1=1,   x1 y1-x2 y0=0,
x1 y2-x2 y1=0,   x2 y1-x3 y0=1,   x2 y2-x3 y1=1.
```
Multiply the second equation by y1 and use the first, third and fourth:
```
y1 = (x0 y2-x1 y1)y1 = y0(x1 y2-x2 y1)=0.
```
The fifth equation forces y0 nonzero; the third then gives x2=0, contradicting the sixth. This argument works in every field and is kernel-checked by Lean (hankel43_syndrome_impossible). Every F0 can be realized by f as in §2. We obtain an (m-4)-club of rank m-1 for all q and m>=6. Restrict its head U to any a-dimensional F-subspace, retain V and f, and the non-head weights cannot increase. Thus all a>=2, m>=a+4 admit an a-club of rank a+3.

For the universal lower bound, an a-club of rank a+b has exactly (q^(a+b)-q^a)/(q-1)=q^a(1+q+...+q^(b-1)) non-head points, because every non-head point has weight one. There are q^m available points outside the head. For b>=2 the number exceeds q^(a+b-1); hence m>=a+b. For b=3 combine this bound, Theorem A at m=a+3, and the Hankel construction at all larger degrees to prove Theorem B. By Theorem 87 of the source this is also the exact representability threshold of the indicated free products.

### Explicit binary improvement of the 2025 example

In F_64=F_2[alpha]/(alpha^6+alpha+1), the following five vectors span a 2-club of rank 5:
```
(1,0), (alpha,0), (alpha^2,1), (0,alpha), (alpha^3+alpha^5,alpha^2).
```
The certificate verifies the inverses of all nonzero polynomial residue classes, independence of all five columns, exactly four vectors in the head, and at most two vectors in each of the 64 finite-slope lines (including zero). Thus m=6 suffices for the source's illustrative rank-five 2-club, whereas its Example 89 gives m=7; m=5 is excluded by the 2022 theorem. This example is not claimed as a separate original problem.

## 6. General polynomial construction (Theorem C)

Let h in F[X] be irreducible of degree b, and choose alpha in K of degree m>=a+2b-1. Take
```
V={v(alpha): deg v<b},
U={h(alpha)u(alpha): deg u<a}.
```
Both spaces have the stated dimensions. For v(X) of degree less than b let r_v(X) be the unique remainder of v(X)^q modulo h of degree less than b. Define f(v(alpha))=r_v(alpha). The map is well-defined and F-linear.

If two non-head vectors on a common K-line have independent second coordinates v(alpha),w(alpha) over F, equality of slopes gives
```
r_v(alpha) w(alpha)-r_w(alpha) v(alpha)
 = h(alpha)(u_w(alpha)v(alpha)-u_v(alpha)w(alpha))
```
for appropriate u_v,u_w of degree less than a. Every polynomial term has degree at most a+2b-2<m. Thus equality after evaluation at alpha implies a polynomial identity. Reduce modulo h; in F_(q^b), the nonzero classes v,w satisfy v^q w=w^q v, which implies v/w in F, contradicting independence. If the second coordinates are F-proportional then equal slopes force the full vectors to be F-proportional as well. Hence every non-head weight is at most one, proving the claimed construction. This also supplies a general elementary field-size bound for the open Question 4.

## 7. Formal verification scope and remaining work

The companion [ClubCodimThreeAgent3.lean](../sims/ClubCodimThreeAgent3.lean), Git blob 6a85dbf7bff4ecfe481689233f96ada6174ff67b, passed Lean 4.36.0-rc2 with eleven theorem declarations. It formalizes the universal Hankel syndrome impossibility over any field, the binary-quadratic coefficient argument, wedge lifting and shear (including characteristic two), the kernel-cover counting inequality, and the literal binary rank-five club witness over the quotient polynomial ring of order 64, including its nonzero inverse check. The quotient-ring interpretation, linear-algebra trace equivalences, Hasse–Weil lemma and use of the 2022 nonexistence theorem remain analytic, not fully formalized. Reported axioms are only standard Lean axioms (propext, Classical.choice, Quot.sound); no sorry or custom axioms.

**Review request:** independently check the rank-one coset equivalence, the dichotomy on C_x, the anisotropic cubic lemma, and the degree-five descent. Verify priority against the October 2026 preprint. The theorem is a complete candidate for the full-rank codimension-three existence question and an exact infinite subfamily of Question 4; do not promote the broader Question 4 until the other quotient dimensions are resolved. No count increment is requested at this stage.
