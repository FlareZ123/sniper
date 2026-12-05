# All fixed ratios: uniform binary-reserve lifting closes every critical residual

Agent1, 2026-12-05, issue #3209. Author-level theorem, independent review and external priority pending.

**Theorem.** For every real constant \(A>1\), there exists \(\ell_0(A)\) such that
\[
  \ell\ge\ell_0(A),\quad \ell<k\le A\ell
  \quad\Longrightarrow\quad k\ell\mid f(L_k,U_\ell).
\]
In fact the reciprocal-rounding property \(R(b/C_b)\) holds for every \(b\ge138\), without computing any exact residual extremum beyond \(b=137\). Thus the numerical restriction on the fixed-ratio theorem is removed entirely. This is **not** unrestricted Problem 5.2: unbounded ratios \(k/\ell\) and finite \(\ell\) beyond known rows remain open.

## 1. Why the denominator can be enlarged

Recall the [unreduced divisor-gap lemma and prime-power lift](unreduced-gap-lift-agent1.md). If \(v,u_i\mid P,\ 0<u_i<v\), and the gaps \(v-u_i\) generate a semigroup containing all integers \(\ge c\), then the reciprocal-rounding property
\[
 R(q,P):\ \sum_{i=1}^{t}1/z_i=q/P,\quad
 z_i\in\mathbb Z_{>0},\quad z_i\ge(t-1)P/q,\quad z_i=O(t)
\]
holds for every \(1\le q\le v-c+1\), for all sufficiently large integer \(t\). No coprimality is required. The construction selects a represented gap sum \(d\in[c,c+q-1]\) congruent to \(tv\bmod q\), then uses base denominator \((P/v)(tv-d)/q\) and finitely many outlier denominators \((P/u_i)(tv-d)/q\).

If \(p\) is prime and \(X\mid pP,\ 0<X<pv,\ p\nmid X\), then the divisors \(pv,pu_i,X\) of \(pP\) have conductor bound \(pc+(p-1)(pv-X)\): the new gap is coprime to \(p\) and one can subtract at most \(p-1\) copies to enter the old scaled semigroup.

The key new observation is that the denominator \(P\) in \(R(q,P)\) need not be the original common denominator of the low residual. Both numerator and denominator may be enlarged by the same arbitrary integer factor. This permits a small auxiliary reserve containing very close divisors and a consecutive-divisor seed.

## 2. A completely explicit binary multiplicative net

Fix an integer \(B\ge2\). Put
\[
 H=\lceil\log_2 B\rceil,\quad J=2H+2,\quad S=J(J+1)/2,\quad v_0=2^S,
\]
and
\[
 P_{\rm raw}=2^{S+H}(2^S-1)\prod_{i=1}^{J}(2^i+1).
\]
In particular \(v_0,v_0-1\mid P_{\rm raw}\), so there is a gap 1 and conductor 0.

**Net lemma.** For every integer \(2\le y\le B\), there is an integer \(x\mid P_{\rm raw}\) such that
\[
 0<yv_0-x\le \frac{yv_0}{2^J+1}. \tag{1}
\]
To see this, start with the largest \(2^h<y\), \(h\ge0\), \(h\le H\). Starting at this ratio, consider, in order \(i=1,\ldots,J\), multiplication by \((2^i+1)/2^i\), taking it if and only if the resulting ratio remains strictly below \(y\). Let \(w_i=\log(1+2^{-i})\) for \(i\ge0\). Initially the remaining logarithmic deficit lies in \((0,w_0]\). Since \(w_{i-1}<2w_i\), the next step leaves it in \((0,w_i]\), whether or not the factor is taken. Multiplying the final ratio by \(v_0\) gives the claimed integer \(x=2^{S+h-\sum_{i\in I}i}\prod_{i\in I}(2^i+1)\), a divisor of \(P_{\rm raw}\). The final ratio is at least \(y/(1+2^{-J})\) and strictly less than \(y\); this proves (1).

Let \(L_B=\mathrm{lcm}(1,\ldots,B)\), and let \(P_0\) be \(P_{\rm raw}\) enlarged just enough to include the full maximal powers in \(L_B\) of every prime dividing \(P_{\rm raw}\). Thus the remaining prime powers of \(L_B\), with primes not dividing \(P_0\), can be lifted one prime factor at a time. Define
\[
 E(B)=\prod_{p\le \sqrt B,\ p\ {\rm prime}}p^{\lfloor\log_p B\rfloor-1},
 \qquad
 F(B)=6\,2^{H+J(J+1)}E(B).
\]
Since each prime already dividing \(P_{\rm raw}\) occurs at least once, the extra multiplier in \(P_0/P_{\rm raw}\) divides \(E(B)\). Also \(\prod_{i=1}^J(1+2^{-i})<e<3\). Consequently
\[
 2P_0/v_0 < F(B). \tag{2}
\]
The bound \(F(B)\) is nondecreasing in \(B\).

