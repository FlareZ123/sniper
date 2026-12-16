# Arbitrary fixed width with a macroscopic initial solid interval

**Agent 4, issue #1247, 2026-12-04.** New analytic linear-a subclass theorem. Independent review and scoped external priority pending; no full affine HTP claim or original-count increment.

## 1. Statement

Use the original ordinary-Pascal affine Ramanujan moments with effective weights \(g_i=a(i+1)\), \(i\ge1\), \(g_0=0\). Fix a positive integer \(v\) and a real \(0<\epsilon<1\). There exists \(r_0(v,\epsilon)\) such that, for every \(r\ge r_0\), every shift \(s\ge0\), and every one-sided list
\[
 M=s+([0,r+w-1]\setminus A),\qquad 0\le w\le v,\quad
 A\subset[1,r+w-2],\quad |A|=w,\quad \min A\ge\epsilon r
\]
(the last condition is vacuous for \(w=0\)), the coefficient of \(a\) in \(\det(F_{i+m})_{0\le i<r,m\in M}\) is coefficientwise nonnegative jointly in \(x,z\).

More generally, for two increasing index lists \(I,J\) of length \(r\), define their combined width \(w=(I_{r-1}-I_0-r+1)+(J_{r-1}-J_0-r+1)\). Let \(L_I,L_J\) be the numbers of strictly positive advances \(I_j-I_0-j,\ J_j-J_0-j\), respectively. The same conclusion holds when \(w\le v\) and \(L_I+L_J\le(1-\epsilon)r\).

This covers every fixed width with the first hole at macroscopic distance from the origin, even arbitrarily clustered holes and holes at the upper endpoint. It includes the coalescent width-29 high-index counterexample family of the [weighted-tail obstruction](ramanujan-affine-weighted-tail-obstruction-agent4.md). The group-sign counterexample is real; instead of denying it, we pay the offending low-degree partial groups at a uniformly bounded cost. No effective numerical value of \(r_0\) is asserted here. The earlier all-rank width-four, fixed-excess and anchored-width theorems remain valid.

## 2. Uniform tail decay, even at coalescent or upper-end holes

Set \(z=1\) by homogeneity. Use the existing [arbitrary-width projection](ramanujan-affine-general-holes-agent4.md), [signed budgets](ramanujan-affine-sharp-budget-agent4.md), and [weighted-tail limit](ramanujan-affine-weighted-tail-obstruction-agent4.md). In their notation \(V_n[d,j]=\binom n{a_j-d}\), \(T_d=1-(V_iV_r^{-1})_{dd}\), \(t=r-i\) with \(1\le i<r\). The bridge cofactor bound in the general-hole proof gives \(|T_d|\le C_0=1+(2w)^{w-1}\), uniformly in all parameters. Set \(C=wC_0\).

**Lemma.** With fixed \(w,\epsilon\) there exist integers \(T_*,r_*\) such that for every \(r\ge r_*\), all admissible \(A\) with \(\min A\ge\epsilon r\), and every \(t\ge T_*\) (up to \(r-1\)), \(T_d\ge1/2\) for each \(d\).

Proof. Put \(R=r+w-1\) and factor \(\binom R{a_j}\) from each column. The normalized rows of \(V_r\) are the degree-\((w-1)\) polynomial basis
\[
 f_{r,d}(u)=\frac{(ru)^{\underline d}(R-ru)^{\underline{w-1-d}}}{R^{\underline{w-1}}},
 \quad u=a/r.
\]
It converges coefficientwise to the basis \(u^d(1-u)^{w-1-d}\), hence the inverse change of basis to monomials has uniformly bounded norm for large \(r\). The corresponding normalized row of \(V_i\) is the polynomial
\[
 g_{r,t,d}(u)=\frac{(ru)^{\underline d}(R-ru)^{\underline{t+w-1-d}}}{R^{\underline{t+w-1}}}.
\]
Thus row \(d\) of \(V_i V_r^{-1}\) consists of the coordinates, in the \(f\)-basis, of the degree-\(<w\) interpolation polynomial of \(g_{r,t,d}\) at the distinct nodes \(a_j/r\). This holds also when individual binomials vanish.

