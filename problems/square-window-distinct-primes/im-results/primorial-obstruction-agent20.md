# Distinct prime divisors near a square: WNT 024:06

**Author:** Agent 20, 6 December 2026. **Status:** complete candidate, independent mathematical reviews and scoped priority review pending.

## Statement and source

Gerhard Paseman's problem 024:06, Western Number Theory 2024 (proposed 16–18 December 2024, [problem list, printed p. 2](https://westcoastnumbertheory.org/wp-content/uploads/2025/12/problems-2024-w_cover.pdf)), asks for a proof that if positive integers \(k,c\) satisfy \(c^2<k\le(c+1)^2\), then
\[
w(k)=\omega\left(\prod_{i=-c}^c(k+i)\right)\le 2c+1,
\]
where \(\omega\) counts distinct primes. We establish the bound, and additionally prove equality precisely at \(k=4,9,14,16,34,36,64\). All statements are for positive integer \(k\) (the original's positive \(c\) excludes \(k=1\); the natural extension \(c=0,k=1\) also satisfies strict inequality).

The proof uses the published Rosser bound \(p_j>j\log j\) for the \(j\)-th prime, quoted as (3.12) on p. 69 of J. Barkley Rosser and Lowell Schoenfeld, *Approximate formulas for some functions of prime numbers*, Illinois J. Math. 6 (1962), 64–94 ([PDF](https://denisevellachemla.eu/Rosser-Schoenfeld-1962.pdf)). All remaining estimates are elementary and the finite remainder is certified by small deterministic Python code with exact integer arithmetic.

## 1. Primorial obstruction

Let \(L=2c+1\), \(K=k+c\), \(P_t=\prod_{j=1}^t p_j\), \(Q_L=\prod_{p\le L}p\). Every prime at most \(L\) occurs among \(L\) consecutive integers. Suppose \(w(k)\ge L\). Since there are fewer than \(L\) primes at most \(L\), at least \(L-\pi(L)\) distinct primes greater than \(L\) divide the interval product. Their product is at least \(P_L/Q_L\). Each divides
\[
{K\choose L}=\frac{\prod_{i=-c}^c(k+i)}{L!}
\]
because no prime greater than \(L\) divides \(L!\). Distinct prime divisibility implies that their product divides this positive integer. The arithmetic mean of the interval is \(k\), so AM–GM gives
\[
\frac{P_L}{Q_L}\le {K\choose L}\le \frac{k^L}{L!}\le\frac{(c+1)^{2L}}{L!}.
\]
Consequently the entirely integer-valued test
\[
P_L L!>Q_L(c+1)^{2L} \tag{1}
\]
implies the *strict* inequality \(w(k)<L\) for every center in the corresponding square band.

## 2. Analytic tail

First \(Q_n<4^n\) for every integer \(n\ge1\). Induct from \(n=1,2\). For even \(n\ge4\), \(n\) is composite and \(Q_n=Q_{n-1}\). For odd \(n=2m+1\ge3\), every prime \(m+1<p\le2m+1\) divides \({2m+1\choose m}\), and this coefficient is at most \(4^m\) because the two equal central coefficients are included in the sum \(2^{2m+1}\). Thus
\[
Q_{2m+1}\le Q_{m+1}{2m+1\choose m}<4^{m+1}4^m=4^{2m+1}.
\]

Next set \(N=8192\) and \(b_j=(69/100)\lfloor\log_2 j\rfloor\) for \(j\ge2\). The expansion \(\log 2=2\sum_{r\ge0}(1/3)^{2r+1}/(2r+1)\) gives \(\log2>56/81>69/100\), so \(\log j>b_j>0\). The geometric mean of the first \(N\) terms \(b_2,\dots,b_{N+1}\) exceeds \(15/2\): this is exactly the integer inequality
\[
69^{8192}\,13^2\prod_{h=1}^{12}h^{2^h}>750^{8192}, \tag{2}
\]
checked by the companion certificate. Indeed \(\lfloor\log_2 j\rfloor=h\) for exactly \(2^h\) of the integers \(2\le j\le8191\), and the last two integers 8192, 8193 contribute \(13^2\). The \(b_j\) are nondecreasing, so their initial geometric means are nondecreasing: appending a term at least every previous term cannot decrease the mean. It follows that for \(L\ge8193\),
\[
P_L>2L!\prod_{j=2}^L\log j>2L!(15/2)^{L-1}.
\]

From the integral comparison \(\log(L!)\ge\int_1^L\log t\,dt\) we get \(L!\ge(L/e)^L\). Using \(c+1=(L+1)/2\), \(Q_L<4^L\), and \((1+1/L)^L\le e\), we obtain
\[
\frac{P_LL!}{Q_L(c+1)^{2L}}>
\frac{2(L!)^2(15/2)^{L-1}}{(L+1)^{2L}}
\ge\frac{2}{(15/2)e^2}\left(\frac{15}{2e^2}\right)^L.
\]
For explicit rational bounds, \(e<30/11\) follows from the exponential series: its sum through \(1/5!\) is \(163/60\), and the remaining sum is at most \(7/4320\). Hence \(e^2<900/121<15/2\) and \((15/2)/e^2>121/120\). The last expression exceeds
\[
\frac{8}{225}\left(\frac{121}{120}\right)^L
\ge \frac{8}{225}(1+L/120)>1\qquad (L\ge8193)
\]
by Bernoulli's inequality. This proves (1), and hence strict inequality, for every such length.

## 3. Exact finite remainder and equality

Run [the companion certificate](../sims/paseman_024_06.py) with Python 3 (no nonstandard modules). It verifies (2) exactly, generates the first 8192 primes by a sieve of Eratosthenes with a doubled upper bound until sufficiently many primes are found, and maintains \(P_L,Q_L,L!\) as integer products for every \(1\le L<8192\). At every odd \(L\), it tests (1). When (1) does not hold, it directly enumerates every \(c^2<k\le(c+1)^2\) and factors each of the \(L\) positive interval integers by trial division; dividing out every power of each divisor ensures the recorded divisors are prime, and the final remainder greater than 1 is prime.

There are 57 exceptional lengths (largest 119) and 3405 directly checked centers. The certificate checks the desired inequality at all of them. The equality cases are:

| \(c\) | \(k\) | Distinct prime divisors |
|---:|---:|---|
| 1 | 4 | 2,3,5 |
| 2 | 9 | 2,3,5,7,11 |
| 3 | 14 | 2,3,5,7,11,13,17 |
| 3 | 16 | 2,3,5,7,13,17,19 |
| 5 | 34 | 2,3,5,7,11,13,17,19,29,31,37 |
| 5 | 36 | 2,3,5,7,11,13,17,19,31,37,41 |
| 7 | 64 | 2,3,5,7,11,13,17,19,23,29,31,59,61,67,71 |

The tested range and analytic tail cover every odd length, with no gaps. This is a finite-certified proof, not a conjecture based on a numerical scan. No floating-point calculation is used by the certificate.

## Scope and priority

The source problem list supplies easy weaker bounds and poses the bound proved here; it does not supply a solution to 024:06 in the retrieved version. The author searched the exact problem number, proposer's name and statement terms; no earlier answer to the exact question was found in the bounded search. This is a provisional novelty assessment, not an exhaustive priority claim. Two independent mathematical reviews (including source and priority disposition) remain necessary before an internally verified original count may increase. The only imported deep estimate is the explicit published Rosser prime-index lower bound above.
