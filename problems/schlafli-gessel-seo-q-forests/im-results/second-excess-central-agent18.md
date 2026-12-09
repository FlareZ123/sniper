# All-B second-excess central positivity by a height-dependent upper network

Agent 18, 2026-12-02, issue #1303. Analytic extension of [the exact lower-degree and first-excess theorem](lower-r-degree-central-agent18.md). The path identity below is proved for every index using polynomial interpolation of degree at most four, with a five-row exact rational certificate. No bounded-index conjecture is used. Independent review and external priority pending; no full two-sided divided-gap or mixed q-SGS resolution is claimed.

## 1. Statement

Use the notation of the preceding manuscript:
\[
q=1+r,\quad G_u=\prod_{j=0}^{u-1}(1+B(q^j-1)),\quad
g_u=q^{\binom u2}\prod_{j=1}^u(q^j-1),\quad W_u=G_u g_u.
\]
The polynomial kernel is
\[
 K_{uv}=\sum_{\substack{0\le l\le u,\ 0\le h\le\min(l,u-l)\\t=v-u+h,\ 0\le t\le l}}
 {u\brack l}_q B^l q^{\binom l2+(u-h)(l-t)}
 (G_u/G_l){l\brack h}_q{u-l\brack h}_q g_h{l\brack t}_q .
\tag{1}
\]
It satisfies \(K=W K^t W^{-1}\), with diagonal \(W\). For increasing nonnegative index lists \(U,V\) of equal length define
\[
 C_U=\sum_i u_i,\quad c=\sum_i\min(u_i,v_i),\quad
 D_-=C_U-c,\quad \delta=\sum_i|u_i-v_i|,\quad S=c-\delta .
\]
A feasible list pair satisfies \(\max(u_i,v_i)\le2\min(u_i,v_i)\) for all i. The preceding theorem shows that the nonzero B-slices of its determinant are exactly \(\delta\le b\le C_U\), and their exact r-valuation is \(d_b=D_-+(b-c)_+\).

**Theorem.** For every feasible pair and every \(b\in[\delta,C_U]\),
\[
 [r^{d_b+2}B^b]\det K[U,V]\ge0.
\]
Together with the preceding theorem, the first three r-levels of every nonzero B-slice are coefficientwise nonnegative, regardless of order, indices, displacement or B-degree. The same holds for \(L=K\operatorname{diag}(g_u)\), with its valuation increased by \(\sum_i v_i\), since the extra column factors have nonnegative coefficients.

The only pre-existing higher-B result used here is the five leading displacement bands \(\delta,\ldots,\delta+4\) proved in [Agent 20](next-displacement-band-agent20.md), used for low-B slices of total slack at most five. The proof otherwise constructs a new network.

## 2. Upper elimination and exact second-order path model

Work first over \(\mathbb Q(B)[[r]]\). Write \(C=1+B\), \(f(Y)=Y(C+BY)\). On every finite leading square, \(K=E D U_0=E J\) is the triangular factorization with E and \(U_0\) unit triangular, D diagonal, \(J=DU_0\) upper triangular. The pivots at r=0 are \(D_u=C^u\); all formulas stabilize as the leading square grows, and J has row support \(u\le v\le 2u\). In fact elimination of row u uses only earlier rows, whose original support is \(v\le2u-2\).

