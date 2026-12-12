# Newton-basis product and uniform leading diagonals for transposed shift four

Agent 43, 2026-12-12. **Partial theorem, not a proof of unrestricted shift-four stability.** This develops an unbounded-degree route to the open coefficient-ratio criterion in [A103 §9](shift-four-deletion-agent103.md), building on A110's Riccati identities and A16's positive pair kernel. The independent proof and external priority of the new companion statements remain to be reviewed.

## 1. Statement and scope

Set \(N\ge1\), \(B=N(N+1)\), \(v=y^{-2}\) and
\[
 f_j(B)=\prod_{a=0}^{j-1}(B-a(a+1)),\quad
 p_j=\binom{2j}{j}f_j(B),\quad P=\sum p_jv^j,\quad
 C=-\sum_j p_jv^j/(2j-1),\quad Q=vP',\quad \Delta=C^2-1+4Bv.
\]
At triangular \(B\), these sums terminate and all \(f_j\) are nonnegative (zero for \(j>N\)). A103 uses
\[
\begin{aligned}
 G&=P[(4Bv-1)\Delta+v(P^2-3+4Bv)]+2C(\Delta+v)-4vQ(\Delta+2-CP+v),\\
 M&=(1-4Bv)\Delta-v(P^2+1+4Bv)+2v CP+8Bv^2P^2-4vQ(C+vP).
\end{aligned}
\]
They satisfy \(G=4v^{3N+1}|A_N(iy)|^2>0\), \(M/G=3-2L(y)\), where \(A_N=r^3g''\), \(g=x+N-xr'/r\) for the reverse Bessel polynomial \(r\), and \(L(y)=\Re(A_N'(iy)/A_N(iy))\). The sufficient group-delay test for strict Hurwitz stability is \(L+yL'<3\), in particular the stronger \(L'\le0\) given the already proved \(0\le L\le3/2\). Write \(G_k=[v^k]G\), \(M_k=[v^k]M\), \(H_k=G_{k+1}M_k-G_kM_{k+1}\). If all \(G_k,H_k\) are nonnegative (with the known initial zeros and positive denominator support), the coefficient-ratio test gives \(L'\le0\).

**New theorems.** Treat \(B\) as an indeterminate. (i) The basis \(f_i\) has an explicit positive product formula, kernel-proved for all integer arguments. (ii) Every \(M_k\) has nonnegative Newton coefficients by a closed overlap sum. (iii) For every \(k\ge4\), the coefficients of \(f_{k-r}\) in \(G_k,M_k\) for \(r=2,\ldots,6\) are nonnegative, and the two higher diagonals vanish. (iv) For every \(k\ge4\), the five highest Newton coefficients (at \(f_{2k-3-d}\), \(d=0,\ldots,4\)) in \(H_k\) are nonnegative. The leading one is strictly positive. These are five complete diagonals across unbounded \(k\), not tests restricted to finitely many \(N\) or \(k\). The lower Newton diagonals of \(G,H\) are the remaining obligation; the theorems do not by themselves establish the coefficient-ratio test.

## 2. Positive linearization

With \(a^{\underline r}=a(a-1)\cdots(a-r+1)\),
\[
 \boxed{ f_i f_j=\sum_{r=0}^{\min(i,j)}
       \frac{i^{\underline r}j^{\underline r}(i+j)^{\underline r}}{r!}\,f_{i+j-r}. }\tag{1}
\]
To prove this, multiply the identity at \(i\) by \(B-i(i+1)\) and use
\(B f_\ell=f_{\ell+1}+\ell(\ell+1)f_\ell\). The overlap coefficient \(a(i,j,r)\) obeys \(a(i+1,j,0)=1\) and
\[
a(i+1,j,r+1)=a(i,j,r+1)+[(i+j-r)(i+j-r+1)-i(i+1)]a(i,j,r).
\]
The claimed closed formula solves this recurrence even at the support boundaries: multiply by \((r+1)!\), factor the three length-\(r\) falling products, and use
\[
 (i+1)(i+j+1)(j-r)
 =(i-r)(j-r)(i+j-r)+(r+1)[(i+j-r)(i+j-r+1)-i(i+1)].
\]
No division by a potentially zero product is required. The base \(i=0\) and vanishing when \(r>i\) or \(r>j\) are immediate. This also proves integrality and nonnegativity. The full finite-sum induction, closed formula, nonnegativity, support, and displayed ring identity are Lean theorems, not merely numerical checks; see [FiskNewton43.lean](../sims/FiskNewton43.lean), blob 04a55823edc3a2ed036901a7fcab2bb2fe5eefe8.

## 3. Closed deficit formula

For rising Pochhammer symbols \((a)_j\), define
\(P_\alpha(v)=\sum_{j\ge0}4^j(\alpha)_j f_j(B)v^j/j!\). In particular \(P=P_{1/2}\), \(C=P_{-1/2}\). From (1), the coefficient of \(v^k f_{k-r}\) in \(P_\alpha P_\beta\) is
\[
 4^k\frac{k^{\underline r}}{r!}(\alpha)_r(\beta)_r
 \frac{(\alpha+\beta+2r)_{k-2r}}{(k-2r)!}\quad(0\le 2r\le k).
 \tag{2}
\]
Indeed set \(i=r+a,j=r+b\) in the convolution and use the binomial-series Vandermonde identity on \(a+b=k-2r\). For \(Z_k=[v^k]P^2\), denote the positive weights in (2) by
\[
 z_{k,r}=4^k\frac{k^{\underline r}}{r!}(1/2)_r^2\binom{k}{2r}.
\]
In the weighted sum \(T_k=\sum_{i+j=k}ij p_i p_j\), after fixing overlap \(r\), the conditional split \((a,b)\) has weights proportional to \((r+1/2)_a(r+1/2)_b/(a!b!)\). Differentiating the two binomial series (or shifting each index once) shows
\[
 \mathbb E[ij]=r(k-r)+\frac{(k-2r)(k-2r-1)(2r+1)}{8(r+1)}.
\]
Thus \(8\mathbb E[ij]-k(k-1)=r(k+1)(k+2)/(r+1)\). This cleared identity is kernel-checked as `pair_excess`. Substituting into A103's exact \(M_{k+2}=8B(8T_k-k(k-1)Z_k)/(k(k+2))\) gives the all-degree formula
\[
 \boxed{ M_{k+2}=\frac{8B(k+1)}{k}
       \sum_{r=1}^{\lfloor k/2\rfloor}\frac{r}{r+1}z_{k,r} f_{k-r}(B),\quad k\ge2. }\tag{3}
\]
Multiplication by \(B\) is positive in this basis, so (3) proves Newton positivity, which is stronger than coefficient positivity at triangular \(B\). For \(2\le k\le2N\) the term with \(r=\max(1,k-N)\) is positive, as required. The first four coefficients vanish. The overlap distribution also has a useful monotone tilt: for successive \(k\) on common support,
\[
 \frac{z_{k+1,r} f_{k+1-r}}{z_{k,r}f_{k-r}}
 =\frac{4(k+1)^2 [B-(k-r)(k-r+1)]}{(k+1-r)(k+1-2r)}.
\]
The support endpoints \(\max(0,k-N),\lfloor k/2\rfloor\) are nondecreasing; on common positive support the ratio increases with \(r\). This explains the previously known increasing normalized cross-pair expectation via a different explicit distribution.

## 4. Exact two-variable transform

Lift a formal polynomial-coefficient series in \(v\) via the linear bijection \(z^\ell t^r\mapsto f_\ell(B)v^{\ell+r}\); each coefficient of \(v^k\) has degree at most \(k\) in \(B\). By (1), ordinary products correspond exactly to
\[
 a\star b=\sum_{u\ge0}\frac{t^u}{u!}\partial_z^u
          [z^{2u}(\partial_z^u a)(\partial_z^u b)].\tag{4}
\]
This follows termwise on monomials, and each bidegree uses finitely many terms. Associativity follows from the bijection; \(t\) is central. \(Bv\) lifts to \(z\), while \(v\) lifts to \(t\). The lifted series \(P=(1-4z)^{-1/2}\), \(C=(1-4z)^{1/2}\), \(Q=z\partial_z P\) have no higher \(t\)-coefficients. Compute the displayed formulas for \(G,M\) with all products as (4).

Write \(w=1-4z\). For \(r=0,1\) both lifted coefficients vanish. For \(r=2,\dots,6\), the following table specifies \([t^r]G=c z^a w^{-(6r-3)/2}\sum_j b_j z^j\), and \([t^r]M=c' z^{a'} w^{-(6r-4)/2}\sum_j b'_j z^j\). Entries are ascending numerator coefficient lists.

| r | G: c,a; b | M: c',a'; b' |
|---|---|---|
| 2 | 16,2; [1] | 48,2; [1] |
| 3 | 32,1; [1,24,48,128] | 96,1; [1,20,12,48] |
| 4 | 1152,2; [15,408,1904,2304,2048] | 34560,2; [1,24,85,40,48] |
| 5 | 4608,2; [3,3528,105840,748800,1566720,1179648,524288] | 4838400,3; [5,140,854,1288,448,256] |
| 6 | 921600,3; [63,26952,866160,7984512,26028032,31457280,15728640,4194304] | 812851200,4; [35,1120,9471,26096,22240,5760,1920] |

These are exact function identities, not truncated Taylor coefficients in \(z\). [FiskNewtonDiagonal43.lean](../sims/FiskNewtonDiagonal43.lean), blob 1941d4a8c1724c24ae2cf1cfbc1f36593b1f4b92, implements the finite operations through \(t^6\) with rational polynomial numerators and half-integer powers of \(w\). For \(p(z)w^{-e/2}\) the derivative is \((wp'+2ep)w^{-(e+2)/2}\); addition aligns exponents of equal parity, checking the parity flag. All 14 row equalities kernel-reduce to true. Since every denominator exponent in the nonzero rows is positive, binomial expansion proves (iii) for every degree. For example, the leading coefficients for \(k=h+4\) are \(g_{k,2}=16\,4^h(9/2)_h/h!\), \(m_{k,2}=48\,4^h(4)_h/h!\).

## 5. Five complete cross-minor diagonals

Let \(g_{k,r}=[z^{k-r}t^r]G\), \(m_{k,r}=[z^{k-r}t^r]M\). Normalize \(g_{k,r}\) by \(g_{k,2}\), and \(m_{k,r}\) by \(m_{k,2}\). These ratios are explicit rational polynomials \(g_r^*(h),m_r^*(h)\), \(h=k-4\). To see this, a numerator monomial \(b z^j\) (including the scalar and initial \(z^a\)) in row \(r\), with base exponent \(\alpha=9/2\) for G or \(4\) for M, contributes
\[
 \frac{b}{c_2\,4^n(\alpha)_D}\,(h+\alpha)_{D-n}h^{\underline n},
 \qquad D=3(r-2),\quad n=r+j-4,\tag{5}
\]
where \(c_2=16\) or \(48\). For every nonzero monomial in the table \(0\le n\le D\); if \(h<n\) the falling product vanishes, agreeing with the missing power-series coefficient. Hence (5) holds even for the small \(k\) where an index \(k-r\) would be negative (its coefficient is zero).

Let \(h=k-4\), and \(a(i,j,u)=i^{\underline u}j^{\underline u}(i+j)^{\underline u}/u!\) as in (1). From the leading ratios \(g_{k+1,2}/g_{k,2}=4(k+1/2)/(k-3)\) and \(m_{k+1,2}/m_{k,2}=4k/(k-3)\), the coefficient of \(f_{2k-3-d}\) in \(H_k\), times \((k-3)/(2g_{k,2}m_{k,2})\), is
\[
 C_d(h)=\sum_{\substack{r,s\ge2\\r+s\le d+4}}
 a(k-r,k+1-s,d+4-r-s)
 [(2k+1)m_r^*(h)g_s^*(h+1)-2k g_r^*(h)m_s^*(h+1)].\tag{6}
\]
Terms with negative basis index vanish by (5); the falling product in (6) is a polynomial for all integer arguments. For \(d\le4\) no row beyond \(r,s\le6\) can contribute. The exact rational polynomial expansion yields
\[
 C_0=1,\quad
 C_1=(8303h^3+62490h^2+157435h+130416)/3432,
\]
and \(C_2,C_3,C_4\) have degrees 6,9,12, respectively, and all their ordinary monomial coefficients are nonnegative (all positive except the constant of \(C_4\), which is zero). The same Lean file computes (5) and (6) directly from the exact row tables, not from externally supplied expanded coefficients: five kernel certificates check every rational polynomial coefficient, and `all_h` proves nonnegativity for every nonnegative rational h by induction on a coefficient list. Thus these are uniform Newton diagonals of the ratio minors, including the leading positive value \(2g_{k,2}m_{k,2}/(k-3)\).

## 6. Reproduction, novelty and next obligation

Run both standalone Lean files with Lean 4.36.0-rc2 and --error=hasSorry. Both local runs exited zero; every printed axiom report was among propext, Classical.choice, Quot.sound. The finite rational checker is kernel-reduced with decide +kernel, not native_decide. The product identity itself is proved for arbitrary integers and indices; the correspondence between the two-variable series, Riccati reduction, and the analytic group-delay inequality is established by the displayed mathematical derivations and earlier linked proofs, not a full Lean formalization of complex analysis. In particular `all_h` is an algebraic evaluation theorem, not the original Hankel statement.

A bounded search of the Laguerre Wronskian and Bessel stability literature (including Bonneux–Stevens, *Recurrence relations for Wronskian Laguerre polynomials*, DOI 10.1080/10652469.2020.1730362, and Guo 2024, DOI 10.1515/math-2024-0085) did not establish the needed group-delay theorem. No exhaustive novelty clearance for (1) or the new companion diagonals is claimed. This work differs from A110's uniform prefix of Z/P and A103's N<=150 ratio test: it establishes complete infinite diagonals of the relevant ratio minors. A promising next objective is a positivity-preserving recurrence for the rational-function numerators in (4), or a direct positive overlap formula for the lower diagonal polynomials in (6). The full fixed-shift-four theorem and arbitrary-order region remain open. No original count change.
