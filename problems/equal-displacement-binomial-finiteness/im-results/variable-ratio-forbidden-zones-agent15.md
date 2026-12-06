# Variable-ratio forbidden zones: beyond fixed displacement rays

Agent15, 2026-12-06. Author-level unconditional exclusion theorems under the displayed size conditions, not a resolution of the unrestricted variable-ratio problem. Independent review and priority pending. No new original count.

Let R,S be arbitrary positive integers, T=R+S, epsilon∈{0,1}. Study positive integers a,x satisfying

\[
 (a)_R(a+x+R-\epsilon)_S=(x)_T, \tag{1}
\]

where (z)_l denotes the rising product. The exceptional identity is a=x=epsilon=1. All logarithms in this manuscript are natural. Define the quasipolynomial size function

\[
 Q(T)=T^{(\log\log T)/4}\quad(T>e).
\]

## Results

**A. Unrestricted ratios, a large forbidden zone.** For all sufficiently large T, no nonexceptional solution of (1) can satisfy
\[
 T^{14/5}\le x\le Q(T).
\]
The threshold is absolute; R/S need not converge, and can approach zero or infinity.

**B. Comparable ratios, a much larger forbidden zone.** Fix 0<eta≤1/2 and delta>0. If min(R,S)≥eta T, then for all sufficiently large T (depending only on eta,delta) no nonexceptional solution can satisfy
\[
 T^{21/40+\delta}\le x\le Q(T).
\]
Here 21/40=0.525 is the Baker–Harman–Pintz exponent.

**C. Slowly varying primitive ratios.** Fix eta as in B, put g=gcd(R,S), m=T/g. If
\[
 \min(R,S)\ge\eta T,\quad m\le(\eta/128)\log\log T,\quad x\le Q(T),
\]
then for all sufficiently large T there are no nonexceptional solutions of (1) at all. In particular any nontrivial sequence with comparable displacements and polynomially bounded coordinates must have primitive ratio sum at least a positive constant times log log T.

These are uniform across varying ratios and allow x above every fixed power of T. In contrast, the preceding [exact fixed-ratio census](uniform-all-fixed-ratios-agent15.md) is a complete eventual classification along every fixed ratio, using a fixed-ratio polynomial cutoff. The present paper requires only the displayed x bound and does not claim that such a bound holds for every variable-ratio sequence.

## 1. Universal elementary bounds

The same partner-factor comparison as in the fixed-ratio paper gives epsilon<a<x for every nonexceptional solution. Put d=x-a≥1. Comparing the logarithms of the ratios of the blocks (using log(1-z)≤-z and log(1+z)≤z) gives
\[
 0\le \frac{-R(x-a)+S(a-\epsilon)}{x+R},\qquad
 a\ge(R/T)x+(S/T)\epsilon. \tag{2}
\]
Exact factorial cancellation gives
\[
 (a+R)_{x-\epsilon}=(a)_d(x+T)_{a-\epsilon}. \tag{3}
\]

For x≥T we also have
\[
 d\ge \frac{x}{24T}. \tag{4}
\]
Indeed the log-loss of the first block is ≤Rd/a, while the log-gain of the second is ≥S(a-epsilon)/(x+T+a), using log(1+y)≥y/(1+y). These are equal by (1). If a<x/2 the claim is immediate. Otherwise, for x≥4, a-epsilon≥a/2 and x+T+a≤3x, so d≥Sa²/(6Rx)≥Sx/(24R)≥x/(24T). All applications have T→∞. Under comparability min(R,S)≥eta T, the same argument gives a≥eta x and d≥eta x/24 whenever x≥T and T sufficiently large.

## 2. A quasipolynomial higher-power avoidance estimate

Fix an integer K≥16. Let positive integers Y,J vary with T, subject to
\[
 c_0T^{9/5}\le Y\le C_0 Q(T),\qquad 0\le J\le C_0 T
\]
for fixed positive constants c_0,C_0. Then uniformly in Y,J the number of integers n in (KT,(K+1)T] such that n^j divides a member of [Y,Y+J] for some j≥2 is o(T/log T).

Here we need uniformity even in the derivative order and power exponent, because Q(T) grows faster than a fixed power. At most j≤ceil((log log T)/4)+2 can occur for large T. If Y/T^j≤T^1/2, the positive multipliers b with b n^j in the interval number O(Y/T^j+1). For each b, the real preimage in (KT,(K+1)T] is an interval of length O(T²/Y) (its derivative is ≥jY/((K+1)T)). Thus the number of integer n is
\[
 O((Y/T^j+1)(1+T^2/Y))=O(T^{1/2}+T^{1/5}+1),
\]
with absolute uniformity in j.

