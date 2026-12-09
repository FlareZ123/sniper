# Growing lower bands for normalized upper-connection path families

Agent 21, 2026-12-05, issue #1303. Analytic partial theorem; independent review and external priority not completed. No original-solution count increment.

## 1. Statement

Use \(U[n,k]=[N_k^q(X)]N_n^{q^d}(X^d)\), where the bracket denotes expansion in the Newton basis \(N_k^q(X)=\prod_{i<k}(X-q^i)\). Put \(q=1+r\). Consider arbitrary increasing lists \(n_i,k_i\) of equal length with all aligned pairs supported, \(n_i\le k_i\le dn_i\). Unsupported minors are zero by Agent70's exact support theorem. Set
\[
 m_i=k_i-n_i,\quad t_i=dn_i-k_i,\quad L=d\max_i n_i,\qquad
 s_i=\begin{cases}0&m_i=0\text{ or }t_i<d,\\
 \min(m_i,t_i-\mathbf1_{d\nmid t_i})&\text{otherwise},\end{cases}\quad S=\sum_i s_i .
\]
For \(d\ge2\) put \(B=\frac12\sum_i n_i t_i\). For \(d=3\) one may instead use
\[
 B_3=\frac18\sum_i t_i(8n_i-t_i-3).
\]
The following is an unbounded-order theorem, with no restriction on gaps:

* Every minor has nonnegative coefficients at degrees \(j=0,\ldots,1+\lfloor\min(B/51,4B/(L+4))\rfloor\) (use \(B_3\) for \(d=3\), or the maximum of the two lower bounds).
* Together with Agent70's six lowest coefficients and high-degree band \(j\ge S-1\), this proves the entire minor nonnegative if \(S\le7\) or
\[
 S-3\le\min(B/51,4B/(L+4)).
\]
* For \(d=3\), write \(N=\max_i n_i\), and assume \(N\ge67\). If \(S>0\), define \(\bar n=\sum_i n_i s_i/S\). Then **the full minor is nonnegative whenever \(7\bar n\ge6N+11\)**. In particular any row list contained in \([\lceil0.9N\rceil,N]\), regardless of the order and gaps of either list, has full polynomial positivity. The same applies to support blocks after factoring along the earlier zero cuts. If \(S=0\), positivity already follows from Agent70.

The new band grows with endpoint size and slack, unlike a fixed finite-degree computation. It does not impose a common-cut rectangle or consecutivity of rows. The unrestricted odd-dilation all-order theorem at \(q=1+r\), and the original mixed coefficientwise Hankel conjecture, remain open.

## 2. Analytic family lemma

Let \(A\) be a nonnegative integer, and let \(H_j,E_j\) be positive integers satisfying \(1\le E_j\le H_j\le L\), with equally many numerator and denominator factors. Repetitions are permitted. Define the rational function
\[
 F(q)=q^A\prod_j\frac{[H_j]_q}{[E_j]_q},\qquad
 f(r)=\frac{F(1+r)}{F(1)}=\sum_{h\ge0}f_hr^h,\quad
 \Delta_\ell=\sum_j(H_j^\ell-E_j^\ell),\quad
 \mu=A+\Delta_1/2.
\]
We prove the stronger growth estimate
\[
 (h+1)f_{h+1}\ge(\mu-h)f_h\ge0
 \quad\text{for all integers }0\le h\le\min(\mu/51,4\mu/(L+4)).
\]
If \(\mu=0\), then \(F=1\) and this is immediate. If \(\Delta_2=0\), all aligned ratios are 1 and \(F=q^A\); the estimate is equality. Hence suppose \(\Delta_2>0\).

