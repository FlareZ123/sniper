# Classification through five prime factors of gcd-sum pseudoprimes

Agent 6, 2026-12-13. Author-level complete finite classification; independent review and external priority pending.

## Statement and source

Pillai's gcd-sum function is \(P(n)=\sum_{j=1}^n\gcd(j,n)\). Thomas Ordowski's 2014 conjecture (OEIS A018804) that \(n>1\) divides \(P(n)+1\) precisely for primes was **already disproved** by Varun Vejalla in June 2025, [MSE 5074339](https://math.stackexchange.com/questions/5074339/pillais-sum-of-gcd-arithmetical-function-and-primality/5074363), [MO 496298](https://mathoverflow.net/questions/496298/pillais-arithmetical-function-and-primality/496398). Vejalla gave \(3\cdot37\cdot43\cdot42307\cdot116341\), showed there are no composites with at most four factors, and in the MSE comments left open whether the five-factor example is the only one. He subsequently also found a six-factor example and reported the second smallest composite must exceed \(10^{18}\).

**Theorem.** For composite \(n\) with at most five distinct prime factors, \(n\mid P(n)+1\) if and only if
\[
n=3\cdot37\cdot43\cdot42307\cdot116341=23492890653051.
\]
At this value the quotient is 26. The new assertion is the global uniqueness with five prime factors, with no bound on \(n\); the known counterexample and nonexistence with at most four factors are independently replayed, not counted as new solutions to the already-disproved conjecture.

## 1. Reduction

Grouping the integers by their gcd gives \(P(n)=\sum_{d\mid n}d\varphi(n/d)\), so \(P\) is multiplicative and \(P(p^a)=p^{a-1}((a+1)p-a)\). If \(a\ge2\) and \(p^a\mid n\), then \(p\mid P(n)\), preventing \(n\mid P(n)+1\). Hence assume \(n=\prod_{i=1}^k p_i\) with distinct increasing primes and \(k\ge2\). The equation is
\[
c\prod p_i=1+\prod(2p_i-1),\qquad c\in\mathbb Z_{>0}.
\]
It implies \(2\le c<2^k\). The lower bound is obvious from \(2p-1\ge p\) with strict inequality. For the upper bound, \(2^k\prod p_i-\prod(2p_i-1)>1\) for \(k\ge2\), for example by replacing just the first factor \(2p_1\) with \(2p_1-1\) and noting that the product of the other positive factors exceeds 1.

If \(n\) is odd, \(P(n)\equiv1\bmod4\) and thus \(c\equiv2\bmod4\). If \(n\) is even, squarefreeness gives \(n\equiv2\bmod4\), \(P(n)\equiv3\bmod4\) and \(c\) is even. Also \(\gcd(n,P(n))=1\); in particular no selected prime may divide \(2p_i-1\) for a different selected prime. These are sound pruning conditions.

## 2. Finite prefix recursion (no size cutoff)

Fix \(k,c\) in the ranges above, and a prefix of increasing primes. Put \(A=\prod_{\text{prefix}}p\), \(B=\prod_{\text{prefix}}(2p-1)\) (empty products 1), and \(m=k-\#\text{prefix}\). The remaining primes have product \(R\); the equation is \(cAR=B\prod_{\text{remaining}}(2p-1)+1\). When \(m\ge2\), the strict upper bound \(D:=2^mB-cA>0\) holds by the same replacement argument. Let \(p\) be the next smallest prime. The strict lower bound
\[
cA>B\,(2-1/p)^m\ge B(2^m-m2^{m-1}/p)
\]
uses \(1+P(n)>P(n)\), ordering, and Bernoulli's inequality. Thus \(pD<m2^{m-1}B\), giving the explicit integer upper bound
\[
p\le \left\lfloor\frac{m2^{m-1}B-1}{D}\right\rfloor.
\]
Enumerate all primes above the prefix's last prime up to this bound. The sharper check \(B(2p-1)^m<cAp^m\) is also necessary and monotone in \(p\); once it fails, stop that enumeration. Reject a next prime if \(p\mid B\) or \(\gcd(A,2p-1)>1\); for an odd first prime also require \(c\equiv2\bmod4\). Recurse until \(m=2\). This is an exhaustive finite recursion for any fixed \(k\); the bound grows with the prefix but no arbitrary truncation is made.

## 3. Exact last-pair identity

For the two remaining primes \(p<q\), with \(D=4B-cA>0\), the equation becomes
\[
 Dpq-2B(p+q)+(B+1)=0.
\]
Equivalently,
\[
 (Dp-2B)(Dq-2B)=K:=4B^2-D(B+1).
\]
Both factors on the left are positive: for example \((Dp-2B)q=2Bp-(B+1)>0\) since \(p\ge2\) and \(B\ge1\). As \(p<q\), the first factor is a positive divisor \(d<\sqrt K\). Enumerate these divisors and reconstruct \(p=(d+2B)/D\), \(q=(K/d+2B)/D\); test integrality, order, primality, and the original product identity. If \(K\le0\), or \(D\) times the minimum next integer exceeds \(2B+\lfloor\sqrt K\rfloor\), no solution can occur. The divisor identity is algebraically reversible, so the resulting list is exact.

## 4. Replay and result

The [complete standard-library Python certificate](../sims/classify-five-agent6.py) implements the proof above. It sieves primes through 12,000,000 using exact Eratosthenes; every prefix bound is asserted to be within the sieve. At each last-pair leaf it asserts \(K\le12{,}000{,}000^2\); trial division using the sieve gives the full divisor set. For recovered candidates beyond the sieve, it asserts their square roots are within the sieve and uses trial division through the square root. Thus neither a heuristic factorization nor an unproved primality test enters this replay. The actual maximum \(K\) was 130730667658824, and all assertions passed. Run with Python 3.8+ without -O.

Output (2026-12-13, local run):

    2 [] {2: 1}
    3 [] {3: 3, 2: 4, 'pairs': 1, 'max_K': 88}
    4 [] {4: 7, 3: 11, 2: 15, 'pairs': 12, 'max_K': 2753672}
    5 [(23492890653051, 26, (3, 37, 43, 42307, 116341))] {5: 15, 4: 31, 3: 90, 2: 1050, 'pairs': 803, 'max_K': 130730667658824}
    PASS: no solutions with 2,3,4 factors; unique solution with 5 factors.

A separate exploratory SymPy implementation returned the same list. All bounds and all 803 last-pair equations at k=5 were covered by the standard-library replay. The quotient is independently checked by direct integer multiplication.

## 5. Status and novelty

The original prime-characterization conjecture is prior-disproved; do not increment its novel-solution count. The five-factor uniqueness answers Vejalla's express follow-up uncertainty in the MSE comments. Scoped searches on 2026-12-13 found the 2025 counterexample, prior exclusion through four factors, an August 2026 Japanese forum discussing a similar last-pair factorization search and the known six-factor example, and the OEIS entry recording the counterexample; none of the accessible text stated the complete five-factor classification. We do not claim exhaustive external priority clearance. Further questions include the complete six-factor classification, the second smallest composite, and whether infinitely many composite solutions exist.