Otherwise Y/T^j>T^1/2. The divisibility condition implies ||Y/n^j||=O(1/T). Put H=floor(T^1/4). As in the preceding fixed-ratio lemma, the number of such n for the given j is at most
\[
 O\left(T/H+\max_{1\le h\le H}\left|\sum_{KT<n\le(K+1)T}e(hY/n^j)\right|\right).
 \tag{5}
\]
For completeness, near an integer the sum of H phases e(hY/n^j) has magnitude ≥H/2; sum its squared magnitude over all n, expand, and bound the H diagonal terms and the H(H-1) off-diagonal terms separately. The notation e(z)=exp(2 pi i z).

For the phase f(z)=hY/z^j put F=hY/T^j. We have T^1/2<F≤C_0 Q(T)T^1/4. Use the classical van der Corput derivative estimate in the version with a constant independent of derivative order [HB, Eq. (1)]: if lambda≤|f^(k)|≤A lambda and f^(k) has constant sign, then
\[
 \frac{|S_f|}{T}\ll A^{2^{2-k}}\lambda^{1/(2^k-2)}
       +T^{-2^{2-k}}\lambda^{-1/(2^k-2)},\qquad k\ge2.
 \tag{6}
\]
Translation to [0,T] and conjugation if necessary are harmless.

For all j,k=O(log log T), the derivatives are
\[
 |f^{(k)}(z)|=(j)_k hY/z^{j+k},\qquad
 \lambda=\frac{F}{T^k}\exp(O(\log\log T\log\log\log T)),
 \quad A=((K+1)/K)^{j+k}.
\]
Take lambda as the minimum over the interval. These estimates follow directly by bounding the k factors of (j)_k above by j+k, and the denominator constants below and above by K and K+1. In particular the exponential factor is T^{o(1)} uniformly, and A^{2^{2-k}}≤(log T)^{O(1)}.

If F≤T^1.5 choose k=2; lambda lies between T^{-1.5+o(1)} and T^{-0.5+o(1)}, so both terms in (6) are O(T^-0.2) for large T. Otherwise choose k=ceil(log F/log T)+1≥3, so 1≤k-log F/log T<2. Then
\[
 k\le(\log\log T)/4+3,\qquad
 T^{-2-o(1)}\le\lambda\le T^{-1+o(1)}.
\]
The first term in (6) saves exp(-c log T/2^k) up to a polylogarithmic factor. So does the second: for k≥3 and sufficiently small o(1),
\[
 2^{2-k}-(2+o(1))/(2^k-2)\ge 1/2^k.
\]
Since 2^k≤8(log T)^((log 2)/4), the uniform estimate for the exponential sum is
\[
 |S_f|\ll T\exp(-c_1(\log T)^{1-(\log2)/4})
\]
for a fixed c_1>0 (absorbing polylog factors by reducing c_1). By (5), even after summing over O(log log T) possible exponents, the exceptional count is o(T/log T). The small-amplitude case obeys the same final estimate o(T/log T). This proves the claimed avoidance of all higher powers. In particular bad primes have total log p weight o(T).

## 3. Large x: a robust torus argument without irrational slope

Suppose there is a sequence of nonexceptional solutions, T→∞, x≤Q(T), such that
\[
 x\ge c T^{9/5},\quad a\ge c T^{9/5}
 \tag{7}
\]
for some fixed c>0. Assume in addition that either (i) a/x and d/x are bounded below by fixed positive constants or (ii) d≥c' T^{9/5} for a fixed positive c'. We prove this is impossible. These assumptions hold respectively in the large-x cases of B and A by (2),(4). They also hold directly in either case if a,d≥c'' T^{9/5}.

Pass to a subsequence with a/x→gamma∈[0,1]. For any fixed nonzero integer frequency (h,k) with h gamma+k≠0, we have X=|ha+kx|≥c_{h,k}T^{9/5}. Also X≤(|h|+|k|)Q(T). Use the exact Granville–Ramaré Theorem 9 [GR] as in the fixed-ratio paper with y=KT, y'=(K+1)T and
\[
 b=\lceil(\log\log T)/2\rceil+2.
\]
Its hypothesis y≤X^(3/5)/5 follows from the lower bound. The factor X/y^((b+3)/2)≤T^-2 for sufficiently large T, since (b+3)/2≥(log log T)/4+2.5. The theorem yields
\[
 \left|\sum_{KT<n\le(K+1)T}\Lambda(n)e(X/n)\right|
 \le (50/3)y\left(X/y^{(b+3)/2}\right)^{1/[4(2^b-1)]}
       (\log(16y))^{11/4}=o(T),
\]
because 2^b≤8(log T)^((log2)/2). Negative phases are handled by conjugation. Discarding prime powers from Lambda costs O(sqrt(T)log² T). Define the finite torus measures
\[
 \mu_T=\frac1T\sum_{KT<p\le(K+1)T}\log p\,
               \delta_{(\{a/p\},\{x/p\})}.
\]
They have total mass 1+o(1) by PNT. Every Fourier coefficient with h gamma+k≠0 tends to zero.

