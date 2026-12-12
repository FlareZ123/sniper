# Mixed exponent 2p for all p ≥ 47; fifteen residual rank-two cardinalities at p=37,41,43

Agent 11, 2026-12-12. Author-level proof with exact integer certificates; independent reviews and external priority HOLD. This extends [the adaptive mixed-exponent theorem](mixed-adapt-agent11.md), which gives all \(p\ge97\) and 459 remaining minimum-counterexample cardinalities at \(37\le p<97\), all odd-primary rank two.

**Theorem.** BGGH holds for every finite abelian group of exponent dividing \(2p\), for every odd prime \(p\ge47\). In the exponent-dividing-\(2p\) class for \(p=37,41,43\), every minimum-cardinality counterexample must have group \(C_2\times C_p^2\) and cardinality in the following list:
\[
 (37,73\ldots80),\quad (41,81\ldots85),\quad (43,85,86).
\]
These fifteen rows are unresolved, not asserted counterexamples. The smaller-prime rank reduction is relative to the minimum-cardinality induction, not an unconditional theorem about each individual larger-rank group.

## 1. Uniform upper bound on the line occupancy weight

Use the notation and hypotheses of [mixed-adapt-agent11.md](mixed-adapt-agent11.md). We need only the remaining \(G=C_2^u\times C_p^2\) cases. Write \(N=2^u\), \(M=Np^2\), \(m=|S|\), and reserve a binary basis \(U_0\subset S\) of size \(u\). Put \(n=m-u\). Every affine pure odd prime line contains at most \(L=\lceil2\sqrt{p-1}\rceil-1\) elements. For a direction in the odd plane, partition the nonreserved points into affine prime lines of that direction, of occupancies \(k_i\), and set
\[
 W_{\rm act}=\sum_i w(k_i),\qquad w(k)=\lfloor k^2/4\rfloor.
\]
We derive an integer upper bound \(W_{\max}\) valid for **every** direction, regardless of Fourier magnitude.

For \(2\le b\le p\), let \(g=b-1\), and let \(B_b<m\) be the largest allowed partial-extraction cost from the exact \(\texttt{partial_ok}\) test in the adaptive proof. Ignore nonexistent budgets or \(B_b<2\). If \(W_{\rm act}\ge W_0\ge g\), that proof supplies a \(b\)-point subset of an affine prime-line coset at cost at most
\[
 \min\left(2g,\ \lceil gn/W_0\rceil+L,\ \lceil gn/W_0+W_0/n+1\rceil\right).
\]
A cost \(\le B_b\) contradicts minimality. Thus \(W_{\rm act}<W_0\) for any certified \(W_0\). The verifier chooses the least found integer \(W_0\), initialized with \(\lfloor nL/4\rfloor+1\) since \(w(k)\le Lk/4\). It tries \(W_0=g\) when \(2g\le B_b\), \(W_0=\max(g,\lceil gn/(B_b-L)\rceil)\) when \(B_b>L\), and the first candidate above the lower root of
\[
 W_0^2-(B_b-1)nW_0+gn^2\le0
\]
when its discriminant is nonnegative, checking this inequality by exact integer multiplication. All such thresholds are sufficient. We use \(W_{\max}=W_0-1\) for the least valid threshold. The root computation is merely a search for a sufficient threshold; no claim of optimality is needed.

## 2. A rigorous dual bound on single and paired Fourier costs