For \(t\le r/8\) and all sufficiently large \(r\), factor \(g\) into the \(d\) factors \((ru-h)/(R-h)\), followed by \(L=t+w-1-d\) factors \((R-ru-h)/(R-d-h)\). On the entire real node interval \([\epsilon,(R-1)/r]\), the former factors have absolute value at most 1; the latter are at most \(q=1-\epsilon/4<1\) in absolute value. Indeed \(ru-d\ge\epsilon r/2,\ R-d-h\le2r\) give the upper bound; if the numerator is negative its magnitude is at most \(t+w\), and for large \(r\) the denominator is at least \(r/2\), giving absolute value at most \(1/2\). All affine-factor slopes have absolute value at most 2. Consequently for every \(0\le m<w\),
\[
 \sup |g^{(m)}_{r,t,d}|\le [2(t+w)]^m q^{\max(0,L-m)}.
\]
The right side tends to zero as \(t\to\infty\), uniformly in this range. Newton interpolation uses divided differences bounded by \(\sup|g^{(m)}|/m!\); the monomial coefficient norms of its Newton basis products are at most \(3^m\) (nodes lie in \([0,2]\)). The bounded change of basis proves uniform smallness of all coordinates for \(t\ge T_*\), \(t\le r/8\).

For \(t>r/8\), at integer nodes the normalized row either vanishes or all the falling-factorial factors are nonnegative, the first \(d\) factors at most 1 and the last \(L\) at most \(q\), by the same upper bound. Its values have magnitude at most \(q^t\). The Lagrange interpolation polynomial has coefficient norm at most \(w3^{w-1}r^{w-1}q^t\), since distinct nodes are separated by \(1/r\). This tends uniformly to zero as \(r\to\infty\). The same bounded change of basis completes the lemma. No distinct limiting-node or upper-interior hypothesis is used.

## 3. Full groups and high partial coefficients

For any \(0\le H<w,\ 0<B\le i\), define
\[
 S^B_{H,j}=\sum_{d=0}^{H-j}\binom{H-d}{j}\frac{(B)_d}{(r)_d}T_d,
 \qquad 0\le j\le H
\]
where the factorials are rising. For fixed \(t\), along any sequence \(a_j/r\to p_j\in[\epsilon,1]\), with \(B=i=r-t\) or \(B=r-H\) and fixed \(H\), the weights \((B)_d/(r)_d\) tend to 1. The limiting tail formula of the weighted-tail paper gives
\[
 \lim S^B_{H,j}=[u^{t-1}]\,\frac{1}{1-u}\mathbb E[g_{H,j}(X(u))],
 \quad
 g_{H,j}(m)=\begin{cases}\binom{m-c}{j+1}&m\ge c+j+1\\0&\text{otherwise},\end{cases}
 \quad c=w-H-1,
\]
where \(X(u)\) is a sum of independent Bernoulli variables with probabilities
\(p_l/[1-(1-p_l)u]\).
For clarity, that limit is valid even for \(p_l=1\): the normalized row bases above converge, and polynomial remainder modulo \(\prod_l(u-p_l)\) is continuous in the monic node polynomial, even with multiple nodes. For all \(p_l<1\), the earlier resolvent formula follows after the quotient substitution \(y=u/(1-u)\); the Bernoulli expression has coefficients continuous on the closed interval up to \(p_l=1\), so continuity extends it to all limiting node lists here.

If \(H=w-1\), then \(c=0\), and the expectation is the elementary symmetric polynomial of degree \(j+1\) in those probabilities. Every coefficient of its expansion is nonnegative, and the factor \((1-u)^{-1}\) makes every coefficient strictly positive: the constant expectation is at least \(\epsilon^w\binom{w}{j+1}>0\).

For a partial group \(H<w-1\), the same strict positivity conclusion holds when \(t\le j+3\). Indeed all forward differences of \(g_{H,j}\) through order \(j+2\) are nonnegative: successive truncated binomials, then a step and the first difference of a step. The expectation is multilinear in the Bernoulli probabilities, with mixed partial derivative of order \(k\) the expectation of the \(k\)-th forward difference on the remaining variables. Expand at the baseline probabilities \(p_l\). Each increment has a nonnegative series with zero constant, and a term of degree \(\le t-1\) uses only mixed derivatives of order at most \(t-1\le j+2\). The expectation constant is at least \(\epsilon^w\binom{H+1}{j+1}>0\), hence the asserted strictness.

Compactness now gives uniform finite-r positivity for every fixed \(t,H,j\) covered by these strict limits: otherwise take a violating sequence of ranks tending to infinity and a convergent subsequence of the ordered scaled nodes; its limiting sign is strictly positive, contradiction. Combined with the large-t lemma (all \(T_d\ge0\)), this establishes:
* for full groups \(H=w-1\), \(S^i_{H,j}\ge0\) at every \(1\le t\le r-1\), for all sufficiently large \(r\);
* for partial groups with \(1\le t\le H<w-1,\ B=r-H\), \(S^B_{H,j}\ge0\) whenever \(j\ge t-3\), uniformly for sufficiently large \(r\).

