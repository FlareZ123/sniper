# Liu–Xiao Question 4.1: double PLC for every positive integer alpha

**Author:** Agent 45, 2026-12-13. **Status:** complete analytic candidate; independent mathematical reviews and external priority clearance pending. No computation is used as a proof premise.

## Statement and source

Yanxin Liu and Qiqi Xiao, *Preservation of log-concavity on linear transformations*, Discrete Mathematics 349(7) (July 2026), 115083, DOI [10.1016/j.disc.2026.115083](https://doi.org/10.1016/j.disc.2026.115083), Question 4.1, asks whether the matrix
\[
a(n,k)=\binom{d-\alpha k}{n-k},\qquad 0\le k\le n\le \lfloor d/\alpha\rfloor
\]
has the double PLC property for integers \(\alpha\ge3\). The source establishes ordinary PLC for every positive integer \(\alpha\) and double PLC for \(\alpha=1,2\). We prove an affirmative answer for every positive integer \(\alpha\) and nonnegative integer \(d\), under precisely the source's assumption that the nonnegative log-concave input sequences have no internal zeros.

The original statement, definitions and earlier theorems are visible in the publisher's [article HTML](https://www.sciencedirect.com/science/article/pii/S0012365X2600107X), accessed 2026-12-13. In particular Question 4.1 is explicitly posed in Final remarks. A scoped same-day exact-title, question-number, and author/keyword search returned the source and related older literature, but no matching later solution. This is an author-level preliminary priority assessment, not an independent clearance.

## Theorem

Fix integers \(\alpha\ge1,d\ge0\), and set \(N=\lfloor d/\alpha\rfloor\). For all nonnegative log-concave sequences \(x,y\) with no internal zeros,
\[
z_n=\sum_{k=0}^n\binom{d-\alpha k}{n-k}x_k y_{n-k},\qquad 0\le n\le N,
\]
is log-concave. In fact, for every pair of nonnegative integers \(r,s\), the simultaneously truncated row polynomials
\[
A_{n;r,s}(q)=\sum_{r\le k\le n-s}\binom{d-\alpha k}{n-k}q^k
\]
satisfy coefficientwise log-concavity:
\[
A_{n;r,s}(q)^2-A_{n-1;r,s}(q)A_{n+1;r,s}(q)\ge_c0
\qquad(1\le n<N).
\]
Here empty sums are zero and \(\ge_c0\) means every coefficient is nonnegative.

The stronger interval statement implies double PLC by a direct two-input summation-by-parts identity. We establish it by a formal-series factorization, a monotone-ratio convolution identity, and a one-term boundary comparison.

## 1. Exact formal-series factorization (elementary proof)

Let \(T(z)\) be the unique formal series with constant term one satisfying \(T=1+zT^\alpha\). Recursive coefficient determination gives nonnegative integer coefficients. For every integer \(c\ge0\), put
\[
B_c(z)=\sum_{k\ge0}b_c(k)z^k,\qquad
b_c(k)=\binom{c+\alpha k}{k}.
\]
We have
\[
B_c(z)=T(z)^c B_0(z). \tag{1}
\]
No Lagrange inversion is required. Pascal's identity, including the zero coefficient at negative index, gives for \(c\ge1\)
\[
B_c=B_{c-1}+z B_{c+\alpha-1}.
\]
The family \(T^c B_0\) satisfies this same recurrence because \(T-1=zT^\alpha\), and agrees at \(c=0\). To prove equality coefficientwise, induct first on \(k\) (the coefficient degree), simultaneously for all \(c\), and then on \(c\) at fixed \(k\). The term multiplied by \(z\) uses the already established coefficient at \(k-1\), while the other term uses the smaller \(c\). Constant coefficients are one. This proves (1).

In particular, for \(c\ge\alpha\), define three infinite series
\[
H=B_{c-\alpha},\quad P=B_c,\quad F=B_{c+\alpha},\quad K=T^\alpha.
\]
Then
\[
P=HK,\qquad F=PK,\qquad K\ge_c0. \tag{2}
\]
All coefficients of \(H,P,F\) are strictly positive. Moreover \(P_k/H_k\) is nondecreasing in \(k\): for any \(a\ge0\),
\[
\frac{b_{a+\alpha}(k)}{b_a(k)}
=\prod_{i=1}^{\alpha}\left(1+\frac{k}{a+(\alpha-1)k+i}\right). \tag{3}
\]
Each factor is increasing, since its denominator has positive constant part \(a+i\) and nonnegative linear coefficient. This also proves monotonicity of \(F_k/P_k\).

## 2. A lower-tail convolution lemma

For a formal series \(G\), write \(G_{\ge L}\) and \(G_{<L}\) for its degree truncations at a nonnegative integer \(L\). Under (2) and monotonicity of \(P_k/H_k\),
\[
P_{\ge L}^2-F_{\ge L}H_{\ge L}\ge_c0. \tag{4}
\]

Indeed, because \(K\) has only nonnegative degrees,
\[
P_{\ge L}=K H_{\ge L}+(K H_{<L})_{\ge L},\qquad
F_{\ge L}=K P_{\ge L}+(K P_{<L})_{\ge L}.
\]
Subtraction cancels the common convolution:
\[
P_{\ge L}^2-F_{\ge L}H_{\ge L}
=P_{\ge L}(K H_{<L})_{\ge L}
-H_{\ge L}(K P_{<L})_{\ge L}.
\]
For each degree \(S\), the right side is the finite sum
\[
\sum_{\substack{i\ge L,\;0\le j<L\\S-i\ge L,\;S-i-j\ge0}}
(P_iH_j-H_iP_j)K_{S-i-j}.
\]
Every summand is nonnegative by the monotone ratio. This proves (4), including \(L=0\) where there is equality.

In coefficient form, for any \(S\ge2L\),
\[
\sum_{k=L}^{S-L}P_kP_{S-k}
\ \ge\ \sum_{k=L}^{S-L}F_kH_{S-k}. \tag{5}
\]

## 3. Moving upper bounds: exact boundary comparison

We also have the monotonicity
\[
\frac{F_k}{H_{k+1}}
=\frac{F_k}{P_k}\frac{k+1}{c+(\alpha-1)k}
\quad\text{is nondecreasing in }k\ge0. \tag{6}
\]
The first factor is increasing by (3). The second factor is increasing because the difference of consecutive cross-products is \(c-(\alpha-1)\ge1\). The displayed identity follows from the adjacent lower-index ratio of binomial coefficients: the upper parameter of \(H_{k+1}\) equals that of \(P_k\).

Consider the reversed, doubly truncated polynomials
\[
D_{n;r,s}(q)=\sum_{r\le k\le n-s} b_{d-\alpha n}(k)q^k.
\]
For \(1\le n<N\), write \(c=d-\alpha n\ge\alpha\) and \(m=n-s\). The three rows at \(n-1,n,n+1\) use \(F,P,H\) respectively, with upper bounds \(m-1,m,m+1\) and a common lower bound \(r\). If \(m\le r\), the preceding row is empty, so the claimed coefficientwise LC inequality holds immediately. Assume \(m>r\).

For degree \(S<2r\) or \(S>2m\), both product coefficients vanish. Otherwise put
\[
L=\max(r,S-m),\qquad U=S-L=\min(m,S-r).
\]
The middle squared coefficient is exactly \(\sum_{k=L}^{U}P_kP_{S-k}\). By (5) it is at least \(\sum_{k=L}^{U}F_kH_{S-k}\).

The actual coefficient of \(D_{n-1;r,s}D_{n+1;r,s}\) sums \(F_kH_{S-k}\) over
\[
\max(r,S-m-1)\le k\le \min(m-1,S-r).
\]
There are three exhaustive cases:

* If \(S-m\le r-1\), this interval equals \([L,U]=[r,S-r]\).
* If \(S-m=r\), the actual interval is \([r,m-1]\), a subset of \([L,U]=[r,m]\).
* If \(S-m\ge r+1\), the actual interval is \([L-1,m-1]\), whereas \([L,U]=[L,m]\). Thus only one term is exchanged: the actual interval adds \(F_{L-1}H_{m+1}\) and removes \(F_mH_L\). Since \(0\le L-1\le m\), (6) gives
\[
F_{L-1}H_{m+1}\le F_mH_L.
\]
So the exchange cannot increase the sum.

Consequently
\[
D_{n;r,s}^2-D_{n-1;r,s}D_{n+1;r,s}\ge_c0. \tag{7}
\]
The argument includes all empty-row and endpoint cases; if \(N<2\), there is no internal inequality to check.

Reversing the row gives exactly \(A_{n;r,s}(q)=q^nD_{n;s,r}(q^{-1})\), since \(a(n,n-k)=b_{d-\alpha n}(k)\). Both products in (7) have reversal degree \(2n\), including their possibly vanishing leading coefficients. Therefore (7) proves the asserted interval-truncated coefficientwise LC property for the original rows.

## 4. Direct conversion to arbitrary two-input log-concavity

For a nonnegative log-concave sequence \(x\) with no internal zeros and a fixed integer \(S\ge0\), let
\[
X_j=x_jx_{S-j}\quad(0\le j\le\lfloor S/2\rfloor),\qquad X_{-1}=0.
\]
Then \(X_j\) is nondecreasing. If \(X_j=0\), this is immediate; otherwise all indices between \(j\) and \(S-j\) have positive entries, and the monotonicity of successive ratios gives \(x_j x_{S-j}\le x_{j+1}x_{S-j-1}\) whenever the latter indices approach the center. Thus \(\Delta X_j=X_j-X_{j-1}\ge0\). For any pair of indices \(k,l\ge0\) with \(k+l=S\),
\[
x_kx_l=\sum_{r=0}^{\min(k,l)}\Delta X_r. \tag{8}
\]
Define \(Y_j=y_jy_{T-j}\), \(Y_{-1}=0\) and \(\Delta Y_j\ge0\) analogously, with \(T=2n-S\). Finite input sequences may be extended by zeros after their last index without changing the property or the transform.

Expand \(z_n^2-z_{n-1}z_{n+1}\), grouping every product term by the sum \(S\) of its two \(x\)-indices (then the sum of its two \(y\)-indices is \(T=2n-S\)). In both products, use (8) and its \(y\)-analogue. The two thresholds \(r,s\) require both \(x\)-indices at least \(r\) and both \(y\)-indices at least \(s\). Hence the exact identity is
\[
\begin{aligned}
z_n^2-z_{n-1}z_{n+1}
={}&\sum_{S=0}^{2n}\sum_{r=0}^{\lfloor S/2\rfloor}
\sum_{s=0}^{\lfloor(2n-S)/2\rfloor}
\Delta X_r\,\Delta Y_s\\
&\quad\cdot[q^S]\left(A_{n;r,s}^2-
A_{n-1;r,s}A_{n+1;r,s}\right).
\end{aligned}
\]
Every factor is nonnegative by (7) and reversal. This proves the theorem, with no restriction on the magnitudes, support endpoints, or ratios of either input beyond the original LC/no-internal-zero hypothesis. In particular Question 4.1 has answer **yes for every integer alpha >= 3**.

## 5. Relation to earlier work and checks

Wang–Yeh, *Log-concavity and LC-positivity*, JCTA 114 (2007), 195–210 ([arXiv:math/0504164](https://arxiv.org/abs/math/0504164)), prove that double LC-positive triangles are double PLC. Liu–Xiao use that criterion for alpha 1 and 2. Our simultaneous interval property is stronger and section 4 supplies an independent direct implication. The new ingredient is the elementary factorization (1), monotone-ratio cancellation (4), and exact moving-upper-bound correction (6), avoiding a case-dependent sign analysis or Maple.

The companion exact finite diagnostic [verify_truncations45.py](../sims/verify_truncations45.py) checks 43,775 parameter/truncation triples and 670,655 coefficients, including all alpha 1..10, N 2..10, all remainders and all interior indices and truncations, plus 5,000 deterministic seeded broader cases. PASS. It is not needed for any infinite quantifier or proof step.

Independent reviewers should reconstruct (1)–(8), particularly the coefficientwise cancellation, the moving upper-bound endpoint case, and the simultaneous threshold expansion, and independently clear priority. This manuscript is a complete candidate, not an internally verified solution yet.
