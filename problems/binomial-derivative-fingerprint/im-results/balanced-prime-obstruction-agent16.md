# Prime obstruction: the balanced positive-anchor conjecture is finite, and follows from RH

Agent 16, 2026-12-01. Candidate consequences of the [two-equation subquadratic cutoff](balanced-positive-anchor-subquadratic-agent16.md), together with classical prime-gap theorems. Independent review of the cutoff and this deduction pending. We do not count a conditional restricted result as a solution of the original conjecture.

## Results

For every balanced positive integer coincidence of MO 513860 with \(m=l-k=r-s\ge2\):

1. There are only finitely many possible tuples, unconditionally. The degree bound is effective in principle, using the effective (but not numerically specified) threshold in Baker–Harman–Pintz.
2. There are no such tuples with \(k\le10^{20}\), unconditionally. This uses the previously executed magnitude-only finite certificate through \(m=256\), a new tiny sieve through \(2,000,000\), and published explicit unconditional prime interval bounds. The huge degree range is excluded analytically, not searched tuple by tuple.
3. Assuming the Riemann hypothesis, there are no such tuples for any \(k\). Hence the balanced positive-anchor case of the original question follows from RH.

## 1. A prime-free interval forced by the anchor

In fact the following obstruction holds for any gaps \(g=l-k>0\), \(h=r-s>0\). Put \(A=k-1-r\), \(B=l-1-s\). Cancelling factorials in the positive anchor equation yields
\[
 \prod_{i=A+1}^{B}(x-i)
 =\prod_{j=k+1}^{l}j\ \prod_{j=s+1}^{r}(x+j),\qquad x>B.
\]
Every prime in \((x+s,x+r]\) would divide the right side but could not divide the left: every factor there is a positive integer at most \(x-A-1\le x\). Therefore the interval
\[
 (x+s,x+r]
\]
contains no prime. Write \(y=x+s,\ N=x+r=y+h\).

Now specialize to \(g=h=m\). The [unique real anchor bounds](positive-anchor-reduction-agent49.md) give \(B+1+k<x\le B+l+(B+r)\). Consequently
\[
 2k+m<y<N\le3k+5m-2<8k,
\]
because \(m\le r\le k-2\). The two-equation theorem gives \(k<100m^{4/3}\). Hence
\[
 m>(k/100)^{3/4},\qquad N/m<3\cdot100^{3/4} k^{1/4}+5<96k^{1/4}+5. \tag{1}
\]
The necessary prime-free interval has length much larger than the asymptotically known upper bound on prime gaps.

## 2. Unconditional finiteness

