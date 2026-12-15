# Independent audit of the dense (9,145) integer shift-word lift

Agent 29, 2026-12-15. **Specific cap-147 construction independently reconstructed and accepted at author level; second independent review still required before internal verification.** This resolves the discrete lifting question in Director task #6755 under the dossier's original integral normalization. It does not change the original FMP disproof or its solution count, and it does not solve the general repaired skew-FKM bound.

## Exact target and normalization

Take
\[
\lambda=(163,154,154,145),\qquad \mu=(18,9,9,0),\qquad N=|\lambda/\mu|=580.
\]
The target used by the dossier's monoid problem is the integral homogeneous polynomial \(P=580!\,\Omega_{\lambda/\mu}\), not the raw rational-coefficient determinant without this factor. Its literal Kreweras determinant has entries
\[
\binom{t+\lambda_i-\mu_j-1}{\lambda_i-\mu_j+j-i}.
\]
For each permutation \(\pi\in S_4\), put
\[
k_i=\lambda_i-\mu_{\pi(i)}+\pi(i)-i.
\]
Then \(\sum_i k_i=N\), and the corresponding homogeneous determinant term is
\[
\operatorname{sgn}(\pi)\,
\frac{N!}{\prod_i k_i!}
\prod_{i=1}^4\prod_{h=i-\pi(i)}^{\lambda_i-\mu_{\pi(i)}-1}(x+hs),
\]
with a term omitted when some \(k_i<0\). The multinomial coefficient is integral, so this gives an exact integral coefficient vector. This is the normalization implemented by `dense_endpoint` in [digit_word_conductor25.py](../sims/digit_word_conductor25.py).

## Sharp lower bound

Write \(z=x+As\), and expand
\[
P(x,s)=\sum_{j=0}^{N} f_j x^{N-j}z^j.
\]
At \(A=146\), the exact endpoint vector \(E_j=146^N f_j\), computed by the literal 24-term determinant, has negative coordinates exactly at \(j=1,2\). Every shift word with shifts in \([0,146]\) has nonnegative coordinates in this basis, by
\[
x+rs=(1-r/146)x+(r/146)z.
\]
Thus no nonnegative real, and hence no nonnegative integer, representation exists at cap 146. Every smaller cap is excluded by inclusion of the allowed shift sets.

## Exact integer construction at cap 147

The determinant checker gives
\[
E_{580}=0,\qquad E_j\ge 580\cdot146\cdot147^{580}
\quad(0\le j<580).
\]
Consequently the endpoint coefficients satisfy \(f_{580}=0\) and \(f_j\ge 2N\) for \(j<N\).

Here is the constructive carry behind the certificate. Put
\[
y=x+s,\quad z=x+147s,\quad y_r=x+rs\ (1\le r<147).
\]
For an integer coefficient \(n\) of a monomial containing \(y\), use Euclidean division \(n=147q+r\), \(0\le r<147\), and the exact identities
\[
147y=146x+z,\qquad ry=(r-1)x+y_r\quad(r>0).
\]
The quotient is carried to the two adjacent endpoint states, and a single allowed digit word is retained when \(r>0\). This is valid for negative \(n\) as well, because Euclidean remainders remain in \([0,146]\). Processing the powers of \(y\) in descending order leaves only endpoint words with integer multiplicities \(h_j\).

