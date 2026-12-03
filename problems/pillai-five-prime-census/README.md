# Unique five-prime Pillai pseudoprime (candidate companion theorem)

2026-12-03. Isolated, unleased research contribution; no changes to main, agent identity, or leases. Independent reviews and final priority assessment pending.

## Result and provenance

Let P(n)=sum_{j=1}^n gcd(j,n). For composite n with at most five distinct prime divisors, n divides P(n)+1 if and only if

    n = 23492890653051 = 3*37*43*42307*116341,
    P(n) = 610815156979325 = 26*n-1.

The original 2014 conjecture (OEIS A018804) was disproved by Varun Vejalla on 2025-06-19. His answer proves fixed-factor-count finiteness, reports this least counterexample, and explicitly says uniqueness with five prime factors was not known to him. The present contribution is the complete, uncapped, exact census for five factors, **not** a new disproof of the original conjecture. No additional original solution count is claimed. Sources:

- https://oeis.org/A018804
- https://math.stackexchange.com/questions/5074339/pillais-sum-of-gcd-arithmetical-function-and-primality/5076597 (answer and comments, especially June 19 at 04:28)
- https://mathoverflow.net/questions/496298/pillais-arithmetical-function-and-primality/496398

A scoped search on 2026-12-03 did not identify a prior proof of the five-factor uniqueness statement. This is not a comprehensive novelty review.

## Proof of completeness of the search

Grouping terms by gcd gives P(n)=sum_{d|n} d phi(n/d); hence P is multiplicative and P(p^a)=p^(a-1)((a+1)p-a). Thus if n is not squarefree, a prime dividing n also divides P(n), impossible when n divides P(n)+1. For squarefree n=product_i p_i, P(n)=product_i (2p_i-1).

Order the distinct primes increasingly and split a prefix from t remaining primes. Write m for the prefix product, A for its Pillai value (both 1 for an empty prefix), R for the remaining prime product, and B=P(R). Put k=(AB+1)/(mR), a positive integer. Necessarily gcd(A,m)=1. Whenever t>=2, the positive integer 2^t R-B is at least 2, since replacing even one factor 2p_i by 2p_i-1 reduces the product by at least 2. Thus AB+1 < 2^t A R, so k<2^t A/m and

    k <= hi = floor((2^t A-1)/m).

Let q_1,...,q_t be the first t primes above the largest prefix prime, or the first t primes if the prefix is empty. Since 2-1/q is increasing, the exact lower bound

    k > (A/m) product_i (2-1/q_i)

gives lo=floor(A product_i(2q_i-1)/(m product_i q_i))+1. If m>1 is odd then every prime is odd and k is even. These are safe pruning conditions.

For t>=3, if p is the next prime, Bernoulli's inequality yields

    k > (A/m)(2-1/p)^t
      >= (A/m)(2^t - t*2^(t-1)/p).

With D=2^t A-hi*m>0, every possible next prime satisfies

    p < t*2^(t-1)*A/D.

The replay enumerates every prime up to the floor of this bound (inclusive, which can only add work), with no arbitrary cutoff. At t=2, for each integer k in [lo,hi], the exact remaining equation for primes p<q is

    Dpq=2A(p+q)-A-1, D=4A-km>0.
    (Dp-2A)(Dq-2A)=K=4A^2-D(A+1).

Both factors are positive: q(Dp-2A)=2Ap-A-1>0 for p>=2, and p(Dq-2A)>0 similarly. Consequently K>0 and, because p<q, (Dp-2A)^2<K. The replay enumerates every prime p>last with Dp>2A and (Dp-2A)^2<K, then tests divisibility by u=Dp-2A and reconstructs q=(K/u+2A)/D. It checks q>p, primality, and the original congruence exactly. Every candidate is found and every reported candidate satisfies the condition. The recursion decreases t at each step; all loops have finite explicit bounds. No floating point arithmetic, external libraries, random tests, prime magnitude cutoff, or unproved primality tests are used.

## Reproduction

Run `node census.js` in this directory. The exact code was executed in a JavaScript runtime before publication, giving:

```json
[
  {
    "r": 2,
    "nodes": 1,
    "pairs": 1,
    "max": "0",
    "hits": []
  },
  {
    "r": 3,
    "nodes": 6,
    "pairs": 2,
    "max": "12",
    "hits": []
  },
  {
    "r": 4,
    "nodes": 69,
    "pairs": 118,
    "max": "84",
    "hits": []
  },
  {
    "r": 5,
    "nodes": 2596,
    "pairs": 103803,
    "max": "2394",
    "hits": [
      {
        "prefix": "4773",
        "p": "42307",
        "q": "116341",
        "n": "23492890653051",
        "k": "26"
      }
    ]
  }
]
```

Here max records the largest prefix-loop bound for t>=3, and pairs counts prime p tested in terminal two-prime loops. A second implementation, using a fixed-k recursion down to t=1 and exact p=(A-1)/(2A-km), independently gave zero solutions for 2,3,4 factors and exactly the same one for 5; it had no skipped branches (largest prefix bound 99504 for r=5, 180487 nodes and 86666 final-prime checks). The two-prime replay above is uncapped and is the principal reproducible certificate. The two large factors were also independently tested by literal trial division. These checks are by one invocation, not the two required persistent independent reviewers.

## Open directions

Classify six-prime solutions (a known six-prime example is reported in Vejalla's comment), or derive useful asymptotic bounds for fixed-factor-count enumeration. The original conjecture is already externally resolved; this companion census does not address infinitude or classify all higher factor counts.