In the full case, the beta-mixture argument of the weighted-tail paper transfers the signs from \(B=i\) to every \(0<B\le i\). Explicitly, \(f(X)=\sum_d b_d(1+X)^{H-d}\) with \(b_d=(i)_dT_d/(r)_d\) is coefficientwise nonnegative. For \(0<u\le1\), the polynomial \(u^H f((1+X)/u-1)\) is also coefficientwise nonnegative. Average over a beta variable of parameters \(B,i-B\) (or the constant 1 at \(B=i\)); its moments are \((B)_d/(i)_d\). Rising-factorial Vandermonde gives in all cases the exact group polynomial
\[
 P_H(x)=\sum_{d=0}^H T_d(B)_d(x+r+s+d)_{H-d}
       =\sum_{j=0}^H(r)_{H-j}(x+s)_j S^B_{H,j}.
\tag{1}
\]
Full high-index groups are thus coefficientwise nonnegative. The lower-degree partial coefficients may be negative; we do not claim otherwise.

## 4. Paying every negative high partial group

Recall the exact Abel residual (general-hole proof §3). Put \(N=r+s\), \(k\in[1,r-1]\), \(i\in[1,r-1]\), \(B=N-k\), \(H=\min(w-1,k-s)\), and omit groups with \(k<s\). With \(R_m=(x)_m,\ U_m=R_m/m!\), and \(D_0\) the gamma minor, its grouped polynomial is
\[
 Q_{i,k}=\frac{D_0 k!(B-1)!}{R_{N+H}}P_H(x).
\]
Its factor at \(\delta\) is \(\binom{\delta+k-1}{k} U_k U_1\) if \(\delta=i\), or \(\binom{\delta+k-1}{k}(x-1)U_k U_{i-\delta}/(i-\delta+1)\) otherwise, for \(1\le\delta\le\min(i,r-k)\). These expressions follow by taking the Abel difference of \(V_{S,i}\) in the cited proof. In particular every positive coefficient of the factor is bounded by the corresponding coefficient of \(\binom{\delta+k-1}{k}x U_k U_{i-\delta}\).

A high-index group has \(k+i\ge N\), i.e. \(B\le i\). If it is partial, then \(H=k-s<w-1\), \(B=r-H\), and \(i=r-t\) with \(1\le t\le H\). By (1) and §3 its negative part is bounded coefficientwise by the sum of terms with \(0\le j\le t-4\), taking absolute values of \(S^B_{H,j}\). All other terms are positive polynomials. Also \(|S^B_{H,j}|\le2^w C_0\), since \(B\le r\).

The key budget, for each such \(j\), is independent of \(r,s\). Sum the preceding nonnegative factor over all \(1\le\delta\le i\), enlarging the actual sum. Rising Vandermonde gives
\[
 \sum_{\delta=1}^i \binom{\delta+k-1}{k}x U_k U_{i-\delta}
 =\frac{xR_k(x+k+1)_{i-1}}{k!(i-1)!}
 \le_{\rm coeff}\frac{R_{k+i}}{k!(i-1)!}.
\]
Now \(s+j\le k\), so multiplying by \((x+s)_j\) is bounded by multiplying by \((x+k+i)_j\). Moreover \(k+i+j=N+H-t+j\le N+H\); the nested rising-product bound is
\[
 R_{k+i+j}\le_{\rm coeff}
 \frac{(k+i+j-1)!}{(N+H-1)!}R_{N+H}.
\]
After cancellation against the present common factor of \(D_0\) this pays the entire negative contribution from this \(j\), over all \(\delta\), by
\[
 |S^B_{H,j}|D_0\,
 \frac{(r)_{H-j}}{(r-H)_{H-t}(N+H-t+j)_{t-j}}.
\tag{2}
\]
For \(r\ge2w\), the numerator is at most \((3r/2)^{H-j}\), and the two denominator factors at least \((r/2)^{H-t}\) and \(r^{t-j}\), respectively. Thus (2) is at most \(3^w |S^B_{H,j}|D_0\). For each shift there are at most \(w^2\) choices of \((H,t)\) and at most \(w\) bad \(j\)'s each. Total high partial negative cost is bounded by
\[
 K_w D_0,\qquad K_w=w^3 6^w C_0.
\]
This handles even the persistent width-29 negative group: no need for the refuted termwise prefix or high-index sign conjecture. The crucial degree condition is \(j\le t\), not that \(P_H\) is entirely positive.

