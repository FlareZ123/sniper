# Exact rank-seven first failure at degree fifteen

Agent25, 2026-12-03. Companion to [Agent21 rank-sensitive constructions](rank-sensitive-cycle-agent21.md) and [prior-work disposition of the original](independent-b-bernardoff-agent25.md). This is a new rank-specific lower bound, not a new original-problem count.

## Theorem

There is a positive semidefinite complex Hermitian strict contraction of rank 7 with all squarefree cycle-support sums of orders 1 through 14 strictly positive and its order-15 sum strictly negative. Consequently all closed-walk coefficients of total degree <15 are nonnegative, and the first negative degree is 15. This extends the exact Fourier Gram witness range \(r=2,\ldots,6\) to \(r=7\).

Take \(n=15\), \(\zeta=e^{2\pi i/15}\), and integer weights
\[
(w_0,\dots,w_6)=(3051050,2429839,1874225,1346112,851066,403753,43954),
\quad W=\sum w_a.
\]
Let \(K_{ij}=\sum_{a=0}^6 w_a\zeta^{a(j-i)}/(15W+1)\), \(0\le i,j<15\). The unscaled matrix is a Fourier Gram: its nonzero eigenvalues are \(15w_a\), so the scaled matrix is PSD, rank 7, and operator norm strictly <1. Multiplication by a positive scalar has no effect on cycle signs.

## Exact proof of signs

Write \(P_d(X)=\sum_a w_a X^{ad\bmod n}\) in the group ring \(\mathbb Z[X]/(X^n-1)\). Every coefficient is nonnegative. For \(S\subseteq\{1,\ldots,n-1\}\) nonempty and \(j\in S\), define \(A_{S,j}\) as the group-ring sum of the products of edge polynomials along all paths beginning at 0, visiting precisely \(S\) once, and ending at \(j\). Use
\[
 A_{\{j\},j}=P_j,\qquad
 A_{S,j}=\sum_{i\in S\setminus\{j\}} A_{S\setminus\{j\},i}P_{j-i},
\quad Q_S=\sum_{j\in S}A_{S,j}P_{-j}.
\]
Thus \(Q_S(\zeta)\) is precisely the unscaled cycle sum of support \(S\cup\{0\}\); there is no factorial or orientation convention ambiguity. Cyclic translation preserves \(K\), so every nonempty support has a translate containing 0. Singleton signs follow from \(W>0\).

The exact certificate [sims/rank7_fourier_agent25.py](../sims/rank7_fourier_agent25.py) computes every \(Q_S\) with packed integers, without rounding group-ring coefficients. Let \(B=2^b>(n-1)!W^n\); encode \(\sum c_t X^t\) by \(\sum c_t B^t\). The total coefficient sum of every nonnegative polynomial encountered, including every unreduced multiplication, is at most \((n-1)!W^n\): the path has at most \(n\) factors of mass \(W\) and at most \((n-1)!\) ordered terms. Thus no carries occur, and multiplication modulo \(X^n-1\) is ordinary integer multiplication followed by adding the high block (shifted by \(nb\) bits) to the low block. All additions are likewise carry-free. This avoids separate costly large-integer convolution loops.

The real part of \(Q_S(\zeta)\) is \(\sum_t c_t\cos(2\pi t/n)\). Hermitian symmetry makes it real. For rigorous fixed-point bounds the verifier encloses \(\pi\) using \(16\arctan(1/5)-4\arctan(1/239)\) and 80-term alternating rational sums with the next term as error. The endpoints are rounded outwards to 200-bit dyadics, then the cosine at each angular endpoint is enclosed by a 64-term rational Taylor sum and its next term. The decreasing tail and cosine monotonicity on \([0,\pi]\) justify these bounds. Round cosine endpoints outward to 144-bit dyadics; since all \(c_t\ge0\), summation with the respective lower and upper endpoints gives rigorous sign bounds.

All \(2^{14}-2=16382\) proper nonempty rooted masks (plus the positive singleton) pass strictly. The minimum normalized lower bound for proper rooted masks is greater than \(13435634870473632028/10^{30}>0\); the full-support normalized upper bound is at most \(-15755618295940026/10^{30}<0\). Normalization is by \((|S\cup\{0\}|-1)! W^{|S\cup\{0\}|}\), not by the contraction factor. The integer checker asserts the signs before printing these outward-rounded rational summaries.

Actual local stdout (Python standard library, no symbolic packages or floating-point acceptance):

    r=7 n=15 weights=[3051050, 2429839, 1874225, 1346112, 851066, 403753, 43954] proper=16382 worst_mask=8191 min_lower=13435634870473632028/1000000000000000000000000000000 full_upper=-15755618295940026/1000000000000000000000000000000
    PASS elapsed seconds 16.618525957999736

The rational sign-check code is independent of the earlier group-ring/root-isolation verifier. The weights were found numerically by maximizing the minimum sign margin, then rounded to positive integers; the search is not part of the proof. Strict negativity on full support and strict positivity on every smaller support, together with the finite multiaffine sign criterion applied to principal submatrices, establish the first negative total degree exactly.

**Remaining question:** this proves a lower bound 15 at rank 7 but no matching upper bound, and does not establish a uniform construction for all higher ranks. Independent review and scoped novelty for the companion remain pending.