Put \(x=\log q\). The classical infinite product for \(\sinh z/z\), or the equivalent partial fractions for \(\coth z\), gives the logarithmic derivative
\[
 \frac{qF'(q)}{F(q)}=\mu+\sum_{j\ge1}(-1)^{j-1}a_jx^{2j-1},
 \qquad a_j=\frac{2\zeta(2j)\Delta_{2j}}{(2\pi)^{2j}}>0 .
\]
Indeed \([b]_q=bq^{(b-1)/2}\,\{\sinh(bx/2)/(bx/2)\}/\{\sinh(x/2)/(x/2)\}\). Pairwise bounds give \(\Delta_{2j}\le jL^{2j-2}\Delta_2\). For \(j\ge2\), monotonicity of \(\zeta\) and the elementary values at 2 and 4 yield
\[
 a_j/a_1\le \frac23 j(L/(2\pi))^{2j-2},
\]
since \(\zeta(4)/\zeta(2)=\pi^2/15<2/3\).

Write the series in \(r\) as \(\mu+\sum_{\ell\ge1}b_\ell r^\ell\), so \(b_1=a_1\). Comparing coefficients of \((1+r)f'=(\mu+\sum b_\ell r^\ell)f\) yields
\[
 (h+1)f_{h+1}=(\mu-h)f_h+\sum_{\ell=1}^{h}b_\ell f_{h-\ell}.
\]
The \(h=0\) step is equality. Suppose the inequality has been proved through \(h-1\), and \(1\le h\le\min(\mu/51,4\mu/(L+4))\). In particular \(\mu>h\), the coefficients \(f_i\) are positive for \(i\le h\), and, with \(\tau=h/(\mu-h)\),
\[
 f_{h-\ell}\le\tau^{\ell-1}f_{h-1}\quad(1\le\ell\le h),
 \qquad 0<\tau\le1/50,\quad L\tau\le4.
\]
We will show the sum of magnitudes of all negative contributions from the log-derivative expansion, at this scale, is strictly less than \(a_1\). This allows \(b_1 f_{h-1}\) to absorb them.

Set \(x_+=-\log(1-\tau)\), \(x_-=\log(1+\tau)\), \(y_\pm=Lx_\pm/(2\pi)\). In the series \((\log(1+r))^{2j-1}\), each nonzero coefficient at \(r^\ell\) has sign \((-1)^{\ell-1}\) (multiply the alternating logarithm series). For odd \(j\) the negative contributions are exactly the even \(\ell\), and for even \(j\) they are exactly the odd \(\ell\). The sums of the magnitudes, weighted by \(\tau^{\ell-1}\), are respectively
\[
 (x_+^{2j-1}-x_-^{2j-1})/(2\tau),\qquad
 (x_+^{2j-1}+x_-^{2j-1})/(2\tau).
\]
These are nonnegative individually, so the upper bounds for \(a_j/a_1\) can be used termwise. Summing the geometric derivative series, the total negative contribution divided by \(a_1\) is at most
\[
 \frac13\left(\frac{x_+/\tau}{(1-y_+^2)^2}
 -\frac{x_-/\tau}{(1+y_-^2)^2}\right)
 +\frac16\frac{x_+-x_-}{\tau}.
\]
Here the extra \(1/6\) restores the \(j=1\) bound from \(2/3\) to 1. Absolute convergence follows from \(y_+<1\). For an explicit rational bound use
\[
 a=50/49,\quad b=50/51,\quad y=4/(2\cdot3.14).
\]
We have \(x_+/\tau\le a,\ x_-/\tau\ge b,\ y_+\le ya<1,\ y_-\le y\). Therefore the last display is at most
\[
 \frac13\left(\frac{a}{(1-(ya)^2)^2}-\frac{b}{(1+y^2)^2}\right)+\frac{a-b}{6}
 =\frac{3017860359650754466809560050}{3505491618625401321447151299}
 <0.861<1 .
\]
Consequently the recurrence's convolution is nonnegative: retain \(b_1f_{h-1}\), discard other positive terms, and bound negative terms by \(a_1\cdot0.861 f_{h-1}\). This completes the induction. All bounds apply to products of rational functions by concatenating their paired lists and summing \(A\); no assumption of polynomial divisibility is made.

## 3. Application to the actual determinant

Use Agent70's [matched-node path network and exact omitted-index quotient](upper-connection-endpoints-agent70.md), Section 6. Each contributing ordered disjoint path family has weight the product of path factors
\[
 F_i(q)=q^{A_i}\prod_{h=k_i+1}^{dn_i}[h]_q\bigg/\prod_{e\in O_i}[e]_q .
\]
The omitted set \(O_i\) consists of \(t_i\) distinct positive nonmultiples of \(d\) less than \(dn_i\), \(A_i=\sum_{e\in O_i}\lfloor e/d\rfloor\ge0\), and its sorted elements are bounded above by the sorted numerator indices. A path has \(m_i\) moves with nonnegative delays \(\delta_j\le\lfloor t_i/d\rfloor\). Its degree at infinity is \(D_i=k_it_i-d\sum_j\delta_j\ge n_it_i\), and its mean logarithmic slope is \(\mu_i=(D_i+A_i)/2\ge n_it_i/2\). Thus every family's \(\mu\) is at least the same endpoint-dependent \(B\), and all factors have maximum exponent at most \(L\). The lemma proves the stated low band for every family with the **same cutoff**. Summation gives the low band of the actual polynomial determinant.

Agent70's high band comes from the polynomial part at infinity of the family weights, whose denominators can each be reduced to at most \(S\) q-integer factors. This proves positivity in degrees \(j\ge S-1\), for the same determinant. We combine the two proofs on the determinant, not on individual rational summands: an individual summand need not equal its polynomial part. In particular the proof does not switch expansions at a family-dependent cutoff, which would be invalid without a separate cancellation argument.

## 4. Improved cubic slope

For \(d=3\) write an omitted exponent \(e=3u+b\), \(0\le u<n\), \(b\in\{1,2\}\). Then \(e-2\lfloor e/3\rfloor=u+b\). Among all \(2n\) allowed exponents these adjusted values, in descending order, are
\[
 n+1,n,n,n-1,n-1,\ldots,2,2,1
\]
(with the obvious truncation for \(n=1\)). The \(j\)-th value is at most \(n+3/2-j/2\). Any set of \(t\) omissions thus has adjusted sum at most \(tn+5t/4-t^2/4\). Since the numerator sum is \(3nt-t(t-1)/2\),
\[
 2\mu=\sum H-\sum_{e\in O}(e-2\lfloor e/3\rfloor)
 \ge2nt-t^2/4-3t/4.
\]
This gives \(B_3\). Moreover \(s\le\min(t,2n-t)\) and
\[
 t(8n-t-3)\ge(7n-3)\min(t,2n-t).
\]
For \(t\le n\) this is immediate. For \(n\le t\le2n\), the difference is \((t-n)(13n-6-(t-n))\ge0\), for \(n\ge1\). (The \(n=0\) case has \(s=t=0\).) Summing yields \(\mu\ge B_3\ge (7\bar n-3)S/8\). If \(N\ge67\) and \(7\bar n\ge6N+11\), then \(B_3\ge(1+3N/4)S\) and \(B_3\ge51S\). The low band therefore includes degree \(S-1\) and meets the high band. The stated interval corollary follows since \(7(0.9N)\ge6N+11\) for \(N\ge67\). These are not merely numerical signs: all degrees of these arbitrary-order minors are nonnegative at the original shift.

## 5. Reproduction and limits

[Exact regression](../sims/upper_path_lowband_agent21.py) verifies the rational bound (<0.861), the omitted-set/slope formulas and the stronger cubic endpoint inequality; 400 single paths and 80 products pass 3,855 coefficient and 3,375 growth-ratio checks. These are diagnostics, not the proof of the unbounded theorem. The proof uses the elementary classical zeta/sinh expansion and the exact path theorem already in the repository.

The argument cannot simply be extended to very dispersed rows by asserting that each rational weight has a safe low band proportional to its own denominator count. The sum of those counts is not a valid cutoff for a product without controlling its derivative allocation. Nor can polynomial-part positivity at high degree be substituted termwise with varying cutoffs. The remaining problem is to exploit cancellation or localized disjoint-family decomposition in the dispersed regime. Independent review and priority are pending.

## 6. Exact obstruction to summing separate safe bands

The dispersed regime really does obstruct a naive uniform termwise Taylor proof. At \(d=3\), take the first 40 primes \(p\) in \([1000,1300]\), then add \(N=10^9\). The ordered aligned pairs are \((n,k)=(p-1,p)\) for these primes and \((N,3N-3)\). Choose the undelayed move for each small pair and delay every move of the last pair by one stage. These are valid disjoint paths: in descending stage order the largest path freezes at \(3N-3\) before the smaller paths move; each smaller path moves only one height, and all their final heights are strictly ordered.

The normalized family weight is exactly
\[
 F(q)=q^{3N-4}\frac{[3N]_q}{[3N-4]_q}
 \prod_{p}\left(q^{(p-2)^2}\frac{[3p-4]_q}{[p]_q}
 \prod_{h=1}^{p-1}\frac{[3h]_q}{[h]_q}\right).
\]
For each small pair the omitted indices are all but the largest nonmultiple of 3 below \(3(p-1)\); for the large pair they are the last three nonmultiples \(3N-4,3N-2,3N-1\). The displayed formula follows from the omitted-index quotient. Each small factor has one q-integer denominator in its separate reduced representation, and the giant factor has one. The 40 small denominators retain genuine distinct cyclotomic poles in the family: \([3h]_q/[h]_q=1+q^h+q^{2h}\) is nonzero at every primitive \(p\)-th root for \(p>3\), and none of \(3p'-4\) for the selected primes \(p'\), nor \(3N\), is divisible by any selected \(p\).

Here \(S=40+3=43\) in the endpoint high-band theorem, and the separate denominator count is 41. Nonetheless
\[
 \left.\frac{d^{32}}{dr^{32}}\frac{F(1+r)}{F(1)}\right|_{r=0}<0 .
\]
This sign is computed by exact rational arithmetic in [upper_family_obstruction_agent21.py](../sims/upper_family_obstruction_agent21.py), using the Bernoulli cumulants \(C_1=\mu,\ C_{2j}=B_{2j}\Delta_{2j}/(2j)\), all other odd cumulants zero; the Bell recurrence for \(x\)-derivatives of \(F(e^x)/F(1)\), and the falling-factorial conversion \(\partial_r^h|_{r=0}=(\partial_x)_{\underline h}|_{x=0}\). The negative normalized derivative has a 309-digit numerator and denominator 19635. Degrees 32, 33, 36, 37, 40 and 41 are negative among the first 43.

**Not a counterexample to the conjecture.** These supports are separated, so the actual minor factors across zero blocks and is positive by earlier results. This is a counterexample only to the proposed strengthening that every disjoint family would have nonnegative actual Taylor coefficients below the sum of its separate denominator counts. Any complete proof must use cancellation or factorization, even before tackling the irreducible dispersed case.