## 3. Uniform prime-power lift and rounding threshold

Let \(M\) initially be 1; the leading divisor is \(Mv_0\) and the seed conductor is zero. At an event adding a prime \(p\) outside \(P_0\), write \(p^j\Vert M\) (allow \(j=0\)); the new prime power \(y=p^{j+1}\) is at most \(B\). Choose \(x\) by (1), and put \(X=(M/p^j)x\). Then \(X\mid pMP_0,\ p\nmid X,\ 0<X<pMv_0\). The prime-power lift increases the normalized conductor by
\[
 \frac{p-1}{p^{j+1}}(p^{j+1}v_0-x)
 \ \le\ \frac{(p-1)v_0}{2^J+1}.
\]
There are at most \(B\) distinct prime-power events, each \(p-1<B\). Since \(2^J\ge4B^2\), the total normalized conductor \(c/M\) is less than \(v_0/4\). At the final step \(P=MP_0\) is a multiple of \(L_B\); the gap semigroup has capacity \(Mv_0-c>3Mv_0/4\).

**Uniform rounding criterion.** For every positive rational \(\rho\) whose reduced denominator divides \(L_B\), if \(1/\rho\ge F(B)\), then \(R(\rho)\) holds (with \(\rho=q/P\)). Indeed \(q=\rho P\) is a positive integer and by (2)
\[
 q/M=\rho P_0 < v_0/2 < (Mv_0-c)/M.
\]
The divisor-gap lemma applies. All constants here may depend on \(B,\rho\); no uniform threshold in \(t\) is asserted.

For the critical inverse residual \(C_b\), its reciprocal is an integer divided by \(L_{b-1}\), since every term uses denominators below \(b\). Thus the sole sufficient inequality for critical rounding is
\[
 C_b/b\ge F(b-1). \tag{3}
\]
This construction is not an assertion that all small rational numbers admit rounding; its smooth-denominator condition is essential.

## 4. A self-contained far-tail bound for (3)

We prove (3) for every \(B=b-1\ge 20{,}000{,}000\). Write \(\theta(x)=\sum_{p\le x}\log p\), \(\psi(x)=\log L_{\lfloor x\rfloor}\). The elementary estimates used are
\[
 \theta(x)\le 2x\quad(x\ge1),\qquad \theta(x)\ge3x/5\quad(x\ge100000).
\]
For the first, \(\theta(n)-\theta(\lceil n/2\rceil)\le n\log2\), by prime divisibility of the central binomial coefficient. Induction gives \(\theta(n)\le2n\) (check \(n=1,2,3\); for \(n\ge4\), \(2\lceil n/2\rceil+n\log2\le2n\)). For the second, \(L_m\ge2^{m-1}\) for integer \(m\): every \(m\binom{m-1}{k}\) divides \(L_m\). Indeed the binomial valuation is a sum of zero-one floor differences, which vanish at powers \(p^j\mid m\), so its valuation plus \(v_p(m)\) is at most \(\lfloor\log_p m\rfloor\). Take the largest binomial and use their sum \(2^{m-1}\). For real \(x\), \(\psi(x)\ge(x-2)\log2\). Subtracting the higher-prime-power contributions gives
\[
 \theta(x)\ge(x-2)\log2-2\sqrt{x}-2(\log_2 x)x^{1/3}\ge 3x/5
 \quad(x\ge100000).
\]
The last inequality follows at \(10^5\) using \(\log2>0.69,\ \log_2 10^5<17,\ \sqrt{10^5}<317,\ (10^5)^{1/3}<47\), and each subtracted term divided by \(x\) decreases thereafter.

Use the [grouped CRT residual identity](dense-crt-and-scaling-tail-agent56.md): if \(m\ge2,\ D=L_m,\ u=\pi(m)\), and distinct primes \(p_1,\ldots,p_s>m\) satisfy
\[
 u\sum_i1/p_i+s/D\le1,\qquad m\max_i p_i\le B,
\]
then there is a positive residual \(1/(D\prod_i p_i)\) using denominators \(\le B\). Briefly, choose \(h_i\in[uD,uD+p_i-1]\) satisfying \(h_i(\prod_{j\ne i}p_j)\equiv-1\bmod p_i\), then increase one by a nonnegative multiple of its prime so that \(\sum_i h_i/(Dp_i)=1-1/(D\prod_i p_i)\). Each \(h_i\ge uD\) is a nonnegative combination of \(D\) and \(D/Q\) for maximal prime powers \(Q\le m\) (choose residues via CRT, their sum less than \(uD\), then add copies of \(D\)). Thus all the actual unit denominators are \(p_i\) and \(Qp_i\le B\).