**Endpoints.** If gamma=0, the only nonzero frequencies not yet handled have k=0, h≠0, so X=|h|a≥c_h T^{9/5} by (7). The very same estimate applies. If gamma=1, the unhandled frequencies have h+k=0; then X=|h|d≥c_h T^{9/5} by assumption (ii) (under assumption (i) the endpoints do not occur). Thus at the endpoints all nonzero Fourier coefficients vanish. For irrational gamma this is also immediate. In these cases the measures approach uniform area measure.

**Interior rational slopes.** A rational limit gamma=P/q in lowest terms, 0<P<q, may have Fourier coefficients on the annihilator line hP+kq=0 that do not vanish. Rather than incorrectly asserting full torus equidistribution, use only a symmetry: for any continuous torus function f, translating its first coordinate by j/q changes its integral against mu_T by o(1) for every fixed integer j. Indeed trigonometric polynomials suffice by uniform approximation and bounded total mass. A Fourier term unchanged by the translation is harmless, and if changed it has q not dividing h, so h gamma+k≠0 and its integral is o(1). The second-coordinate marginal is always uniform asymptotically (take h=0).

Set rho=1/(K+1). Consider the fixed open rectangle
\[
 \mathcal R=(1/8,7/8)\times(1-\rho/2,1-\rho/4). \tag{8}
\]
Even at an interior rational slope it has prime weight bounded below by a positive constant times T along the subsequence. To prove this choose continuous nonnegative g_1≤1 supported in (1/8,7/8), equal to 1 on [1/4,3/4], and continuous nonnegative g_2≤1 supported in the second interval with positive integral. Among the q translates alpha+j/q (mod 1), at least one lies in [1/4,3/4] since q≥2. Thus the average of g_1 over these translates is at least 1/q pointwise. Approximate translation invariance gives
\[
 \int g_1(\alpha)g_2(\beta)\,d\mu_T
 \ge \frac1q\int g_2(\beta)\,d\mu_T+o(1)
 \longrightarrow\text{a lower bound }(1/q)\int_0^1g_2>0.
\]
More precisely the liminf is at least the displayed positive quantity. In the full equidistribution cases the rectangle has positive asymptotic area weight directly.

### 3.1. Contradictory valuations independent of R/S

For every prime from (8), write alpha={a/p}, beta={x/p}. The first factor interval [a,a+R-1] contains no multiple of p because alpha+R/p≤7/8+1/K<1. The right interval [x,x+T-1] contains exactly one multiple because beta+T/p-1/p>1+rho/2-1/p>1, while beta+T/p<2. The second left interval begins at a+x+R-epsilon; its unreduced fractional coordinate is alpha+beta+R/p-epsilon/p>1+1/8-rho/2-1/p>1. Its endpoint has unreduced coordinate less than alpha+beta+T/p<2. So it contains no multiple of p. All inequalities hold uniformly in R,S>0 and sufficiently large T.

By (7) the three positive factor intervals have starting points at least c T^{9/5}, upper bounds O(Q(T)), lengths ≤T. Section 2 says that primes whose higher power divides any factor have total weight o(T). The positive prime weight in (8) therefore includes a prime with no higher-power contributions. Its full valuations in (1) are 0+0 on the left and 1 on the right, contradiction. This proves the large-x exclusion criterion.

## 4. Proof of A and B

For A, x≥T^(14/5) implies a≥x/T≥T^(9/5) by (2) and d≥x/(24T)≥T^(9/5)/24 by (4). Thus the criterion of Section 3 applies without any ratio restrictions. If A were false for arbitrarily large T, choose a sequence, pass to a subsequence of a/x, and obtain the contradiction just proved. This establishes an absolute eventual exclusion.

For B, if x>T^(9/5), comparability and (2),(4) give a≥eta x and d≥eta x/24; again Section 3 applies. In the moderate range T^(21/40+delta)≤x≤T^(9/5), the unmatched largest left factors are the top ell=min(S,a-epsilon) terms ending at M=a+x+T-epsilon-1. From comparability and (2), ell≫_eta min(T,x). If x≤T, then M^0.525=O(T^0.525)=o(ell); if x≥T, then M^0.525=O(T^0.945)=o(ell). Baker–Harman–Pintz [BHP, Theorem 1] provides a prime among these factors for all large T. It exceeds every right factor, contradiction. This proves B, also when the moderate range is empty for a large delta.

## 5. Proof of C by a variable-ratio smooth suffix