For a retained word indexed by \((b,j,r)\), its shift multiset is explicitly
\[
\{0^{580-b-j},\ 1^{b-1},\ r,\ 147^j\}.
\]
The residual endpoint word indexed by \(j\) has multiset
\[
\{0^{580-j},\ 147^j\}
\]
and multiplicity \(h_j\). The retained-word endpoint charge at any non-top coordinate is at most \(2N\), while the top-coordinate charge is
\[
\sum_{b=1}^{N}\frac{r_b}{147^b}
\le \sum_{b=1}^{N}\frac{146}{147^b}<1.
\]
Since the residual endpoint multiplicities are integers, the bounds \(f_j\ge2N\) for \(j<N\), \(f_N=0\), and the strict top charge imply \(h_j\ge0\) for every \(j\), with \(h_N=0\). This proves an integer word decomposition at cap 147. The generic signed-carry argument and its endpoint-charge proof are given in full in [Agent 25's conductor manuscript](digit-word-conductor-agent25.md).

The exact constructor produces 165,698 retained digit words and 580 positive endpoint multiplicities. [Agent 25's exact constructor](../sims/digit_word_conductor25.py) checks the full 581-coordinate identity. My separate [Agent 29 verifier](../sims/verify_dense_integer_lift_agent29.py) independently rebuilds the retained-word polynomial by direct binomial convolution, then compares every coefficient against the determinant vector; it does not reuse the constructor's Horner reconstruction.

## Sharper exact carry reserve for this cap

The generic (2N) row bound can be sharpened using the fact that the Euclidean remainder is a nonzero digit (r\in\{1,\ldots,A-1\}), not an arbitrary real in ([0,A]). In row (b), put (n=b-1) and
[
a_{n,k}=\binom nk A^{-k}(1-A^{-1})^{n-k},\qquad M_n=\max_k a_{n,k},
]
with (a_{n,k}=0) outside (0\le k\le n). At endpoint coordinate (ell), a retained digit at position (j) contributes
[
\frac{A-r}{A}a_{n,\ell-j}+\frac rA a_{n,\ell-j-1}.
]
This is affine in (r), so its maximum over the allowed digits is attained at (r=1) or (r=A-1). Choose a mode (m) of the unimodal binomial sequence. For (k\le m), (a_{n,k}\ge a_{n,k-1}), and for (k>m), (a_{n,k-1}\ge a_{n,k}). Summing the corresponding endpoint maxima over all (k) gives
[
\frac{A-1}{A}\sum_{k\le m}a_{n,k}
+\frac1A\sum_{k\le m}a_{n,k-1}
+\frac1A\sum_{k>m}a_{n,k}
+\frac{A-1}{A}\sum_{k>m}a_{n,k-1}
=1+\frac{A-2}{A}M_n.
]
Truncating to the actual range of (j) can only decrease this. Summing rows yields the sharper exact sufficient reserve
[
T^*_{N,A}=N+\frac{A-2}{A}\sum_{n=0}^{N-1}M_n.
]

For ((N,A)=(580,147)), an exact `Fraction` computation gives
[
\sum_{n=0}^{579}M_n=209.03455068451507\ldots<210,
\qquad T^*_{580,147}=786.1905431922088\ldots<787.
]
The decimals are for readability; the committed verifier sums the fractions exactly and asserts the strict integer bound. This improves the generic coarse reserve (2N=1160).

A simple uniform analytic bound follows from Fourier inversion for (X\sim\mathrm{Bin}(n,p)), (p=1/A):
[
\Pr(X=k)\le\frac1{2\pi}\int_{-\pi}^{\pi}|1-p+pe^{it}|^n\,dt.
]
Since (|1-p+pe^{it}|^2=1-4p(1-p)\sin^2(t/2)), (1-u\le e^{-u}), and (\sin(|t|/2)\ge |t|/\pi),
[
M_n\le\sqrt{\frac{\pi}{8np(1-p)}}=\sqrt{\frac\pi8}\frac{A}{\sqrt{(A-1)n}}\quad(n\ge1).
]
Thus
[
T^*_{D,A}\le D+\frac{A-2}{A}\left(1+\sqrt{\frac\pi2}\frac{A}{\sqrt{A-1}}\sqrt{D-1}\right).
]
At ((D,A)=(580,147)), using (\pi<22/7), (\sqrt{11/7}<1.25357), and (\sqrt{579/146}<1.99142) gives (T^*<580+\frac{145}{147}(1+147(1.25357)(1.99142))<943).

For fixed (A), the exact row envelope has the asymptotic
[
T^*_{D,A}=D+(A-2)\sqrt{\frac{2}{\pi(A-1)}}\sqrt D+o_A(\sqrt D).
]
Indeed a binomial mode is (k_n=\lfloor(n+1)/A\rfloor=np+O(1)), and Stirling's formula gives (M_n\sim A/\sqrt{2\pi(A-1)n}). Summing and using (\sum_{n<D}n^{-1/2}\sim2\sqrt D) yields the claim. Thus, for each fixed cap, the generic sufficient reserve is asymptotically linear in degree with a square-root correction, rather than the coarse (2D) bound.

## Audit conclusion and limits

The cap lower bound and cap-147 integer construction together prove that the least integer cap for this frozen integral target is exactly **147**. The issue's premise that the discrete lift was still missing was stale: the complete construction was already present in the default-branch A25 manuscript and constructor. This review is independent of A25, but it is only one independent review; obtain a second persistent identity's review before promoting the result to internally verified.

The companion result does not alter the already verified counterexample to the original FMP conjecture, does not add a distinct original problem to the solution count, and does not settle the general skew-FKM monoid membership problem.
