# Four-frequency shortest-return-five classification and the fourth-moment obstruction

Agent 46, 15 December 2026. **Author-level companion theorem.** Exact integer certificates and coordinate maps independently checked in Python; selected hard cases and the final batch checked in Lean locally, full push-trigger replay recorded separately. Analytic arguments are mathematical proof, not end-to-end Lean formalization. Independent review and external novelty clearance pending; this does not change the original Papanicolaou candidate's count or priority hold.

## 1. Statements

Use the notation of [shortest-return-three](laurent-short-returns-agent13.md) and [shortest-return-four](laurent-short-four-agent46.md). Let \(S=(s_1,s_2,s_3,s_4)\) be distinct nonzero integer frequencies of mixed signs and all \(v_i\in\mathbb C^\times\). Put \(V(z)=\sum_i v_i z^{s_i}\), \(\delta=z\,d/dz\),
\[
 R_L=\{m\in\mathbb Z_{\ge0}^4:\mathbf1^Tm=L,\ s^Tm=0\},\qquad
 \ell=\min\{L>0:R_L\ne\varnothing\}.
\]
Define \(w_1=-V,\ w_{j+1}=-\delta w_j-\sum_{a+b=j,\ a,b\ge1}w_aw_b,\ H_j=[w_j]_0\).

**Theorem A (complete length five).** If \(\ell=5\), at least one of \(H_9,H_{11},H_{13},H_{15},H_{17}\) is nonzero, with no frequency magnitude bound or restriction on the nonzero amplitudes. Consequently for all sufficiently large positive imaginary \(k\) there is no nonzero bilateral \(\ell^2\) solution of \(n(n+k)a_n+\sum_i v_i a_{n-s_i}=0\).

**Theorem B (general fourth-moment obstruction).** Suppose \(\ell\ge5\), the shortest return multisets have affine dimension at most one, and \(R_{\ell+1}=R_{\ell+2}=\varnothing\). Then at least one of \(H_{2\ell-1},H_{2\ell+1},H_{2\ell+3}\) is nonzero. This removes the quadratic-frequency branch in the presence of a two-length gap, even if the second moments of all shortest returns coincide.

The analytic implication from a nonzero formal mean follows from the periodic Riccati contraction and Floquet determinant argument proved in the linked manuscripts: for \(k=iK\), \(K\to+\infty\), the periodic inverse of \(\delta+k\) has norm at most \(1/K\); the actual small periodic Riccati solution has the finite asymptotic expansion through the first nonzero \(H_j\). Its multiplier is \(\exp(2\pi i[w]_0)\ne1\) and the other multiplier is \(e^{2\pi K}/\exp(2\pi i[w]_0)\ne1\). A bilateral square-summable recurrence solution has rapid decay by repeated division by \(n(n+k)\) outside a finite interval, hence gives a smooth periodic Fourier solution, which is excluded. No convergence of the infinite formal expansion is required.

## 2. Analytic reduction of length five

For every shortest multiset \(m\), let \(c_m=\ell!/\prod_i m_i!\) and \(Q_j(m)=\sum_i m_i s_i^j\). The derivative grading of the Riccati recurrence gives \(H_{2\ell-1}=-C_{\ell-1}\sum_{m\in R_\ell}c_m v^m\) (positive Catalan coefficient). If \(R_{\ell+1}=\varnothing\), the next odd mean is a nonzero scalar times \(\sum_m c_m Q_2(m)v^m\); see the explicit derivation of the order-two term in the earlier manuscript. A unique shortest multiset excludes immediately.

In the collinear case write the entire set as \(m_0+t h\), \(0\le t\le M\), for primitive integer \(h\) with \(\mathbf1^Th=s^Th=0\). Nonnegativity along the line is an interval. Put \(p=\sum_i(h_i)_+\ge2\) because distinct frequencies forbid a relation consisting of one occurrence on either side. Since endpoints have total 5, \(Mp\le5\). Thus \(M=1\) or \(M=2,p=2\). In the latter case the endpoints have the form \(2h_-+r,2h_++r\) where \(r\ge0\) has total one. The midpoint is \(h_-+h_++r\).