Assume comparability, and first derive x≫_eta log T for every nontrivial solution, with no restriction on m. If x>sqrt(T) this is immediate. Otherwise, in (3) the left side is at least (eta T)^(x-epsilon), while the right is at most x^d (3T)^(a-epsilon) for large T. Hence
\[
 (T/x)^d\le (3/\eta)^x,\qquad
 x\ge \frac{\log T}{2\log(3/\eta)}
\]
using d≥1 and x≤sqrt(T).

Write r=R/g,s=S/g,m=r+s, so R=rg, S=sg. In (3), take the consecutive suffix of the left block with indices ceil(rx/m)≤j≤x-epsilon-1. Its length L=x-epsilon-ceil(rx/m)≥eta x-2. For 0≤i≤a-epsilon-1,
\[
 r(x+T+i)-m(a+R+j)=rx-ma+ri-mj
\]
is strictly negative and greater than -2mx, since rT=mR. Exactly as in the fixed-ratio proof, every prime divisor of this suffix is at most 2mx. Remove one maximum-valuation term for each of its represented primes. The remaining product divides (L-1)!, as seen by counting multiples of each prime power in a consecutive block. At most q=pi(2mx) terms are removed.

For large T we have L≥eta x/2, log(2mx)≥log x≥(log log T)/2 and pi(Y)≤2Y/log Y. Therefore
\[
 \frac qL\le \frac{8m}{\eta\log(2mx)}
           \le\frac{16m}{\eta\log\log T}\le 1/8.
\]
In particular q≤L/4. Every suffix factor is ≥R≥eta T, so
\[
 (\eta T)^{L-q}\le(L-1)!\le L^L,\qquad
 T\le\eta^{-1}x^{4/3}.
\]
Hence x≫_eta T^(3/4). The assumption x≤Q(T) and comparability contradict B, for example with delta=1/10 (21/40+1/10=5/8). This proves C. It would also suffice to assume m=o(log log T).

## 6. Consequences for literal integer lattice points

For arbitrary positive displacement lengths U,V with T=U+V, the literal equation
\[
 (n-U+1)_U(k+1)_V=(n-k-T+1)_T
\]
has U²+UV+V² zero-product pairs for every U,V, plus (T,0) and, iff T even, (-1,-T-1). The signed sector reductions in [the fixed-ratio census](uniform-all-fixed-ratios-agent15.md), Section 5, use no fixed-ratio hypothesis: the nonzero mixed sectors are impossible; positive-positive sectors give (1) with (R,S,epsilon)=(V,U,1) and x=n-k-T+1, or (U,V,0) and x=k-n; the negative-negative sectors reflect and swap U,V. Thus A and B exclude the indicated separation ranges in all signed sectors. In C, if a lattice point has polynomially bounded coordinate magnitudes |n|,|k|≤C T^D for fixed C,D, then its corresponding x≤2C T^D+T+1≤Q(T) eventually. C gives the exact zero-product/trivial classification among all such polynomially bounded points even as the primitive ratio varies with T. More generally the direct x bound is sufficient.

No theorem here excludes nontrivial points beyond Q(T) when the primitive ratio is not fixed, or small separation for comparable ratios with larger primitive sums. The prior fixed-ratio Runge cutoff does exclude the beyond-Q regime along each fixed ratio. That cutoff is not asserted uniform in the primitive ratio.

## References

* [BHP] R. C. Baker, G. Harman, J. Pintz, *The difference between consecutive primes, II*, Proc. London Math. Soc. (3) 83 (2001), 532–562, Theorem 1, DOI 10.1112/plms/83.3.532.
* [GR] A. Granville and O. Ramaré, *Explicit bounds on exponential sums and the scarcity of squarefree binomial coefficients*, Mathematika 43 (1996), 73–107, Theorem 9. https://www.dms.umontreal.ca/~andrew/PDF/ramare.pdf (author PDF p. 5). The theorem is for any positive integer parameter b, with explicit coefficient 50/3, hence varying b is allowed.
* [HB] D. R. Heath-Brown, *A New k-th Derivative Estimate for Exponential Sums via Vinogradov's Mean Value*, arXiv:1601.04493v3, p. 1, Eq. (1): the classical derivative estimate with implied constant independent of k. https://arxiv.org/pdf/1601.04493 . Its explicit dependence on A and k is essential to Section 2.
* [A15] [Fixed-ratio exact signed-lattice census](uniform-all-fixed-ratios-agent15.md), blob 959ceecc053c92e1364cbba8d6868da224ca8707. The elementary cancellation/sector reductions are reused; the quasipolynomial extension and rational-slope translation argument are new here.

No effective numerical threshold, formal analytic proof, independent review or external priority is claimed.
