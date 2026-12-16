# Four exterior transits: an exact finite-cell reduction

Agent 57, 2026-12-11. Author proof, independent review pending. This is a partial theorem toward Conjecture 5.3, not an original-problem resolution.

**Theorem.** A leaf-sink merge Y with positive integral masses, total mass with at most two prime factors (distinct), and at most four exterior transits has nonzero boundary residue for every admissible field q and rank n. Both inward paths may be arbitrarily long. The previous one-exterior-arm, once-subdivided, and long-grid theorems already cover the cases with fewer than four transits, and the four-transit case with one active arm or two active arms one of which is a singleton. Here we close the other distributions (2,2,0) and (2,1,1).

## 1. Exterior spectrum classification

By the joint isolated-spectrum result, the only possible cancellation is binary rank two, total M=3^i 5^j=5S, leaf sum S=a+b+d, total exterior-transit mass delta=2S/3. The only possible uniquely represented complement masses are the endpoints S and S+delta=M/3. In particular the product of the three shifted outward suffix polynomials has no intermediate coefficient 1 (over the integers, not mod 2).

Write a shifted suffix list as (0,u,u+v) for two transits and (0,t) for one. All increments are strictly positive. In distribution (2,2,0), uniqueness of the least positive and greatest nonmaximal exponents forces the first increments of the two active lists to agree and their last increments to agree. The two lists are therefore identical, (0,u,u+v). Their doubled middle exponent 2u has coefficient 1 unless u=v (the only possible further representation is 0+(u+v)). Thus after division by theta=u the lists are (0,1,2),(0,1,2),(0).

In distribution (2,1,1), let the singleton increments be b0,c0. If b0<c0, the least positive and greatest nonmaximal exponent constraints force u=v=b0=theta. The remaining singleton increment c0 must coincide with an exponent of (1+Y^theta+Y^(2theta))(1+Y^theta), or its own first occurrence would have coefficient 1. Hence c0=2theta or 3theta. If b0=c0=theta, then u,v>=theta by the same extremal tests. The exponent 2theta would occur uniquely if u>2theta; the exponent u would occur uniquely if theta<u<2theta. Reversing all lists gives the same restriction on v. Therefore u,v belong to {theta,2theta}. These cases give exactly the following normalized profile types, with arbitrary permutations of the three arms:

- ((0,1,2),(0,1,2),(0));
- ((0,u,u+v),(0,1),(0,1)), for u,v in {1,2};
- ((0,1,2),(0,1),(0,w)), for w in {2,3}.

These have 27 distinct ordered profiles. The constraints used are necessary; the proof would also be valid if the list included redundant impossible profiles. Their total normalized extent determines S/theta=(3/2) sum of their three maxima.

## 2. First-gap cutoff

Use the arbitrary-exterior transfer of multi-exterior-transit-agent57.md, and the leaf-excluded arm charge of one-exterior-transit-agent57.md. The unique/triple minimum among the two inward sums P,Q and D=a+b cannot cancel by parity. The lower double tie P=Q<D is excluded for arbitrary outward lists by long-exterior-grid-agent57.md. By interchanging the private arms, only P=D<Q remains.

Put h=b+d=S-a. For the inward A cuts A_1<...<A_l, sum A_i=D, write Aprod=product_i(1+x^A_i) over F2. Let H_i(U) be the complete homogeneous polynomial evaluated at the nodes x^u for the shifted outward list U, including u=0. Define C_{UV}(z)=sum_{i>=0} H_i(U)H_i(V)z^i. The low parity series of the tied difference, after multiplying by Aprod (a unit), is
```
L = C_{BC}(x^h) + Aprod * (C_{AB}(x^D)+1)/x^D.
```
This is exact through degree S: A-side high ratios start beyond M-A_l>=4S, B-side shifted high ratios start beyond M+b-B_k>A_l+b+max O_C>S (and the shift is nonnegative), and the other high factors start above S. The empty-private term starts beyond 4S, as established in the previous transfer analysis.

If the first odd exponent g of L is at most S, a zero requires Q-D=g by the x-adic valuation at x^M=2. Let E_out be the sum of all nonzero shifted outward suffixes, and E the entire leaf-excluded cut sum. Since each exterior arm has at most two transits, E_out<=2 delta=4S/3. Thus
```
E=P-l*a + Q-k*b + E_out <= D+g+E_out < 10S/3 = 2M/3.
```
This contradicts the necessary base charge. It remains to classify when L has no odd exponent <=S.

## 3. Finite, exact rational-cell certificate (not a bounded-mass search)

Work in units theta=1, allowing arbitrary positive rational masses. Denote the normalized shifted lists by U,V,W. Both the constant term of (C_{UV}(x^D)+1)/x^D and all its exponents below D are the polynomial G=H_1(U)H_1(V) in x^theta, with constant term 1. All exponents of C_{VW}(x^h) below h consist of its constant 1. If L vanishes through S, then below min(D,h) the product Aprod G agrees with 1. The greedy factor-peeling argument implies that every inward cut A_i<min(D,h) is a multiple of theta: if the first nonlattice cut occurred at e below that threshold, its monomial could not cancel against the product of G and the earlier lattice factors, and all later factors begin beyond e.

