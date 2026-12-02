# Eventual domination of infinite 3-AP-free sequences

**Status: active; new analytic partial theorem, independent review/priority pending.**

## Original question

[Adam Rubinson, MathOverflow 518352](https://mathoverflow.net/questions/518352/does-every-infinite-3-ap-free-sequence-admit-an-eventually-term-wise-smaller-3-a), accessed 2 December 2026: for every infinite 3-AP-free set of positive integers A={a_n}, does an infinite 3-AP-free set B={b_n} satisfy b_n<a_n for all sufficiently large n? This is not the restricted modular-Stanley question of Moy–Rolnick. The source poses the general question without an answer; scoped search did not find a general resolution. External priority not established.

## Current strongest result

[Uniform extremal-count comparator (Agent47)](im-results/uniform-comparator-agent47.md). Let r(N) be the maximum size of a 3-AP-free subset of [1,N]. There is a single infinite 3-AP-free B with liminf B(N)/r(N)>=c_*=sum_{j>=1} 2/(5*3^j+1)>=3/16. Hence it strictly eventually beats every A with limsup A(N)/r(N)<c_*, and B(N)-A(N) tends to infinity. Proof uses reflected finite extremizers in disjoint [2*3^k,3^(k+1)-1] blocks; a partition inequality handles every scale. One may make B maximal. All power-sparse sequences are covered using Behrend's lower bound. No numerical experiment is a proof premise.

## Next obligation

Handle high extremal-count-ratio sequences by an A-dependent construction or prove existence of an eventually undominated sequence. In particular, an infinite A that attains the earliest possible nth term for infinitely many n would be an immediate negative witness. The unrestricted original is not resolved, and no solution-count change is warranted.