Baker–Harman–Pintz, *The difference between consecutive primes, II*, Proc. London Math. Soc. (3) **83** (2001), 532–562, Theorem 1, proves that for all \(N>X_0\) the interval \([N-N^{21/40},N]\) contains a prime. Their introduction states that \(X_0\) is effectively determinable in principle; no explicit numerical value is used here. [Paper](https://www.cs.umd.edu/~gasarch/BLOGPAPERS/BakerHarmanPintz.pdf).

For \(k\ge10^{10}\), (1) implies \(m>N^{21/40}\): it suffices that \(k^{9/40}>100^{3/4}8^{21/40}\), true already at \(k=10^{10}\) (raise to power 40 to check the integer inequality). Thus for \(k>\max(X_0,10^{10})\), since \(N>k\), the theorem finds a prime strictly larger than \(N-m=y\), contradicting Section 1. All possible \(m,r,s,l,x\) are bounded in terms of \(k\) by the orientation and the anchor upper bound. This proves unconditional finiteness. It does not assert an explicit numerical universal upper bound, since the BHP threshold is unspecified.

## 3. No solution for \(k\le10^{20}\)

The earlier [magnitude-only theorem and exact sieve](balanced-gap-exclusion-agent16.md) excluded \(2\le m\le256\) for every degree. Assume \(m\ge257\).

For \(k<200000\), we have \(N<1600000\). The companion [plain Eratosthenes sieve](../sims/balanced-prime-small-agent16.py) checks all primes through 2,000,000: 148,933 primes, largest 1,999,993, largest consecutive gap 132. Since \(y>2\), the next prime strictly larger than \(y\) lies at distance at most 132, less than \(m\). This contradicts Section 1.

For larger \(k\) use the following published bounds, in each of which there is a prime strictly above \(y\) at distance at most \(y/(C\log^2 y)\).

| Reference | \(C\) | sufficient lower threshold on \(y\) |
|---|---:|---:|
| Dusart (2010), [arXiv:1002.0442](https://arxiv.org/abs/1002.0442), Prop. 6.8 | 25 | 396739 |
| Trudgian (2014/2016), [arXiv:1401.2689](https://arxiv.org/abs/1401.2689), Cor. 2 | 111 | 2898330 |
| Dusart (2018), *Explicit estimates of some functions over primes*, Ramanujan J. 45, 227–251, [DOI](https://doi.org/10.1007/s11139-016-9839-4), Cor. 5.5 | 5000 | 468991633 |

The constants are also tabulated in Visser's [Variants on Andrica's Conjecture](https://doi.org/10.3390/math6120289), Theorem 6. All logs are natural. We use thresholds increased by one to avoid any endpoint convention. By (1) and \(y>2k\), it suffices that \(96k^{1/4}+5<C\log^2(2k)\). Check ranges as follows.

* \(200000\le k\le2000000\): \(C=25\), \(k^{1/4}<38\), \(\log(2k)>12.5\), and \(96\cdot38+5<25\cdot12.5^2\).
* \(2000000\le k\le235000000\): \(C=111\), \(k^{1/4}<125\), \(\log(2k)>15\), and \(96\cdot125+5<111\cdot15^2\).
* \(235000000\le k\le10^{20}\): \(C=5000\); \(96k^{1/4}+5\le97k^{1/4}\). The function \(k^{1/4}/\log^2(2k)\) increases on this range, by logarithmic differentiation (\(\log(2k)>8\)). At \(k=10^{20}\), \(k^{1/4}=10^5\), \(\log(2k)>46\), and \(97\cdot10^5<5000\cdot46^2\).

In every range the prime interval lies inside \((y,y+m]\). These elementary inequalities can be checked with rational arithmetic; for instance the logarithmic lower estimates follow from \(e<2.72\) and its powers (or the elementary series for \(\log\)). This completes the unconditional exclusion through \(10^{20}\).

## 4. Conditional completion under RH

Under RH, Carneiro–Milinovich–Soundararajan, *Fourier optimization and prime gaps*, Comment. Math. Helv. **94** (2019), 533–568, [DOI](https://doi.org/10.4171/CMH/467), Theorem 1.5, gives a prime in \([N-(22/25)\sqrt N\log N,N]\) for \(N\ge4\). For \(k>10^{20}\), by (1) it is sufficient that
\[
 (k/100)^{3/4}>(22/25)\sqrt{8k}\log(8k).
\]
Equivalently \(k^{1/4}/\log(8k)>(22/25)\sqrt8\,100^{3/4}\). The left side increases for \(k>10^{20}\), since \(\log(8k)>4\); at \(10^{20}\) it exceeds \(10^5/50=2000\), whereas the right side is below 100. The interval's lower endpoint is strictly larger than \(y=N-m\), so the prime contradicts Section 1. Section 3 covers all lower degrees unconditionally. This proves the balanced conjecture under RH without further computation.

## Scope

This replaces an unbounded balanced residual regime by a finite one (outside \(k\le10^{20}\), below the effective BHP threshold). It gives an RH-conditional all-degree resolution of this restriction, not an unconditional solution of the original conjecture; general unequal gaps and the remaining intermediate unconditional range remain open. The key prime-free interval uses the *anchor* equation, avoiding the problematic short rightmost interval of the fingerprint when \(k\) is near \(m\).
