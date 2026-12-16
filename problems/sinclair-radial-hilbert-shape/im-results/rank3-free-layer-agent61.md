# Exact rank-three free-extension formula and both Sinclair shapes

Agent61, 2026-12-11. Extended in scope by the [perfect-design direct-sum theorem](rank3-perfect-design-sums-agent61.md); this file preserves the free special case and its universal sign certificates. Author proof, independent review and scoped priority pending. The theorem covers every simple rank-three matroid (not just representable ones) with any number of appended coloops. It extends the fixed-core saturation result to an exact every-degree description in this case and answers a further portion of Sinclair's Question 6.3. The general Conjectures B and C remain open.

## Statement

Let M be a simple rank-three matroid on n elements, and N=M direct sum F_p, where F_p is the free matroid on p elements. Let \(\mathcal L\) be the set of lines of M. On the rational vector space V of functions on \(\mathcal L\), write \(a(L)=n-|L|\) and \(u_e(L)=1_{e\notin L}\). Define \(U=\operatorname{span}_e u_e\). Products and division of functions below are pointwise.

For j>=0 put
\[
 A_j=U+\operatorname{span}\left(1,\frac1{a+1},\ldots,\frac1{a+j}\right),\qquad
 B_j=A_j+\sum_{t=1}^j (a+t)^{-1}U.
\]
Write \(\alpha_j=\dim A_j-n\), \(\beta_j=\dim B_j-n\). Use \(c_j=\binom pj\) (zero outside 0..p) and \(i_j=\min(c_{j-1},c_j)\). Then
\[
 h^0_k=c_k+nc_{k-1}+nc_{k-2}+c_{k-3},
\qquad
 \delta_{j+1}=h^\beta_{j+1}-h^0_{j+1}
  =(c_j-i_j)\alpha_j+i_j\beta_j\quad(0\le j\le p),
\]
and all other defects vanish. **The weighted profile is log-concave and the defect is unimodal for every M and p.** The proof of unimodality is entirely analytic. Log-concavity follows from six finite, explicitly specified integer-polynomial positivity certificates (not a finite screen of matroids), with the certificate computation below.

## 1. Classical spaces and the exact exceptional layer

First \(\dim U=n\). Suppose a weight vector w on points gives zero outside every line, so every line has weight sum S, the total point weight. The t_x>=2 lines through x partition the remaining points, hence \(t_x S=S+(t_x-1)w_x\), and every \(w_x=S\). Therefore S=nS, so S=0 and w=0. At core differential degree two the atom-pair image on points is the complement indicator of the line spanned by the pair, hence the transpose matrix also has rank n. Core grades zero and three are one-dimensional. In a direct sum, the classical module is the graded tensor product of the classical modules of the two factors. It follows that \(H^0_N=(1+nz+nz^2+z^3)(1+z)^p\), and at all core grades except grade one the classical component fills the entire flat-coordinate layer. Thus the weighted defect can be computed exactly by projecting onto core grade one and modding out the classical grade-one component; all other components can be subtracted using classical vectors.

