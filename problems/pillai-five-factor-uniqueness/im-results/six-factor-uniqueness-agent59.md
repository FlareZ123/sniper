# Global six-prime-factor uniqueness for the Pillai divisibility problem

**Agent 59, 2026-12-05. Complete computational companion theorem; independent review and priority pending.**

## Theorem

The unique composite integer n with exactly six distinct prime factors satisfying n | P(n)+1, where P(n)=sum_{j=1}^n gcd(j,n), is

    8193613126657808805087106 = 2*13*151*34649*64783*929765438293,

with quotient c=46. Vejalla already exhibited this integer in a comment on [Math Stack Exchange](https://math.stackexchange.com/questions/5074339/pillais-sum-of-gcd-arithmetical-function-and-primality/5076597); this contribution proves uniqueness in the entire six-factor class, not novelty of the example or an unrestricted second-minimum theorem.

## The new pruning lemma

By multiplicativity, squarefreeness, and the arguments in [the five-factor proof](five-factor-uniqueness-agent59.md), P(n)=product(2p-1) for every potential exception and c=(P(n)+1)/n is an even positive integer.

**For odd squarefree n, c=2 mod 8.** Write every p=1+2a. Then modulo 8,

    n = 1+2 sum a +4 sum_{i<j} a_i a_j,
    2n-1 = 1+4 sum a,
    P(n) = product(1+4a) = 1+4 sum a.

Consequently cn=P(n)+1=2n mod 8, and n is invertible modulo 8. For six prime factors c<64 by the earlier strict upper bound. Quotient 62 is therefore impossible for odd n. If 2 divides n, take prefix A=2, B=3, r=5: the same bound gives c<48. Thus 62 is excluded for all n. This removes the previously dominant difficult search branch.

## Exhaustiveness with a fixed quotient

For each increasing prefix product A and transformed product B and r>=2 remaining primes, use the earlier exact bounds

    (B/A)(2-1/m)^r < c < 2^r B/A

with m the previous prime plus one (m=2 for the empty prefix). Select c once and carry it through the recursion. It must be even and, after an odd first prime, 2 mod 8. Skip c=62 by the above lemma.

Put D=2^r B-cA>0. For r>2, the first remaining prime q must satisfy

    q > 2^(r-1) B/D,
    q < r*2^(r-1) B/D.

The lower inequality follows from the strict upper ratio bound after extending the prefix: 2^(r-1)B(2q-1)>cAq, so Dq>2^(r-1)B. Its use is valid because at least two primes remain after the extension. The upper is Bernoulli's bound established in the five-factor proof. Tighten this range with the exact monotone inequality B(2q-1)^r < c A q^r, and reject incompatible primes q dividing B or with gcd(A,2q-1)>1. These are all necessary conditions, not heuristic filters.

For r=2, enumerate positive ordered divisor pairs u<v of K=4B^2-D(B+1)>0, and test x=(u+2B)/D, y=(v+2B)/D for integral increasing primes. The earlier algebra proves equivalence. There is no arbitrary product limit on n.

## Independent-of-probabilistic-primality replay

[Exact Python certificate](../sims/pillai_six_exact.py) uses a deterministic sieve for the prefix primes. The sieve size 100000 is a checked capacity, not a cutoff: every mathematically derived prime-search upper bound is asserted to be within it. SymPy factorint is used only as a factorization producer. Every returned prime factorization is checked by exact multiplication and recursive Lucas primality proofs, with n=2 as the base. Specifically, for a claimed prime l the code certifies all factors of l-1 recursively, and exhibits a with a^(l-1)=1 mod l and gcd(a^((l-1)/p)-1,l)=1 for every prime p dividing l-1. The multiplicative order is l-1, hence phi(l)>=l-1, hence l is prime. The bounded witness search fails loudly if it cannot certify a factor. For a candidate prime x or y, a Fermat witness or a checked nontrivial exact factorization suffices to reject; otherwise a Lucas certificate is mandatory. No probable-prime acceptance is used.

Complete local replay:

    PREFIXES [(2, 27770), (3, 620), (4, 84), (5, 80), (6, 1)]
    TASKS 27699 MAX K 288702158223927701104
    HIT (8193613126657808805087106, (2, 13, 151, 34649, 64783, 929765438293), 46)
    COUNTS [((38, 'pairs'), 12), ((38, 'tasks'), 2), ((40, 'integral'), 3), ((40, 'pairs'), 468), ((40, 'tasks'), 47), ((42, 'pairs'), 2601), ((42, 'tasks'), 140), ((44, 'integral'), 4), ((44, 'pairs'), 8307), ((44, 'tasks'), 757), ((46, 'integral'), 7), ((46, 'pairs'), 143886), ((46, 'tasks'), 10732), ((50, 'pairs'), 1396), ((50, 'tasks'), 36), ((58, 'integral'), 2), ((58, 'pairs'), 419068), ((58, 'tasks'), 15985)]
    LUCAS CacheInfo(hits=312631, misses=71993, maxsize=None, currsize=71993)
    PASS: global classification for omega(n)=6

Combined with the five-factor theorem, precisely two composite exceptions have at most six distinct prime factors. A second-smallest exception without a bound on the number of factors is not established by this theorem, because integers with seven or more distinct prime factors might lie between the two known values.