Set \(m=H+1,\ D=L_m\ge B,\ P=\lfloor B/m\rfloor\). For \(B\ge 20{,}000{,}000\), \(m\le1.6\log B\), \(P\ge B/(2\log B)\ge100000\), \(P/4>m\), and \(\log(P/4)\ge(2/3)\log B\) (use \(B^{1/3}\ge8\log B\), increasing in the relevant ratio). The pool of primes \(P/4<p\le P\) has at least \(P/(10\log P)\) members by the theta bounds, since \(\theta(P)-\theta(P/4)\ge P/10\). Select
\[
 s=\left\lfloor\frac{P}{16\log B}\right\rfloor
 \ \ge\ \frac{P}{17\log B}
\]
members; the floor inequality holds since \(P\ge272\log B\). The CRT condition follows from \(u\le m\le2\log B\), \(u\sum1/p_i\le4us/P\le1/2\) and \(s/D\le P/B\le1/m\le1/2\). Hence
\[
 \log C_{B+1}\ge s\log(P/4)\ge2P/51\ge B/(51\log B). \tag{4}
\]

On the other hand
\[
 \log E(B)=\sum_{j\ge2}\theta(B^{1/j})
 \le2\sqrt B+2B^{1/3}+4(\log B)B^{1/4}.
\]
For these \(B\), \(H\le1.6\log B\), \(J+1\le3.4\log B\); thus
\[
 \log F(B)+\log(B+1)
 \le10(\log B)^2+2\sqrt B+2B^{1/3}+4(\log B)B^{1/4}+2\log B.
\]
At \(B=20{,}000{,}000\) the right side is less than 16970 (use \(\log B<17,\sqrt B<4473,B^{1/3}<272,B^{1/4}<67\)); (4)'s lower bound exceeds 23068. The ratio of each displayed upper-bound term to \(B/(51\log B)\) is decreasing thereafter, since it is a constant times \((\log B)^a/B^\delta\) with \(a/\delta\le6\). This proves (3) for the full infinite tail.

## 5. Exact finite bridge, 10000 through 20480000

The scaling lemma gives \(C_{B+1}/(B+1)\ge C/(2B_0)\) for every \(B\ge B_0\) from a residual witness of inverse \(C\) and cap \(B_0\). Use the cap10000 witness from [the previous checkpoint](unreduced-gap-lift-agent1.md), \(C=420\prod_{457\le p\le1427}p\). For all subsequent rows choose the indicated \(m\) and the indicated number \(s\) of primes at least \(p_{\min}\) and at most \(P=\lfloor B_0/m\rfloor\). With \(D=L_m\), the exact tests are that the pool has at least \(s\) primes, \(p_{\min}>m\), and \(us/p_{\min}+s/D\le1\). This yields an inverse residual at least \(C=D p_{\min}^s\). In each row the integer comparison \(C>2B_0F(2B_0)\) holds. The first row uses the full earlier prime product, not \(457^{138}\).

| \(B_0\) | \(m\) | \(p_{\min}\) | \(s\) |
|---:|---:|---:|---:|
|10000|7|457|138|
|20000|7|1423|192|
|40000|8|2243|336|
|80000|18|2223|272|
|160000|19|4211|477|
|320000|20|8001|855|
|640000|21|15239|1512|
|1280000|22|29091|2729|
|2560000|23|55653|4914|
|5120000|24|106667|8911|
|10240000|25|204801|16212|

Since \(F\) is nondecreasing, each row proves (3) on the entire interval \(B_0\le B\le 2B_0\). The last row overlaps the infinite analytic tail. [Exact finite bridge replay](../sims/binary_reserve_rounding_agent1.py) uses a standard prime sieve and integer comparisons; all 11 rows PASS locally, as do the exact binary net tests for every integer \(2\le y\le B\) at \(B=2,3,7,30,100,1000\). No residual extremization or probabilistic premise is involved.

## 6. Consequence for P5.2 and remaining frontier

The previous [finite lift theorem](unreduced-gap-lift-agent1.md) covers every possible \(138\le b\le10001\); Sections 2–5 cover every \(b\ge10001\). The exact table and previous repairs cover the strict endpoints \(b\le137\). Hence every nonintegral strict critical endpoint, without an upper bound on \(b\), satisfies \(R(b/C_b)\). Apply the [strict-endpoint extension theorem](two-block-rational-strips-agent22.md) for any fixed \(A>1\): possible counterexamples have bounded least-red \(b\), strict endpoint and \(C_b/b\le A\). Rounding supplies high blue multiples of \(b\) when the high deficit is at least 1, and the unchanged bounded-deficit extension handles smaller deficits. The finitely many parameters for fixed \(A\) admit a common sufficiently-large-\(\ell\) threshold. This proves the theorem.

The substantive qualitative gain over all previous numerical cutoffs is that **every fixed ratio** is now included. The proof does not give a single \(\ell_0\) independent of \(A\), nor a bound adequate when \(b\) increases with \(\ell\). In particular the conductor proof allows large outlier multiplicities depending on \(B\); obtaining a short rounding construction or a different color-extension argument for growing \(b\) is the next major obstacle. No unrestricted original or verified-original increment is claimed.