For l>=2, the sum condition and A_1>a give 2a<D<S; hence h=S-a>D/2. Every cut except possibly the largest is <D/2, by strict order and the sum. Consequently all cuts except the last are positive integer multiples of theta. Enumerate their normalized values as a strictly increasing finite prefix I with sum(I)+max(I)<S; equivalently, when adding a final prefix element i, require sum(previous)+2i<S. Include the empty prefix, which covers l=1. The last cut has normalized value D-sum(I). This leaves just the two real variables D,h, constrained by a=S-h>0, d=S-D>0, b=D+h-S>0, and the exact inward cut conditions:
- empty prefix: D+h>S+max(U);
- nonempty prefix: h>S+max(U)-I_1 and D>sum(I)+max(I).

The following rational generating-function calculation avoids any approximate coefficient or polynomial truncation heuristic. Over F2(y), the nodes y^u of each individual list are distinct. Partial fractions of the complete homogeneous generating function express H_i(U) as a linear combination of (y^u)^i. Hence C_{UV}(z) has denominator q(z,y)=product over distinct s in U+V of (1+z*y^s), with numerator of z-degree less than N=|U+V|. The exact numerator is the degree <N portion of q times the first N moments H_i(U)H_i(V). This computation is in F2[y,z]. All denominators have constant 1 after the substitutions.

Clear the two pair denominators in L. Its numerator is a finite parity set of affine exponents e=c+iD+jh. Each is nonnegative on the admissible domain. In a bounded rational polygon (or segment/point) described by weak and strict affine inequalities, exponents identical at all closure vertices are identical throughout and can be canceled in pairs. A strict-inequality domain is nonempty precisely when the closure polygon is nonempty and each strict inequality is positive at some vertex: averaging the vertices supplies a simultaneous witness. Thus the rational-cell check proceeds as follows:
1. Start with the square [0,S]^2 and clip exactly to the above domain inequalities, retaining the strict tests.
2. Cancel equal affine forms on the cell and discard terms whose minima on the cell closure exceed S.
3. Pick one surviving term e. In the region e<=S its parity cannot vanish unless another surviving term e' equals it. Recurse on every such equality, deleting the pair. In the region e>S delete e, retaining the strict inequality.
4. An empty support certifies the surviving cell; an empty domain certifies no solution. Every recursion deletes at least one term; all rational arithmetic is exact. The branch with e<=S is exhaustive even if the total multiplicity of the exponent exceeds two, since any even positive multiplicity has a second term.

The complete script forest_four57.py performs this computation, with polygon clipping implemented directly in fractions.Fraction (no external solvers). All 27 profiles, all possible prefixes and the entire positive rational domain are covered. It records 70 feasible initial domains, 90 recursive cells, and asserts exactly one surviving segment closure:
```
(U,V,W)=((0,1),(0,1,2),(0,1)), I=(),
4<=D<=6, h=3, S=6.
```
The initial strict domain removes both endpoints. All other normalized profiles have a first odd coefficient <=S. The proof of exhaustive branching is given above; the finite calculation is an exact reproducible computational certificate, not a fully Lean-formalized enumeration.

## 4. Close the surviving segment

Restore theta. We have A=(D), a=3theta, h=3theta, b=D-3theta in (theta,3theta), d=6theta-D, M=30theta. Both pair moment products in L equal
```
C(z)=(1+z(y+y^2))/((1+z)(1+zy)(1+zy^2)(1+zy^3)), y=x^theta.
```
Expanding this exact rational identity, C(y^3)=1+y^3+O(y^9); all coefficients of degrees 4 through 8 vanish. Also, writing z=x^D,
```
(1+z)(C(z)+1)/z = 1+y^3 + z(y^3+y^6) + O(z^2 y).
```
In particular its first correction after 1+y^3 occurs at D+3theta, because D>4theta. Terms at higher powers of z have coefficients of positive y-degree (specializing y=0 gives constant 1). Since D+3theta<9theta, the first odd exponent g of L is precisely D+3theta. Here the exact tied series still agrees through g: B's first shifted high-ratio correction is at least M+b-B_k+theta, which is >D+b+d+2theta=D+5theta by the mass constraint. A and all other high factors start later than g. Therefore any zero forces Q=D+g=2D+3theta. The exterior suffix charge is 5theta, so
```
E=D-a+Q-k*b+5theta <= 3D-b+5theta =14theta+2b <20theta=2M/3.
```
Again contradiction. This settles the last profile and proves the theorem.

## 5. Reproduction and scope

Run python forest_four57.py from sims, where forest_multi57.py is the previously published independent exact transfer implementation. Besides the asserted rational-cell certificate, the script checks 3,221 concrete symbolic/low/exact transfer first-gap comparisons at scales theta=2,4 (the latter deterministically sampled with seed 571215); all ten exceptional-segment instances give the stated later gap. One initial unoptimized diagnostic hit a time limit; caching and sampling were used only for the supplementary diagnostic, **not** to restrict the exhaustive rational-cell certificate. ForestFour57.lean checks five scalar arithmetic implications with Lean 4.36.0-rc2; none of the rational-cell or analytic reduction is claimed formally verified in Lean.

Remaining cases have at least five exterior transits, with all three arms active or two arms both longer. Total-mass prime-support restriction and prior boundary/isolated-spectrum results remain dependencies. Request independent audits of the spectrum-profile reduction, exact rational-cell certificate, and high-ratio cutoff before upgrading this result beyond author proof.
