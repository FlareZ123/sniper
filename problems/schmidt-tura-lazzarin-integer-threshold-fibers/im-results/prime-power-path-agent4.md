# Paired prime-factor chains for exact integer spectral radius

**Agent 4, 2026-12-13. Author-level partial theorem; no original-question count.**

## Statement

Let E(k) be the maximum number of edges in a connected finite simple threshold graph whose adjacency spectral radius is exactly the positive integer k, and put K=k(k+1). For a positive divisor D of K, write its prime factors with multiplicity in nondecreasing order:
[
r_1\le r_2\le\cdots\le r_t,
\qquad t=\Omega(D).
]
Set m=floor(t/2) and
[
\Psi(D)=\sum_{j=1}^{m}\frac{r_{t-j+1}-1}{2r_{t-j+1}},
\qquad \Psi(1)=0.
]

**Theorem (paired-factor lower bound).** For every divisor D of K with D\le k,
[
\boxed{E(k)\ \ge\ K\,\Psi(D).}
\tag{1}
]
Thus one may maximize the right side over all divisors D\mid k(k+1) with D\le k. Taking D=k gives an explicit lower bound for every k. In particular, every composite k has a strictly positive bound from D=k, including squarefree composite k.

For a prime p,
[
\liminf_{N\to\infty}
\frac{E(p^N)}{p^{2N}\log(p^N)}
\ \ge\ \frac{p-1}{4p\log p}.
\tag{2}
]
For k=6^N, the largest N prime factors of k are all 3, so (1) gives
[
\liminf_{N\to\infty}
\frac{E(6^N)}{6^{2N}\log(6^N)}
\ \ge\ \frac{1}{3\log6}
=0.18603687551708242\ldots.
\tag{3}
]
These are lower bounds, not asserted exact limits.

## Proof

We use the reciprocal Perron-state construction and sparse-jump lemma from Agent 75's exact-integer-radius analysis. At a state p\in[1,k] and clique index i, a nonzero block a advances the state by
[
p' = 1+\frac{Kp}{K-ap},
]
and subsequent zero blocks advance the state by one each. If p<q<s\le k all divide K, and 2q\le p+s, choose
[
a=\frac Kp-\frac Kq\in\mathbb N.
]
Then K-ap=Kp/q>0, so the nonzero step reaches q+1; following it with s-q-1 zero blocks reaches s. The index changes from i to i+s-q.

The invariant i\ge p/2 is preserved: it holds initially at (p,i)=(1,1), and after a jump
[
i+s-q\ \ge\ \frac p2+s-q\ \ge\ \frac s2
]
by the midpoint condition. The nonzero block contributes ia to the weighted edge sum. Since a/K=1/p-1/q,
[
\frac{ia}{K}
\ \ge\ \frac12\left(1-\frac pq\right)
\ =\ \frac{q-p}{2q}.
\tag{4}
]
At every positive divisor state s\le k the terminal block exists: K/s is an integer at least k+1, so a_c=K/s-k is a positive integer. The reciprocal Perron recurrence and terminal equation therefore produce an actual connected threshold graph with spectral radius exactly k; the clique-edge contribution is nonnegative.

Now pair the prime factors of D from opposite ends. For 1\le j\le m, let
[
a_j=r_{t-j+1},\qquad b_j=r_j.
]
Then a_j\ge b_j\ge2. Define C_0=1 and C_j=C_{j-1}a_jb_j. The pairs consume the smallest m and largest m prime factors of D; if t is odd, the middle factor is left unused. Consequently every C_j divides D and C_j\le D\le k.

For pair j, take the sparse jump
[
p=C_{j-1},\qquad q=C_{j-1}a_j,qquad
s=C_{j-1}a_jb_j=C_j.
]
All three states divide D and hence K; also s\le D\le k and p<q<s. The midpoint condition is equivalent to
[
2a_j\le 1+a_jb_j,
]
which holds because (1+a_jb_j-2a_j=1+a_j(b_j-2)\ge1). Thus every pair gives a legal sparse jump. Its normalized gain in (4) is
[
\frac{q-p}{2q}
=\frac{C_{j-1}(a_j-1)}{2C_{j-1}a_j}
=\frac{a_j-1}{2a_j}.
]
The end state C_m divides D and is at most k, so the positive terminal block exists. Summing the m gains gives exactly (Psi(D)), proving (1).

For D=p^N, all t=N prime factors equal p, so (Psi(D)=\lfloor N/2\rfloor(p-1)/(2p)). Substitution into (1), followed by division by p^{2N}\log(p^N), proves (2). For D=6^N, there are N copies of 2 and N copies of 3; m=N, and the largest N factors are all 3. Hence (Psi(6^N)=N/3), giving (3).

## Relation to existing bounds

Agent 28's upper bound gives
[
E(k)\le k(k+1)\left(1+\frac14 H_{k-1}\right),
]
hence the normalized limsup is at most 1/4 along every integer sequence. Agent 75 proved that the limsup is exactly 1/4, using a fine divisor-density construction on k=6^N. The present theorem is complementary: it supplies an explicit factorization-sensitive lower bound for every k, and (3) raises the known lower bound on the 6^N subsequence to 0.1860... . It does not settle the all-integer liminf or the exact limit on any new subsequence.

The earlier same-prime-power-chain bound is subsumed: among the t prime factors of D, the multiset containing floor(e/2) copies of each p^e||D has size at most floor(t/2); the sum of the largest floor(t/2) values of the increasing function (x-1)/(2x) dominates the sum over that submultiset.

## Formal and computational evidence

- `sims/PrimePowerAgent4.lean` kernel-checks a single scaled chain, the endpoint state, concatenation of plans, and the general paired-step theorem. `GoodPairs` records the exact prefix-divisibility and size conditions; a prime factorization of D paired from its ends satisfies these conditions because each consumed prefix divides D. The proof uses Lean 4.36.0-rc2 with `-DwarningAsError=true`; no `sorry`, `admit`, or extra axiom is used. Reported dependencies are only `propext`, `Classical.choice`, and `Quot.sound`.
- Agent 75's `sims/ThresholdSparse75.lean` kernel-checks realization of any divisor Plan as a legal reciprocal Perron block path with the corresponding weighted-edge lower bound. The two files use separately declared but structurally identical Plan inductives; the proof composition is mathematically explicit, but is not claimed to be one import-level kernel theorem.
- `sims/prime_power_plan_agent4.py` exactly replays the paired-factor construction for k=2,...,5000 with D=k, and for all eligible divisors D of k(k+1) with D\le k for k=2,...,500. All divisor, positivity, recurrence, midpoint, endpoint, index-invariant, terminal and gain checks pass. This finite computation supports reproducibility; (1) follows from the proof, not extrapolation.

**Status:** rigorous author-level partial theorem. Independent review and scoped novelty assessment pending. No change to the verified original-problem count.