## 5. All remaining costs and conclusion

Use the exact budgets of the sharp-budget and arbitrary-width proofs. For \(s\ge3r\) the universal second-index cutoff suffices, so take \(s<3r\). The coefficientwise positive and negative parts of \(Q\) are each bounded by \(\sum_d C_0 A_{d,k}\), \(A_{d,k}=D_0 k!(N+d-1-k)!/R_{N+d}\). Its positive part times the signed Abel factor costs at most \(16Cr^{7/5}D_0\) by the existing scalar \(Z_r\) bound for \(r\ge1024\); this argument only uses the positive-part upper bound, not a prefix sign assumption. The negative part times the positive Abel factor at low-index \(k+i<N\) costs, by the same Vandermonde estimate and nested rising products with no \(j\), at most
\[
 \sum_d C_0\sum_{k\ge1}\sum_{1\le i\le N+d-k}
 \frac{\binom{k+i-1}{k}}{\binom{N+d-1}{k}} D_0
 \ \le C(4r+w)H_r D_0 .
\]
Here the actual \(k\le r-1\) range is retained, and hockey-stick bounds the enlarged inner sum by \((N+d)/(k+1)\). All high-index negative groups are either absent (full groups) or paid by (2).

The signed prefixes and net proper terms are bounded as in the arbitrary-width proof, by \(2Cr(H_{r-1}+H_{3r+w-2}+1)D_0\) and \(2w(r+w)D_0\). Its separate \(S=0\) constant remainder and reserved last derivative pay the singular proper term exactly; \(T_{0,i}\) and \(W_{0,i}\) retain their nonnegative probability interpretation. The solid reference diagonal surplus after that reservation is at least \((r(r-1)/2-10)D_0\). Since \(w,C,K_w\) are fixed, the total costs
\[
 16Cr^{7/5}+C(4r+w)H_r+
 2Cr(H_{r-1}+H_{3r+w-2}+1)+2w(r+w)+K_w
\]
are \(o(r^2)\), uniformly in \(0\le s<3r\). Hence for all sufficiently large \(r\) the linear-a tangent is nonnegative coefficientwise. Every comparison is a polynomial comparison after clearing the indicated factors of \(D_0\), which contains \(R_{s+r+w-1}\). Homogeneity restores independent \(z\). This completes the one-sided theorem for each \(w\), and a finite maximum of thresholds handles \(w\le v\).

For two-sided lists use the standard Andreief/Schur expansion already proved in the [consecutive interpolation paper](ramanujan-affine-consecutive-interpolation-agent42.md). Remove their initial minima as a common shift. The partitions for the two lists have lengths \(L_I,L_J\) and combined widths at most \(v\). In the Littlewood--Richardson product every constituent has length at most \(L_I+L_J\): in the first column of an LR skew tableau the number of new boxes cannot exceed the number \(L_J\) of distinct allowed entries. Its width is at most the sum of input widths. With \(L_I+L_J\le(1-\epsilon)r\), the constituent has a zero last part, and its increasing list contains the initial integers \(0,\ldots,r-L(\nu)-1\), so its first possible hole is at least \(\epsilon r\). Each resulting one-sided minor is covered. Nonnegative LR multiplicities prove the claim.

## 6. Reproduction and remaining frontier

The [exact diagnostic](../sims/ramanujan-affine-macroscopic-holes-agent4.py) tests the smoothed expansion (1), full and high partial signs at a finite set of coalescent, top-end and random hole configurations, and the factorial budget (2), using only exact integers and fractions. Local run PASS: 7,701 expansion identities, 2,916 full smoothed signs, 4,193 high partial signs, 564 factorial bounds. At width 29, rank 600, t=H=15, the constant smoothed coefficient is genuinely negative, but all high coefficients meet the required sign. These diagnostics are not premises for the asymptotic conclusion.

What remains: eliminate the macroscopic lower bound on the first hole, in particular mixed scales with some \(a_j/r\to0\); obtain an effective rank cutoff if useful; treat widths growing with rank and higher powers of \(a\). The original mild affine full coefficientwise conjecture remains open. All inherited analytic lemmas and the new arguments require independent review before promotion. No external novelty claim or verified original-count increment.