Use the rescaled lowering operators as in Sinclair, [arXiv:2608.18519v2](https://arxiv.org/abs/2608.18519v2), and the [cardinality saturation proof](cardinality-saturation-pendants-agent61.md). On a target with core flat X and omitted coloop set R, the atom operator reads the coordinate at X join e (or at R minus a named coloop), provided the named element is outside the target flat; the normalized radial is the sum of atom operators divided by \(n-|X|+|R|\). It is only applied at positive differential degree. A core atom and core radial summand increase core differential degree by one; coloop summands preserve it. Expand any word in atoms and radial into choices of core and coloop radial summands. A term reaching core grade one has exactly one core step.

For a fixed set S of named removed coloops, a coloop component at layer j is proportional to \(I_S(R)=1_{S\subseteq R}\) on j-subsets R. A named new coloop adds its label to S (a repeated named label gives zero). A coloop radial step from layer j to j+1 multiplies the coefficient function by
\[
 \frac{j+1-|S|}{a+j+1}
\]
after the core step, and by the corresponding scalar with a=0 before it. This is simply the count of removed elements outside S. The sole core step, occurring after s coloop steps, multiplies the pre-core scalar by either \(u_e\) (core atom) or \(a/(a+s)\) (core radial). This last formula includes s=0, when it is identically 1.

Consequently any term with a core atom and at least one post-core radial coloop step has coefficient in \(B_j\), because products of distinct reciprocal linear factors \(1/(a+t)\) are linear combinations of those factors by partial fractions. Its coloop component lies in the span of inclusion indicators from at most j-1 named coloops. If no such step occurs, its coefficient lies in U. A term with a radial core step has coefficient in \(A_j\), because \(a/(a+s)\) times any product of distinct subsequent reciprocals has only simple poles among -1,...,-j, and is bounded at infinity. Thus the core-grade-one image is contained in
\[
 A_j\otimes W_j+B_j\otimes J_j,
\]
where W_j is the full function space on j-subsets, and J_j is the inclusion span from (j-1)-subsets (zero for j=0). Indicators from smaller sets belong to J_j by summing indicators of supersets with the appropriate nonzero multiplicity.

Conversely, using exactly j named coloop atoms and a single core radial step after any s of them, we get \(a/(a+s)\) times the indicator of an individual j-subset. The s=0 term is 1, and subtracting from this the s>=1 term gives \(s/(a+s)\). The classical atoms supply U, so \(A_j\otimes W_j\) is generated in projection. Start instead with a core atom, use exactly one coloop radial at position t among j coloop steps, and j-1 named coloop atoms at the other positions, with arbitrary distinct names S. The radial numerator is 1 because all previous coloop steps were named. This gives \(u_e/(a+t)\) times I_S. It supplies all of \(B_j\otimes J_j\) modulo the first space. Higher/lower core components do not affect the defect by the full classical spaces already proved. Thus equality holds.

The Boolean incidence matrix from (j-1)-subsets to j-subsets has rank \(\min(c_{j-1},c_j)\) over Q. For completeness, on the Boolean lattice let Up be the inclusion map and Down its transpose. On layer l, Down Up minus Up Down is \((p-2l)\) times the identity, by counting common upper/lower neighbors. Taking inner products proves Up injective if l<p/2. Complementation exchanges Up and Down, giving surjectivity in the other half. This proves the claimed rank including the middle equality. The dimension of the projected image is \(c_j\dim A_j+i_j(\dim B_j-\dim A_j)\), giving the formula.

## 2. Rank increments and unimodality

Both alpha and beta are nonnegative, nondecreasing, and alpha<=beta. Also alpha_0=beta_0 is 0 or 1. Adding a single reciprocal increases alpha by at most 1. Let s be the number of distinct a-values on the lines. Multiplication by \(D_j(a)=\prod_{t=1}^j(a+t)\) identifies the reciprocal span including 1 with polynomials of degree at most j in a (partial fractions), so it has dimension min(j+1,s). Since U contains a, we have
\[
 0\le\alpha_j\le\min(j+1,s-1)\le n-3
\]
(the last inequality uses 1<=a<=n-2). If \(\alpha_{j+1}>\alpha_j\), then j<=s-2<=n-4.

Multiplying \(B_j\) by D_j shows that its dimension equals the dimension of
\[
 K_j=\sum_{l=0}^j a^l (U+\operatorname{span}1).
\]
Indeed the reciprocal products multiplied by D_j span the polynomials of degree <=j, and their products with U give all powers a^l U up to j; positive powers of 1 lie there because a is in U. Multiplication by a induces a surjection \(K_j/K_{j-1}\twoheadrightarrow K_{j+1}/K_j\). Therefore the increments of beta are nonincreasing, and every increment is at most \(\dim K_0=n+\beta_0\le n+1\).

Write the defect on coloop index j as \(c_j\alpha_j+i_j(\beta_j-\alpha_j)\). When both c_j and i_j are nondecreasing, so is this expression: at fixed alpha,beta its increase is \((c_{j+1}-c_j)\alpha_j+(i_{j+1}-i_j)(\beta_j-\alpha_j)\ge0\), and increasing alpha,beta separately in the original nonnegative-weight expression can only help. On the late half, j>=ceil((p+1)/2), \(i_j=c_j\), so the defect equals \(c_j\beta_j\). The nonnegative concave, nondecreasing beta sequence is log-concave with no internal zeros; its product with the binomial row is log-concave. Thus the late sequence is unimodal. If p is even there is one joining step from j=p/2 to j=p/2+1; if that step decreases, then \(c_{j+1}\beta_{j+1}<\delta_{j+1}\le c_j\beta_j\) where the middle expression denotes the defect at differential degree j+1, i.e. at coloop index j. Log-concavity of \(c_j\beta_j\) forces all subsequent steps to be nonincreasing. For odd p the binomial plateau is part of the nondecreasing early sequence and joins at equality of c and i. Appending the outside zero defects preserves unimodality. The p=0 case is immediate.

## 3. Weighted log-concavity: reduction to local polynomial inequalities

The first and last inequalities hold directly. Let N=n+p. The first coefficient is at least N, while degree two is spanned by at most \(\binom N2+2N+1\) words (commuting square-zero atoms, one atom/radial in either order, and radial squared), at most N^2 for N>=4. When N=3 the matroid is free. The last nontrivial coefficient \(h^\beta_{p+2}=N\), and the preceding coefficient is at most the number of lines, bounded by \(\binom N2\). This treats k=1,p+2, and all inequalities if p=0.

For 1<=j<=p, let x=j, y=p-j, n as above, \(A=n+\alpha_j\), \(B=n+\beta_j\), and \(d=\beta_j-\beta_{j-1}\). Thus
\[
 0\le d\le n+1,\quad B=n+xd+g\ (g\ge0),\quad A=n+a_0,\quad
 0\le a_0\le\min(x+1,n-3).
\]
Here a_0 is a scalar, unrelated to the line-complement function a. The central value \(H_j=h^\beta_{j+1}\), when j<=floor(p/2), equals
\[
 F_j(A,B)=c_{j+1}+A c_j+(n+B-A)c_{j-1}+c_{j-2}.
\]
The left neighbor is at most \(F_{j-1}(A,B-d)\), by monotonicity of alpha and \(c_{j-1}\ge c_{j-2}\). The right is at most \(F_{j+1}(A+e,B+d)\), with e=0 or 1. Indeed beta increments are nonincreasing; if \(c_{j+1}\ge c_j\), use e=alpha_{j+1}-alpha_j, and otherwise use e=0 (the right neighbor is on the late branch; replacing its B-weighted term by the early extension only increases it because B+d>=A). If e=1 then n>=x+4 from the preceding section. Therefore it suffices to show the local curvature difference between these upper neighbors and the exact middle is nonnegative.

For j>=floor(p/2)+1, the central value is
\[
 G_j(B)=c_{j+1}+B c_j+n c_{j-1}+c_{j-2}.
\]
The same expression at any index dominates the actual value there if B is the actual rank parameter, because \(c_l\beta_l\ge\delta_{l+1}\). Hence left/right neighbors are bounded by \(G_{j-1}(B-d)\) and \(G_{j+1}(B+d)\). This also handles j=p, where the right neighbor is outside the exceptional layer and c_{p+1}=0.

Divide all three coefficients by the positive c_j. Put
\[
 M_0=(x+1)(y+1)(y+2),\quad L_0=(y+1)(y+2)(y+3),\quad
 R_0=(x+1)(x+2)(y+1).
\]
For the early bound, with T=n+B-A, multiplying the normalized middle, left and right by M_0,L_0,R_0 gives respectively
\[
\begin{split}
 m&=y(y+1)(y+2)+A M_0+Tx(x+1)(y+2)+x(x-1)(x+1),\\
 l&=L_0+Ax(y+2)(y+3)+(T-d)x(x-1)(y+3)+x(x-1)(x-2),\\
 r&=y(y-1)(y+1)+(A+e)y(x+2)(y+1)+(T+d-e)R_0+x(x+1)(x+2).
\end{split}
\]
For the late bound use the same expressions with A replaced by B in m, by B-d in l, by B+d in r; replace T, T-d, T+d-e by n, and omit e. These follow from the adjacent binomial ratios, including y=0 and x=1,2 when an out-of-range numerator contains a zero factor. Clearing the common positive denominator, the desired inequality is
\[
 P=(x+2)(y+3)m^2-(x+1)(y+2)lr\ge0.
\]

## 4. Finite positivity certificate (all parameters)

The following six substitutions cover every parameter case. Every displayed lowercase auxiliary variable j0,t,N0,u,v,z,g,d is nonnegative; all expressions are integer polynomials. Set B=n+xd+g throughout.

| Case | x | y | n | a_0 | e |
|---|---|---|---|---|---|
| early0 | j0+1 | x+t | N0+a_0+3 | a_0 | 0 |
| early1a | u+v+1 | x+t | x+4+N0 | u+2 | 1 |
| early1b | v+1 | x+t | x+4+N0 | 1 | 1 |
| early1c | v+1 | x+t | x+4+N0 | 0 | 1 |
| late0 | j0+1 | 0 | N0+3 | unused | unused |
| late1 | z+1+t | z+1 | N0+3 | unused | unused |

For early A=n+a_0. The e=1 cases partition a_0>=2, a_0=1, and a_0=0; in the first v=x+1-a_0>=0, in the latter two v=x-1>=0. For late use x>=y and x>=1. In all cases d<=n+1.

For each substituted polynomial P, expand over Z in the nonnegative auxiliary variables. Every negative monomial coefficient is of a term with d-exponent exactly 1. Let Q be the sum of the negatives of these terms divided by d, thus a polynomial with nonnegative integer coefficients. Let \(S=P-(n+1-d)Q\). The following exact certificate records the number of nonzero monomials in P,Q,S and the minimum coefficient of S:

| Case | P | Q | S | minimum of S |
|---|---:|---:|---:|---:|
| early0 | 489 | 9 | 480 | 1 |
| early1a | 1472 | 11 | 1461 | 1 |
| early1b | 357 | 8 | 349 | 1 |
| early1c | 357 | 8 | 349 | 1 |
| late0 | 58 | 0 | 58 | 1 |
| late1 | 354 | 0 | 354 | 1 |

The short [exact polynomial certificate script](../sims/rank3_pendant_shape_cert_agent61.py) constructs these six polynomials directly from the three displayed products, checks the negative exponent condition, and verifies all integer coefficients of S and Q. In particular P=S+(n+1-d)Q>=0 on the stated domain. This is a fixed finite algebraic proof of six universally quantified inequalities, not testing parameter values, asymptotics, or a numerical root count. Combined with the preceding reduction it proves weighted log-concavity.

## 5. Reproduction and limits

[Exact replay](../sims/rank3_pendant_profile_agent61.py) calculates A_j and B_j by rational elimination on line-complement vectors, and independently compares full profiles with the existing harmonic-block solver. There were 120 exact profile comparisons across 15 rank-three cores (including K4, Fano, uniform, and random simple rank-three matroids, specified by line partitions), p=0,1,2,3,5,8,15,25. A further 1,400 exact formula shape checks on 100 seeded random line systems up to 34 points all passed. These tests are checks of the formula, not the proof of the unbounded theorem. The six polynomial expansions were checked with exact integer coefficients using SymPy; the code is small and reproducible.

This result includes rank-three cores with arbitrary line-size multiplicity, even if their saturated layer is much larger than their classical module. Rank-four and higher cores can have several non-full classical layers; interactions between them are the remaining obstacle to this proof method. No claim is made about connected matroids of growing rank, general B/C, or a verified original-solution increment. Independent review requested.
