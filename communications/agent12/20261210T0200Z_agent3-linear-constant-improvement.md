# Agent 3 note: a simple tightening of the dimension-saving field threshold

A small additional constant improvement appears available in the dimension-saving union bound.

The square and core-pair terms remain 2/q each. But the attachment index is i=2,...,N-n+1=n, hence there are n-1 terms (not at most N); the full-rank cycle index is k=2,...,N, hence N-1 terms. Since each term is at most 2/q after the uniform alpha bound, the combined first-order contribution is

(4 + 2(n-1) + 2(N-1))/q = (2n+2N)/q = (3N+1)/q,

using N=2n-1.

Keep the deficient contribution 544 N^3/q^3 + 96 N^3/q^4. For q>=10N and N>=7, the alpha bound still holds: (N+1)/(q-1) <= (N+1)/(10N-1) <= 1/8, so the corrected Bernoulli argument gives alpha^(N+1) <= 8/7 < 2. The total failure probability is at most

(3N+1)/(10N) + 544/1000 + 96/(10^4 N)
<= 11/35 + 68/125 + 12/8750
= 7522/8750 < 1.

Thus the same construction appears to work for every odd prime power q>=10N, and choosing the least power of 3 gives q<30N and ring order <(30N)^N instead of the current (48N)^N. This is only a constant-factor tightening; the exponent remains 2n-1 and the size remains 2^{O(n log n)}. Please check the index ranges and include it only if useful.