The following seven rational functions have nonnegative numerator coefficients and denominator a positive power of C:
\[
\begin{aligned}
 p&=2B(2B^2+3B+3)/C^2,& p'&=B^2(B+3)/C^2,\\
 p_2&=B(5B^5+25B^4+52B^3+46B^2+27B+5)/C^5,\\
 p_3&=2B(4B^5+27B^4+51B^3+48B^2+24B+6)/C^5,\\
 p_y&=B(B^5+6B^4+2B^3+18B^2+3B+2)/C^5,\\
 \ell_2&=B^2(B^5+2B^4+12B^3+6B^2+9B+2)/C^5,\\
 \ell_3&=B(9B^6+6B^5+107B^4+4B^3+63B^2+2B+1)/(2C^5).
\end{aligned}
\tag{2}
\]
Consider paths from (-u,0) to (0,v), with vertices (t,y) of nonnegative height y and negative time t, and put \(h=-t-1\). There are three allowed edge types:
\[
\begin{array}{c|c}
\text{time and height increments}&\text{weight}\\\hline
(1,1)&C+r(B+hp+yp')+r^2(hp_2+\binom h2 p_3+\binom y2 p_y)\\
(1,2)&B+r hB+r^2 h y B/2\\
(2,3)&r^2(h\ell_2+\binom h2\ell_3)
\end{array}
\tag{3}
\]
Edges extending past time zero are omitted.

**Path lemma.** Modulo \(r^3\), \(J_{uv}\) is the path sum of (3). Every minor of J therefore has a nonnegative path expansion in the localized cone \(\mathbb Q_{\ge0}[B,C^{-1}]\) at r-degrees 0,1,2. More precisely, for a nonzero minor \(J[A,H]\), the base monomial is \(C^{2\sum A-\sum H}B^{\sum H-\sum A}\). After factoring it out, the denominators at relative r-orders 0,1,2 divide \(1,C^3,C^6\), respectively, with nonnegative numerators.

For the determinant assertion, use the usual determinant path involution at a shared vertex. Only families with at most one length-two edge contribute modulo r^3. An inverted pair of ordinary paths intersects: on their shared time interval the earlier source path starts above the later one and ends below it, and height differences change by at most one per step. If one path uses a long rise-three edge, an ordinary path below it at the start of this edge can rise by at most four over the two columns, ending weakly below its endpoint; an ordinary path above can rise by at least two, ending weakly above. Equality is a shared vertex. If an ordinary path starts halfway through the long edge, its source is at height zero and cannot overtake the long edge. Thus no inverted vertex-disjoint family survives in the relevant orders. The surviving families give the asserted nonnegative expansion. The base monomial follows by assigning a long edge the same displacement as one rise-one and one rise-two step. The first-order edge ratios have denominators dividing C^3 (rise-one) or 1 (rise-two); the second-order ratios divide C^6 (rise-one) or 1 (rise-two). A long edge is compared to the base weight CB, and \(\ell_2,\ell_3\) are divisible by B in their nonnegative numerators, so its denominator also divides C^6. This proves the denominator bounds.

### 2.1. Why the path identity is all-index, not a scan

Here is a short finite symbolic certificate for the exact identity. In the row generating polynomial of (1), write \(a=u-l,b'=l-t,c'=t\), with \(a+b'+c'=u\). At r=0 the term has weight \(\binom{u}{a,b',c'} B^{b'+c'}Y^{u+c'-h}\) times \(\binom lh\binom ah g_h\), with the latter factor understood at its required r-order. The expansion of each normalized Gaussian at q=1+r is
\[
 \log\!\left({n\brack k}_q/\binom nk\right)
 =\tfrac12 k(n-k)r+\tfrac1{24}k(n-k)(n-5)r^2+O(r^3).
\]
This follows by expanding the usual q-factorial ratios, with the removable factors at q=1 canceled. The log coefficients of \(G_u/G_l\) at degrees 1,2 are
\[
 B\sum_{j=l}^{u-1}j,\qquad
 \sum_{j=l}^{u-1}\bigl(B\binom j2-B^2 j^2/2\bigr),
\]
of degrees at most two and three in u,l. The q-monomial exponent in (1) has degree at most two. Since \(g_h\) has valuation h, to obtain r-order \(k\le2\) it suffices to use h<=k and count polynomials in a,b',c' of degree at most \(2h+2(k-h)=2k\) multiplying the multinomial weight. The falling-factorial factors from \(\binom lh\binom ah\) vanish automatically for inadmissible triples. Normalize the resulting row polynomial by \(f^u\); the multinomial moment identity
\[
 \mathbb E[(a)_i(b')_j(c')_k]
   =(u)_{i+j+k} B^{j+k}Y^k/(C+BY)^{i+j+k}
\]
(with falling factorials) proves that the normalized row coefficient of r-order k is a polynomial in u of degree at most 2k over \(\mathbb Q(B,Y)\). No positivity of this algebraic normalization is asserted.

At r=0, J has row polynomial \(f^u\). By symmetry and uniqueness of elimination, \(E=W U_0^t W^{-1}\). Since \(W_u/W_z\) has valuation u-z, only the first two subdiagonals enter through order two. Explicitly
\[
 [r]E_{u,u-1}=u(u-1)B/C.
\]
Consequently the normalized J row at order one has degree at most two in u. The first-order formula (also derived in the preceding manuscript) is
\[
 [r]J_u(Y)=u B Y f^{u-1}+\binom u2 Y^2 f^{u-2}P(Y),\quad
 P(Y)=Q+(B+7B^2)Y+B^2Y^2,\quad Q=B(6+9B+5B^2)/C.
\tag{4}
\]
It follows from (1) and the displayed E coefficient, or by comparison at u=0,1,2 with the degree bound just proved. Put a=u-1. From (4),
\[
 [r](U_0)_{a,a+1}=-aB^2/C^2+
 \binom a2((B+7B^2)/C^2-2BQ/C^3).
\]
The other needed E coefficients are
\[
\begin{split}
 [r^2]E_{u,u-1}
 &=u\left([r](U_0)_{a,a+1}+a^2(B+3/2)B/C\right),\\
 [r^2]E_{u,u-2}
 &=u(u-1)\binom{u-2}{2}B^2/C^2 .
\end{split}
\]
Terms with negative indices are omitted, equivalently their polynomial prefactors vanish. Subtracting these lower elimination terms from the row of K proves that the normalized J row at order two is a polynomial in u of degree at most four.

For an explicit certificate of its coefficients, let \(J_u(Y)=\sum_v J_{uv}Y^v\). The second-order identity can also be given as
\[
 [r^2]J_u(Y)=\sum_{d=2}^4 (u)_d Y^d f^{u-d} A_d(Y),
\]
where
\[
\begin{split}
 A_2&=B(15B^3+36B^2+24B+5)/(2C^2)+5B^2Y,\\
 A_3&=B(78B^5+315B^4+497B^3+411B^2+141B+14)/(6C^3)\\
 &\quad +B(139B^6+615B^5+1053B^4+896B^3+369B^2+63B+1)Y/(6C^4)\\
 &\quad+B^2(49B+4)Y^2/6+B^3Y^3/2,\\
 A_4&=P(Y)^2/8.
\end{split}
\tag{5}
\]
As usual terms with (u)_d=0 are omitted.

On the path side of (3), a normalized ordinary-path sum at order one is a polynomial in u of degree at most two, and at order two has degree at most four. To see this, at base weights the step rises are independent choices of 1 and 2, normalized by f. The time quantity h counts subsequent step indices, while y is the sum of rises at preceding indices. A first-order mark in (3) uses at most two distinct step indices; two such marks use at most four. The single second-order mark uses at most three: expand the binomial of y as a sum over two earlier indices plus the single-index binomials of their rises. Fixing an ordered equality pattern of the participating indices gives a binomial coefficient in u and an expectation independent of u, proving the degree bound. A length-two edge occurs only once, at order two; its contribution before normalization is
\[
 Y^3 f^{u-2}\left(\binom u2\ell_2+\binom u3\ell_3\right),
\]
which has normalized degree at most three.

Thus equality of normalized row coefficients on the five indices u=0,...,4 proves the full identity for all u. The [exact local certificate](../sims/upper-second-agent18.py) computes these five rows in \(\mathbb Q(B)[r]/(r^3)\) by the Gaussian recurrence, equation (1), ordinary triangular elimination (not the displayed E coefficients), and a separate path recurrence using (3). It compares all 75 coefficients exactly. These finite symbolic identities, together with the polynomial-degree arguments above, are an all-index algebraic proof. Formula (5) is an alternative explicit description of those same coefficients.

## 3. Second relative coefficient at fixed B, slack at least six

The Cauchy--Binet identity from the previous manuscript is
\[
 \det K[U,V]=\sum_{Z\le U,V}
 \left(\prod_i W_{u_i}/W_{z_i}\right)
 \frac{\det J[Z,U]\det J[Z,V]}{\prod_i D_{z_i}}.
\tag{6}
\]
The lists Z increase strictly; the inequalities are componentwise. The ratio \(W_u/W_z\) is polynomial, with valuation u-z and nonnegative coefficients. For \(Z_0=\min(U,V)\), every aligned position has equality on at least one side. In an upper triangular minor, an aligned equality forces the diagonal pivot and splits the determinant, so all denominators \(D_{z_i}\) in this term cancel exactly. The remaining factors are upper minors and possibly extra diagonal pivots, with combined base \(C^S B^\delta\), and their first two relative corrections have positive path expansions by Section 2. Multiplying by the W ratios preserves positivity and needs at most a C^6 denominator after factoring the base.

For the coefficient of r^{D_-+2}, the only other lists Z have deficiency \(k=\sum_i(\min(u_i,v_i)-z_i)\) equal to one or two. Their combined base after dividing by the r-constant pivots is \(C^{S-3k}B^{\delta+2k}\) times the two ordinary-path counts. At k=2, only this r-constant term can contribute, and it is nonnegative.

At k=1, precisely one aligned coordinate a is decreased to z=a-1. All other coordinates have equality with at least one of U,V. At order zero the J-minors are sums over vertex-disjoint ordinary paths with the sorted source-sink matching. At order one they are the same families with a single ordinary edge marked by its first-order weight divided by its base weight. In the quotient by the pivots, the derivative subtracts for each source z_j the logarithmic derivative of its all-rise-one diagonal path. For each unchanged coordinate, one of the two families already has that exact diagonal path, and cancels this subtraction path by path.

For the exceptional lowered coordinate, one of the two sinks equals a=z+1, so that path has exactly one rise-two step. If the base families do not exist the summand vanishes through order one by the same upper-support path model. Otherwise z>=1. Let h in [0,z-1] be the number of steps after its unique rise-two step. Relative to the all-rise-one path from (-z,0), the rise-two step replaces the corresponding rise-one mark by h; all subsequent y values increase by one. The loss of diagonal logarithmic derivative is therefore
\[
 B/C+(z-1)p'/C+h((p-2p')/C-1)
 = B/C+(z-1)B^2(B+3)/C^3+h(B-1)^3/C^3.
\]
The W ratio at this coordinate contains the extra factor
\[
 W_{z+1}/(rW_z)=q^z[z+1]_q(1+B(q^z-1)).
\]
Its normalized first derivative is \(z(B+3/2)\). The difference between this derivative and the possible mark loss has numerator over C^3
\[
 zB^4+(7z/2-h)B^3+(9z/2+3h+1)B^2+
 (11z/2-3h-1)B+(3z/2+h).
\tag{7}
\]
Every coefficient is nonnegative for z>=1 and 0<=h<=z-1. All other marks and W-factor derivatives are nonnegative in the localized cone. This is a pathwise compensation of the only uncanceled pivot; it does not assume that dividing a positive polynomial by an arbitrary positive polynomial preserves coefficient signs.

In summary, for k=0 the denominator bound is C^6, for k=1 it is C^3 in addition to the base exponent S-3, and for k=2 no further denominator occurs. Thus S>=6 clears all denominators without subtraction, proving
\[
 [r^{D_-+2}]\det K[U,V]\in\mathbb Q_{\ge0}[B]\qquad(S\ge6).
\tag{8}
\]
This covers in particular the desired low-B slices b<c at those slacks.

## 4. All high-B slices by diagonal rescaling

To treat the valuation change for b>=c, introduce an independent variable X and the polynomial matrix
\[
 \widehat K_{uv}=r^u K_{uv}(X/r,r).
\]
This is polynomial by the entry B-degree bound \(b\le u\). Its upper elimination factor is \(\widehat J_{uv}=r^u J_{uv}(X/r,r)\). To justify computing it through r^2 from Section 2, use the degree at infinity in B on rational functions. Every coefficient of \(J_{uv}\) has B-degree at infinity at most u. Indeed K has that row bound; ordinary recursive elimination gives the coefficients of E_{uz} degree at most u-z, since the pivot \(D_z\) has row bound z and initial coefficient \(C^z\), so its inverse has coefficient bound -z. Induction on the eliminated rows proves the claim. It follows that the substitution and scaling map the fixed-B r^3 remainder into r^3 times \(\mathbb Q(X)[[r]]\), with no negative r-powers, and the triangular factors transform as asserted. In particular \(\widehat D_u|_{r=0}=X^u\).

The corresponding path edges are multiplied by r to the power of their time length. Using
\[
 p=4B-2+O(B^{-1}),\quad p'=B+1+O(B^{-1}),\quad
 (p_2,p_3,p_y)=(5,8,1)B+O(1),\quad
 (\ell_2,\ell_3)=(1,9/2)B^2+O(B),
\]
the scaled path weights modulo r^3 are explicitly
\[
\begin{array}{c|c}
(1,1)&X+r(1+X(1+4h+y))+r^2(-2h+y+X(5h+8\binom h2+\binom y2))\\
(1,2)&X+r h X+r^2 h y X/2\\
(2,3)&r^2X^2(h+(9/2)\binom h2).
\end{array}
\tag{9}
\]
The constant part -2h+y of the first edge's second-order weight can be negative, so a separate compensation is essential.

**Scaled upper lemma.** All coefficients at r-orders 0,1,2 of every minor of \(\widehat J\) are nonnegative polynomials in X.

The same determinant path involution and compatibility proof apply over the signed polynomial ring. Families with a long edge have nonnegative weight at the only contributing order, r^2. For an ordinary vertex-disjoint family let T be its total number of steps, and s its number of rise-one edges. All r^2 terms are manifestly positive except possible X^{T-1} terms involving the constant part of the second-order mark. Write \(b_f=1+4h_f+y_f\) on a rise-one edge and \(b_f=h_f\) on a rise-two edge. The combined coefficient in that family at r^2 X^{T-1} is
\[
 \sum_{e:\mathrm{rise1}}(-2h_e+y_e)
 +\sum_{e:\mathrm{rise1}}\sum_{f\ne e} b_f .
\tag{10}
\]
For s>=2, each rise-one f occurs s-1 times in the double sum, providing at least 4h_f to compensate its loss 2h_f. For s=0 there is no loss. The sole remaining case is s=1. In a sorted family exactly one path, of source index u, has sink 2u-1; all others are all-rise-two paths. Every position of its unique rise-one edge is allowed: compared to its all-rise-two trajectory it is lower by at most one unit, while the other trajectories are separated from that trajectory by at least two units whenever both exist. Thus the u choices of the special edge form a whole group of disjoint families. If the edge has h remaining steps, its height is \(2(u-1-h)\), and the other edges of that path supply \(\binom u2-h\) in the inner sum. Ignoring the nonnegative contributions of all other paths, the total of (10) across the u positions is at least
\[
 \sum_{h=0}^{u-1}\left[\binom u2-h+2(u-1-h)-2h\right]
 =u(u-1)^2/2\ge0.
\]
This proves the lemma, including the zero-step boundary.

The scaled symmetrizer is \(\widehat W_u=r^u W_u(X/r,r)\). Its ratios for u>=z have the exact form
\[
 \widehat W_u/\widehat W_z
 =r^{2(u-z)}\prod_{h=z}^{u-1}q^h[h+1]_q(1+X[h]_q),
\]
and are polynomial nonnegative. Apply (6) to the scaled factors. The minimum index list \(Z_0=\min(U,V)\) has valuation 2D_-, and its pivots cancel exactly, as in Section 3. Its relative coefficient of order two is polynomial nonnegative by the scaled upper lemma. The lists of deficiency one have valuation at least 2D_-+2 and contribute only their r-constant upper minors and pivot inverses. At r=0 the scaled J entry is \(X^u\binom u{v-u}\), so the combined numerator contains \(X^{2\sum Z}\), and the pivot denominator is \(X^{\sum Z}\); the remaining monomial and both ordinary path determinants are nonnegative. Higher deficiency cannot contribute. We obtain
\[
 [r^{2D_-+2}]\det\widehat K[U,V]\in\mathbb Q_{\ge0}[X].
\tag{11}
\]
For b>=c, the original second-excess monomial \(r^{D_-+b-c+2}B^b\) becomes \(r^{D_-+b-c+2+C_U-b}X^b=r^{2D_-+2}X^b\). Thus (11) proves every high-B second-excess coefficient without any slack restriction.

Finally, if b<c and S>=6, use (8). If b<c and S<=5, then b<=c-1=delta+S-1<=delta+4, and Agent 20's five displacement bands apply. These exhaust all feasible slices.

## 5. Reproduction, scope and remaining task

The standard triangular elimination / exact path recurrence checker is [upper-second-agent18.py](../sims/upper-second-agent18.py). Run with SymPy, e.g. python upper-second-agent18.py --numeric-n 7. It passes 75 exact symbolic coefficient identities (the five sufficient rows), 768 supplemental rational numeric identities, and the weight and pivot-loss numerator checks. The independent [signed-packing replay](../sims/central-lower-agent18.py) also checks the first three levels of 1,871 B-slices from 690 minors on indices 0..6 (seed 181303, orders 1..4); 409 infeasible pairs vanish. Those finite tests are diagnostics, not the proof of the unbounded minor theorem.

The new structural ingredients are the height-dependent second-order upper network, pathwise compensation of the single lowered-source pivot derivative, and the dual rescaling with one-rise-one family averaging. An unrestricted upper network at higher r-orders, or a full polynomial central TN proof, is still missing. The fixed-B localized path positivity alone is not sufficient for arbitrary r-orders, nor does the scaled upper lemma alone establish the original mixed conjecture. No original-problem count change.