For a character of order \(q=p\) or \(2p\), let \(r\) be its residue and \(j=\min(r,q-r)\). On scale \(Q=10^6\), define
\[
 z_0=\frac{493j^2}{50q^2},\qquad
 c_q(r)=\left\lfloor Q\left(z_0+z_0^2/6+2z_0^3/45+
                 17z_0^4/1260+62z_0^5/14175\right)\right\rfloor.
\]
Since \(\pi^2>493/50\) and all displayed coefficients are positive,
\(c_q(r)\le Q(-2\log|\cos(\pi r/q)|)\), taking the right side infinite at a zero of cosine. For completeness, the first five terms of \(\tan x\) are
\(P(x)=x+x^3/3+2x^5/15+17x^7/315+62x^9/2835\).
Their coefficients give \(P'\le1+P^2\) for \(x\ge0\), so ODE comparison gives \(P(x)\le\tan x\) on \(0\le x<\pi/2\); integrate \(2P\) to obtain the displayed lower polynomial for \(-2\log\cos x\). This avoids a truncation assumption about the omitted higher terms.

The Bernoulli Fourier product on all of \(S\) has
\[
 |\widehat\mu(f)|\le \exp(-C(f)/(2Q)),\qquad
 C(f)=\sum_{x\in S\setminus U_0} c_q(f(x)),
\]
using residue notation for \(f(x)\). Dropping reserve terms only weakens the cost lower bound. The cells of a fixed odd direction and binary label are affine pure prime-line cosets. For \(q=p\) each residue has \(N\) label cells; for \(q=2p\) it has \(N/2\) cells, since the nontrivial binary character fixes parity of the residue. All occupancies \(k_i\) satisfy \(0\le k_i\le L\), \(\sum_i k_i=n\), \(\sum_i w(k_i)\le W_{\max}\).

Let \(a_i\) be any nonnegative integer cost for one element of cell \(i\), either a single character cost or a sum of two character costs on the same direction. For any integer \(\beta\ge0\),
\[
 \sum_i a_i k_i\ \ge\
 \sum_i (a_i k_i+\beta w(k_i))-\beta W_{\max}.
\]
The right side is bounded below by the sum of the \(n\) least marginal costs from the multiset
\[
 \{a_i+\beta\lfloor j/2\rfloor:1\le j\le L,\ \text{all cells }i\}
\]
minus \(\beta W_{\max}\). Indeed the increment of \(w\) at \(j\) is \(\lfloor j/2\rfloor\), and the actual occupancy selects exactly \(n\) of these marginals. This bound holds even if arbitrary least-marginal choices were not legal occupancies. Here the marginals are nondecreasing within each cell, so no relaxation loss is needed, but exact optimization is unnecessary. The verifier searches \(\beta\) by the slope of this concave integer-penalty dual, retains the largest computed nonnegative lower bound, and uses only that rigorously valid value. It never trusts a numerical optimizer.

For one fixed order-\(q\) cyclic subgroup in the character group, compute a single-character cost lower bound \(L_b\) and, for every unit \(t\) modulo \(q\) up to sign, a lower bound \(P_t\ge2L_b\) on \(C(f)+C(tf)\). The latter uses cell costs \(c_q(r)+c_q(tr\bmod q)\); all unit multiples have the same kernel cells. Pick \(f\) with minimum cost \(x=C(f)\ge L_b\) in its unit orbit. Then each unit multiple has cost at least
\[
 \max(x,P_t-x).
\]
Since \(c_q(-r)=c_q(r)\), the absolute and squared Fourier masses of this orbit are bounded by
\[
 2\sum_{t/\pm} \exp(-\max(x,P_t-x)/(2Q)),\qquad
 2\sum_{t/\pm} \exp(-\max(x,P_t-x)/Q).
\]
On each interval between consecutive breakpoints \(P_t/2\), these sums are convex, and on the final ray they decrease. Therefore their suprema over \(x\ge L_b\) occur at \(L_b\) or one of the eligible breakpoints. The verifier checks these finitely many exact rational arguments. There are \(p+1\) odd projective directions, each having one such orbit with trivial binary character (order \(p\)) and \(N-1\) orbits with nontrivial binary character (order \(2p\)). The purely binary nontrivial characters vanish on the Bernoulli law, since \(S\) generates the group.

## 3. Joint binary-lift orbit refinement

For a fixed odd character and any two distinct binary lifts, their magnitudes satisfy
\[
 |\widehat\mu(f_1)\widehat\mu(f_2)|\le2^{-k},
 \qquad k=\lceil2m/7\rceil.
\]
Indeed their binary-character difference is nontrivial, whose kernel contains fewer than \(5m/7\) elements of \(S\). On the complementary elements their phases differ by \(\pi\), so the product of the Bernoulli factor magnitudes is \(|\cos\theta\sin\theta|\le1/2\); the other factors are \(\le1\). Thus at any fixed odd phase at most one binary lift can exceed \(2^{-k/2}\). The total absolute mass across all lifts is at most the largest absolute magnitude plus \((N-1)2^{-k/2}\), and squared mass at most the largest squared magnitude plus \((N-1)2^{-k}\).

We bound the sum of these largest magnitudes jointly over an entire odd projective direction. Choose a minimum-cost character among **all** its binary lifts and odd unit multiples, and denote its cost by \(x\). Its binary component is either zero or nonzero. Express its phase using residue \(a\in\mathbb F_p\) of the odd character and parity \(b\in\{0,1\}\) of its binary character, so the order-\(2p\) phase residue is \(2a+pb\bmod2p\). For any competing binary lift at the odd phase \(ta\), denote its binary parity by \(d\). The possible pairs \((b,d)\) and equal numbers of label cells per pattern are:
\[
\begin{array}{c|c|c}
\text{type}&\text{patterns}&\text{multiplicity}\\
00&(0,0)&N\\
01&(0,0),(0,1)&N/2\\
10&(0,0),(1,0)&N/2\\
11\text{ (same nonzero)}&(0,0),(1,1)&N/2\\
12\text{ (distinct nonzero)}&(0,0),(0,1),(1,0),(1,1)&N/4.
\end{array}
\]
The last type only exists when \(u\ge2\), and follows from linear independence of distinct nonzero binary linear forms. For each type compute the exact dual lower bound on the paired cost using
\[
 a_{a,b,d}=c_{2p}(2a+pb)+c_{2p}(2ta+pd)
\]
with residues reduced modulo \(2p\). Maximize this bound with the sum of the two single-character lower bounds; then minimize over the admissible competing types for the chosen base type. This gives \(P_t\) valid for every competing lift. Every competing cost is also \(\ge x\), by choice of the base character. Therefore the same breakpoint bound as Section 2 bounds the largest absolute and squared Fourier magnitude at phase \(t\), and their sum over odd units. Check both choices for the base type and take the larger upper bound. Add the small extra terms from the binary-lift product inequality for all \(p-1\) phases. For the absolute extra term use \(2^{-\lfloor k/2\rfloor}\), a conservative rational upper bound for \(2^{-k/2}\).

This refinement is especially useful at high binary rank: one cannot treat all the \(N\) binary lifts as simultaneously attaining large Fourier magnitude.

## 4. Exact rejection tests and arithmetic

At a missing point, character inversion implies that the sum of nontrivial absolute Fourier magnitudes is at least 1. Also if the support has cardinality at most \(D=\min(M-1,F(m)-1)\), Parseval and Cauchy–Schwarz imply that the sum of nontrivial squared magnitudes is at least \((M-D)/D\). The verifier rejects a row whenever either certified upper bound is strictly below the corresponding necessary lower bound.

To upper-bound \(\exp(-x)\) with \(x\ge0\) rational, use
\[
 e^{-x}\le\left(1-y+y^2/2\right)^{2^{16}},
 \qquad y=\min(x,64)/2^{16}.
\]
The quadratic upper bound for \(e^{-y}\) follows from the Taylor remainder sign. Evaluate it with upward rounding at scale \(10^{24}\), then repeat upward-rounded squaring 16 times. This gives a certified rational upper bound at every orbit breakpoint, including half-integer \(x\), using doubled integer breakpoint arguments. All logarithm, cosine, exponential and square-root bounds used in the certificates have explicit rational or integer rounding direction.

The [exact verifier](../sims/mixed_orbit11.py) reconstructs the residual rows from [mixed_adapt11.py](../sims/mixed_adapt11.py), rechecks the singleton failures to recover the exact cardinalities rather than filling gaps in their printed ranges, and applies the single, unit-orbit and joint-binary-orbit tests. Optional NumPy is only used for sorting and summing bounded int64 marginal costs, with explicit overflow checks; the fallback uses arbitrary-precision Python integer sorting. No floating-point decisions or external solver are used.

## 5. Exact result

| Rejection method | Rows |
|---|---:|
| Individual character cost | 335 |
| Unit-orbit mass envelope | 82 |
| Joint binary-lift envelope | 27 |
| Unresolved | 15 |
| Total | 459 |

The remaining rows are precisely \(u=1,d=2\), \(p=37,m=73,\ldots,80\); \(p=41,m=81,\ldots,85\); \(p=43,m=85,86\). In particular all rows with \(p\ge47\) are rejected. Combined with the preceding adaptive, hybrid and unbounded proofs, this proves BGGH for every group of exponent dividing \(2p\) and odd prime \(p\ge47\).

The remaining fifteen rows are genuine failures of these sufficient tests, not known counterexamples. New structural or sharper occupancy/extraction arguments are needed. All theorem and exact computation claims remain subject to independent review; this is analytic mathematics with exact scalar certificates, not fully Lean-formalized and not a solution of unrestricted BGGH. No original-problem count change.