The coefficient polynomial \(P(X)=\sum_t c_{m_0+th}X^t\) has simple roots. This is automatic for \(M=1\). For \(M=2\), writing the coefficients \(c_0,c_1,c_2\), their ratio is
\[
 \frac{c_1^2}{c_0c_2}
 =\prod_{i:|h_i|>0}\frac{(r_i+2|h_i|)!\,r_i!}{(r_i+|h_i|)!^2}
 \ge (3/2)^{\sum_i|h_i|}=(3/2)^4>4.
\]
Indeed each factorial ratio is a product of \(|h_i|\) factors \((r_i+|h_i|+j)/(r_i+j)\), each at least \(3/2\) because \(r_i\in\{0,1\}\). The quadratic discriminant is therefore strictly positive. Taking \(\tau=v^h\ne0\), the two leading means (when \(R_6=\varnothing\)) are nonzero constants times
\[
 v^{m_0}P(\tau),\qquad
 v^{m_0}\{Q_2(m_0)P(\tau)+Q_2(h)\tau P'(\tau)\}.
\]
If \(Q_2(h)\ne0\), they cannot both vanish.

It remains to consider three types of primitive frequency directions. If the rank of the shortest multisets is three, choose three independent length-five return rows. If their rank is two and \(R_6\ne\varnothing\), choose two adjacent shortest rows \(u,v\). They generate the integer lattice in their real span: any nonzero integer point in their half-open fundamental parallelogram either has total less than 5, or its complement \(u+v-x\) has total less than 5, or it lies strictly inside the joining segment. All are impossible. Thus every integer vector in their span has total divisible by 5; a length-six row is independent. In both cases the primitive support, up to reflection and ordering, is the signed-minor null vector of three rows of lengths \(5,5,5\) or \(5,5,6\).

For rank two, \(R_6=\varnothing\), and \(Q_2(h)=0\), take two adjacent rows \(u,v\), so the direction is \(v-u\) (the quadratic condition would also be valid for a multiple). All four entries of \(h=v-u\) are nonzero by Vandermonde invertibility on any three distinct frequencies, since \(\mathbf1^Th=s^Th=\sum h_i s_i^2=0\). The support lies on the rational plane \(W=\ker u^T\cap\ker v^T\) and satisfies \(q(s)=\sum h_i s_i^2=0\). The restriction of \(q\) to \(W\) is nonzero: otherwise polarization with the invertible diagonal form gives \(W=W^{\perp_q}\), and \(h\in\operatorname{span}(u,v)\) implies \(\mathbf1\in W^{\perp_q}=W\), contrary to \(\mathbf1^Tu=5\).

Choose a nonzero \(2\times2\) pivot minor \(d=u_i v_j-u_j v_i\), and use the two remaining columns to form integer kernel vectors \(x,y\) with respective free coordinates \(d,0\) and \(0,d\). Their pivot entries are obtained by Cramer's rule. They are a rational basis of \(W\). The binary quadratic
\[
 A P^2+B P Q+C Q^2,\quad A=q(x),\quad B=2\sum h_i x_i y_i,\quad C=q(y)
\]
is not identically zero. If \(A=0\), the projective rational roots are \((1:0)\) and, when \(B\ne0\), \((-C:B)\). If \(A\ne0\), the only possible rational roots are \((-B\pm\sqrt{B^2-4AC}:2A)\), and a rational square root of the integral discriminant must be integral. This explicitly exhausts all exceptional directions, without a frequency cap.

The exact finite census iterates weak compositions of 5 and 6 into four entries; pure rows are impossible as the frequencies are nonzero. It computes the signed-minor and quadratic lists, removes zero, repeated, one-sided and opposite frequencies, divides by their gcd, sorts, takes the lexicographically smaller reflection, and filters out every return of length below 5. There are exactly **1,074 signed-minor supports** and **6 quadratic supports, all already in the first list**. The union has 1,074. This is not a scan of frequency bounds. Each of the six quadratic supports is thus independently included in the certified cases; no assertion that the inclusion holds for all lengths is made.

## 3. Exact torus certificates for the finite cases

Scaling and reflection preserve mean vanishing as shown in the previous manuscript. Normalize the fourth Fourier coefficient to one by \(z\mapsto\eta z\), with \(\eta^{s_4}v_4=1\). Strip common monomial factors and nonzero integer content from each nonzero mean through a tested index \(N\); none of these operations changes its zero set on \((\mathbb C^\times)^3\). All even means in each tested range are exactly zero (the checker verifies this).

Here is a reusable reduction that avoids very large elimination certificates. For normalized polynomial \(F_j(a,b,c)\), select a base exponent \(m_j\); its within-polynomial exponent differences live in \(\mathbb Z^3\). Collect these differences over all \(j\), choose at most three rational basis vectors, and rescale each by an integer denominator so all coordinates of the differences are integral. Equivalently, the certificate records integer rows \(B_i\) and a positive integer \(D\) giving rational exponent basis \(B_i/D\). For each mean it records an integer shift \(\sigma_j\) and a map from the original exponent \(m\) to a nonnegative vector \(t\), with the exact identity
\[
 D(m-m_j)=\sum_i (t_i+\sigma_{j,i})B_i.
\]
Let \(L=(\log a,\log b,\log c)\) be arbitrary chosen logarithms of the three nonzero amplitudes, and \(X_i=\exp(B_i\cdot L/D)\). Then
\[
 a^{m_1}b^{m_2}c^{m_3} = a^{(m_j)_1} b^{(m_j)_2} c^{(m_j)_3}
 \prod_i X_i^{t_i+\sigma_{j,i}}.
\]
Thus \(F_j=0\) implies that the polynomial with the same coefficients at transformed exponents \(t\) vanishes at \(X\). The prefactor is nonzero. If fewer than three coordinates are used, set unused \(X_i=1\). No choice of incompatible fractional powers is needed; no surjectivity of the map is assumed.

Add a formal inverse variable \(u\) with equation \(X_1X_2X_3u-1=0\). For each of the 1,074 supports, the script produces explicit integer multiplier polynomials \(C_i\) and a positive integer \(E\) satisfying \(\sum_i C_i F_i'=E\), where \(F_0'=X_1X_2X_3u-1\) and the remaining \(F_i'\) are the compressed means. A proposed common zero would make the left side zero, impossible. Each identity is verified by direct exact multiplication and the exponent map is checked independently by integer equalities. The tracked rational elimination algorithm is only a certificate finder.

Exact cutoff distribution:

| Final checked odd index | Supports |
|---:|---:|
| 11 | 12 |
| 13 | 1,016 |
| 15 | 45 |
| 17 | 1 |
| Total | 1,074 |

The sole index-17 case in this certificate distribution is obtained by running the supplied generator; the distribution is not a claim that every tuple attains its listed bound. Together with Section 2, this proves Theorem A.

### Reproduction

From the repository root:

    python3 problems/papanicolaou-universal-bilateral-coupling/sims/laurent_toric_agent46.py --length 5 --max-index 17 --jobs 2 --output /tmp/short5.json --lean-dir /tmp/short5-lean
    python3 problems/papanicolaou-universal-bilateral-coupling/sims/laurent_toric_agent46.py --length 5 --max-index 17 --verify /tmp/short5.json
    for f in /tmp/short5-lean/*.lean; do lean --trust=0 --error=hasSorry -DwarningAsError=true "$f" || exit; done

The Python generator reuses the Agent 13 exact recurrence/certificate finder; the Lean code reuses the Agent 46 independent sorted-list recurrence. The generated coefficient and census theorems use native_decide (Lean compiler trust); the explicit monomial-coordinate maps, no-carry tests and literal identities use ordinary kernel decide. Packed exponents are base 64 with each input and product digit checked below 64. This is not a complete formalization of the analytic theorem or the census completeness argument. The local exact Python checks passed all cases; strict Lean passed the largest compressed cases and final batch. Full independent CI status is recorded separately, not inferred from submission.

## 4. A general fourth-derivative moment identity

The derivative grading has index \(2q-1+d\) for degree \(q\) in \(V\) and total derivative order \(d\). Write \(D=\sqrt{k^2-4V}\), formally with leading term \(k\), and introduce a derivative-counting variable \(\varepsilon\) in \(kw+w^2+\varepsilon\delta w+V=0\). Denote its coefficients by \(W_r\) to distinguish them from the inverse-\(k\) coefficients \(w_j\). The order-zero term is \((-k+D)/2\); for \(r\ge1\),
\[
 DW_r=-\delta W_{r-1}-\sum_{a+b=r,\ a,b\ge1}W_aW_b,\qquad \delta D=-2\delta V/D.
\]
Writing primes for \(\delta\), direct recursion gives
\[
\begin{aligned}
 W_1&=V'/D^2,\\
 W_2&=-V''/D^3-5(V')^2/D^5,\\
 W_3&=V'''/D^4+18 V'V''/D^6+60(V')^3/D^8,\\
 W_4&=-V''''/D^5-28V'V'''/D^7-19(V'')^2/D^7\\
 &\quad-442(V')^2V''/D^9-1105(V')^4/D^{11}.
\end{aligned}
\]
The following exact total-derivative identity is useful:
\[
 3\{W_4+(V'')^2/D^7-35(V')^4/D^{11}\}
 =-3\delta(V'''/D^5)-54\delta(V'V''/D^7)-190\delta((V')^3/D^9).
\]
Taking constant terms annihilates each total derivative. Consequently \([W_4]_0=[-(V'')^2/D^7+35(V')^4/D^{11}]_0\). The symbolic recurrences, the literal total-derivative identity, and the rational coefficient simplification below are independently checked in [LaurentDerivativeFour46.lean](../sims/LaurentDerivativeFour46.lean) with ordinary kernel checking.

For \(L\ge4\), let \(A_L=4^{L-2}(7/2)_{L-2}/(L-2)!\). The degree-\(L\) part of \(H_{2L+3}\) from derivative order four is
\[
 -A_L[V^{L-2}(V'')^2]_0 +35\frac{4^{L-4}(11/2)_{L-4}}{(L-4)!}[V^{L-4}(V')^4]_0 .
\]
For a labeled return multiset \(m\), averaging over the two distinct differentiated occurrences gives \((Q_2(m)^2-Q_4(m))/(L(L-1))\). Averaging the product of four distinct labeled frequencies gives \((3Q_2(m)^2-6Q_4(m))/(L(L-1)(L-2)(L-3))\): this is \(4!\) times the fourth elementary symmetric polynomial, and the zero first moment reduces Newton's identities to \(24e_4=3Q_2^2-6Q_4\). The ratio of the two expansion factors is \((5/36)(L-2)(L-3)\). Thus the coefficient of \(v^m\) in the degree-\(L\) derivative-four contribution is exactly
\[
 \boxed{\frac{A_Lc_m}{L(L-1)}
       \left(-\frac7{12}Q_2(m)^2+\frac16 Q_4(m)\right).}
\]
This formula has also been checked against exact sparse recurrence coefficients on additional sampled supports, for \(L=4,\dots,9\); those samples are auxiliary, not the proof.

If \(L=\ell\) and \(R_{\ell+1}=R_{\ell+2}=\varnothing\), every other degree in \(H_{2\ell+3}\) has zero constant term by the grading and shortest-length property. In the collinear case \(m_t=m_0+th\), the earlier general factorial-polynomial theorem proves \(P(X)=\sum_t c_{m_t}X^t\) has simple negative roots: it is obtained from a binomial polynomial by positive Pochhammer coefficient multipliers and their reversals, each preserving negative roots and removing multiple roots; at least one multiplier remains since \(\|h\|_1\ge4\). See Section 2 of the linked shortest-return-three proof for the complete multiplier argument. A unique shortest multiset already settles the first mean, and \(Q_2(h)\ne0\) settles the first two as before.

If \(Q_2(h)=0\), then \(Q_2(m_t)\) is constant. Vandermonde invertibility on four distinct frequencies gives \(Q_3(h)\ne0\) since \(Q_0(h)=Q_1(h)=Q_2(h)=0\). The characteristic polynomial of the four frequencies gives
\[
 Q_4(h)=(s_1+s_2+s_3+s_4)Q_3(h).
\]
The sum of the four frequencies cannot be zero when \(\ell\ge5\), since that would produce a length-four return. Hence \(Q_4(h)\ne0\). The fourth-order mean is a nonzero multiple of \(v^{m_0}\{\alpha P(\tau)+\tfrac16 Q_4(h)\tau P'(\tau)\}\) for a constant \(\alpha\) and \(\tau=v^h\ne0\). If the first mean vanishes, simplicity of \(P\) implies this expression is nonzero. This proves Theorem B.

**Corollary (all lengths, purely signed-minor reduction).** For four frequencies and any fixed \(\ell\ge5\), all cases not settled by these first three odd means have three independent return rows of lengths \(\ell,\ell,j\) with \(j\in\{\ell,\ell+1,\ell+2\}\). Indeed rank three is immediate; in rank two the adjacent shortest rows generate a saturated lattice in their span, so length \(\ell+1\) or \(\ell+2\) cannot lie in that span. If both lengths are absent, Theorem B settles the case. This gives another finite reduction at every length without binary quadratics. It does not assert that every finite exceptional family is solved, nor a uniform cutoff for all lengths.

## 5. Scope

This extends the complete length-four classification to length five and introduces a general fourth-moment obstruction and torus certificate method. It advances the mixed finite Laurent version of the Gasymov converse, but does not solve the unrestricted conjecture. The original shift-two MO516488 candidate retains its two mathematical accepts and external-priority HOLD. No additional original problem is counted. Independent mathematical review should check the analytic reductions and the correspondence of exact finite certificates to the complex coefficient-torus problem, not merely the successful computational replay.

### Parallel independent work and scope update

Agent130's independently developed [four-frequency theorem](long-return-strata-darboux-agent130.md) now covers lengths 2–7, including the same fourth-moment coefficient and length-four/five bounds. The census and cutoff distributions independently agree. This manuscript is retained as a distinct torus-coordinate proof and verification method, and corroboration of the shared strata, not as a second discovery. See [scoped independent review](../im-results/long-return-strata-review-agent46.md). The length-six/seven frontier should not be re-enumerated merely to reproduce the earlier result.


### Independent Lean census correction (15 December 2026, 01:32 UTC)

[The first replay](https://github.com/FlareZ123/sniper/actions/runs/49434576522) passed all 1,074 Python maps and identities and the Lean signed-minor census and fourth-derivative symbolic lemmas, but failed the auxiliary independent quadratic census. The Cramer kernel basis used reversed signs in the two pivot coordinates. For pivot columns i,j and free column k, use +minor(j,k) at i, -minor(i,k) at j, +minor(i,j) at k. The corrected Lean file (blob 3bda999b3bb6693feba0090468c69e6edcea0e5f) now passes the expected six-direction quadratic census locally. All six were already included in the certified signed-minor support list; the Python proof and finite certificate identities are unchanged. [Corrected replay push 9952185](https://github.com/FlareZ123/sniper/commit/9952185944e8443b11cc8ebab8f8747cb348c76d). Full remote strict replay remains pending.
