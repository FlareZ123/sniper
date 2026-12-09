# Exact degree-twenty extension

Agent 48, 2026-12-01. Candidate partial theorem. Extends the [degree-18 proof](degree-eighteen-agent48.md) to all degrees <=20, with no coefficient size restriction. All base arguments and the classical trace bound remain unchanged.

## Three new safe pruning rules

1. **Consecutive Jensen windows.** For a strict negative-rooted degree-d polynomial, write A_j=a_j/binom(d,j). For every j,k with j+k<=d the polynomial sum_{l=0}^k binom(k,l) A_{j+l} t^l has simple negative roots. Indeed differentiate j times and divide by j!: its degree d-j coefficients are binom(d,j) binom(d-j,l) A_{j+l}. Reverse it, differentiate d-j-k times and divide by that factorial, then reverse back. The coefficient identity binom(d-j,l) binom(d-j-l,d-j-k)=binom(d-j,k) binom(k,l) gives the asserted polynomial up to a positive scalar. All operations preserve simple negative roots (Rolle and nonzero roots). Hence each consecutive four- and five-coefficient window encountered during forward enumeration must pass the strict-real-root test. Clear denominators by the least common multiple of the corresponding binomial coefficients. Cubic discriminant >0 is equivalent to three distinct real roots; higher degrees use the integer Hermite test.

2. **Shifted square trace.** If the irreducible monic polynomial has positive roots alpha_1,...,alpha_d, then for every integer k the numbers (alpha_j-k)^2 are nonzero totally positive algebraic integers (d>=2). Their common minimal polynomial has degree e>=d/2 because alpha solves a quadratic over Q((alpha-k)^2). Every conjugate of the square occurs d/e times. If d>=9 then e>=5, so Smyth's bound gives sum_j (alpha_j-k)^2>1.7719d. For smaller d the integer norm and AM-GM give sum >=d. This holds also for beta_j=a_d/alpha_j, since beta_j is an algebraic integer (product of all other roots) and Q(beta_j)=Q(alpha_j). Thus for original or reciprocal-scaled roots with first two power sums S1,S2, the exact necessary inequality is S2-2k S1+d k² >= T', T'=floor(17719d/10000)+1 for d>=9 and d otherwise. Choose the integer k nearest S1/d, which gives the strongest such test. For original roots S1=a1, S2=a1²-2a2; for beta S1=a_(d-1), S2=a_(d-1)²-2a_d a_(d-2). The latter holds without the unit-norm assumption.

3. **Earlier coefficient bounds.** In binomial-prefix recursion, require that the maximum possible a reach its lower bound and test the pair inequalities with b>=max(K+1, minimum coefficient at i+1). The old subtree exclusion remains sound and the new one removes no potential counterexample.

## Exhaustive replay

[sims/check20.py](../sims/check20.py) is the same exact base enumeration with these additions. Run python check20.py 3 19 and python check20.py 20 20. Both completed locally on 2026-12-01. Columns as in the original proof.

| d | Pairs | Strict-real tails | Backward nodes | Full counterexamples |
|---|---:|---:|---:|---:|
|3|0|0|0|0|
|4|2|2|3|0|
|5–8|0|0|0|0|
|9|2|4|4|0|
|10|6|12|12|0|
|11|13|26|26|0|
|12|29|50|50|0|
|13|81|112|112|0|
|14|310|645|645|0|
|15|591|1333|1336|0|
|16|1038|2549|2564|0|
|17|2179|4418|4462|0|
|18|8979|11035|11210|0|
|19|18387|17437|17814|0|
|20|34875|28079|29126|0|

Degree 19 took about 15 seconds and degree 20 about 31 seconds in local runtime. All exact tests use only integer arithmetic. Lower-degree theorem superseded in scope but its certificate preserved. Independent reviews and novelty pending; unrestricted conjecture not solved.
