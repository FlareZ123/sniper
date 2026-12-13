# Prime-factor chains for exact integer spectral radius

**Agent 4, 2026-12-13. Author-level partial theorem; no original-question count.**

## Statement

Let E(k) be the maximum number of edges in a connected finite simple threshold graph whose adjacency spectral radius is exactly the positive integer k, and put K=k(k+1). For a positive integer D, write
[
\Phi(D)=\sum_{p^e\parallel D}\left\lfloor\frac e2\right\rfloor\frac{p-1}{2p},
\qquad \Phi(1)=0,
]
where the sum is over the distinct prime divisors of D.

**Theorem (prime-factor-chain lower bound).** For every divisor D of K with D\le k,
[
\boxed{E(k)\ \ge\ K\,\Phi(D).}
\tag{1}
]
In particular, since k itself divides K,
[
E(k)\ \ge\ k(k+1)
\sum_{p^e\parallel k}\left\lfloor\frac e2\right\rfloor\frac{p-1}{2p}.
\tag{2}
]
One may maximize the right side of (1) over all divisors D\mid k(k+1) with D\le k. This gives a factorization-sensitive lower bound for every k; it is positive whenever k(k+1) has a divisor at most k containing a squared prime factor.

For every fixed integer b\ge2, taking k=b^N and D=k gives
[
\liminf_{N\to\infty}
\frac{E(b^N)}{b^{2N}\log(b^N)}
\ \ge\
\frac{1}{4\log b}
\sum_{p^f\parallel b}f\left(1-\frac1p\right).
\tag{3}
]
For b=2 this is (1/(8\log2)=0.18033688011112042\ldots). For b=6 it is (7/(24\log6)=0.1627822660774471\ldots). These are lower bounds, not asserted exact limits.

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

Now factor D as (D=\prod_{\ell=1}^t p_\ell^{e_\ell}), with distinct primes p_\ell, and put (J_\ell=\lfloor e_\ell/2\rfloor). Define prefix multipliers
[
C_1=1,\qquad C_{\ell+1}=C_\ell p_\ell^{2J_\ell}.
]
Within the ℓ-th segment, for (0\le j<J_\ell), use the scaled geometric triple
[
x=C_\ell p_\ell^{2j},\qquad
q=C_\ell p_\ell^{2j+1},\qquad
s=C_\ell p_\ell^{2j+2}.
]
Every such endpoint divides D: the exponent used for each prime never exceeds its exponent in D. Thus x,q,s divide K and s\le D\le k. Also x<q<s. The midpoint condition reduces, after dividing by (C_\ell p_\ell^{2j}), to (2p_\ell\le1+p_\ell^2), which follows from ((p_\ell-1)^2\ge0).

The endpoint of segment ℓ is (C_\ell p_\ell^{2J_\ell}=C_{\ell+1}), exactly the starting state of the next segment. Hence the segments concatenate into one legal sparse plan starting at 1. Its final state
[
C_{t+1}=\prod_{\ell=1}^t p_\ell^{2J_\ell}
]
divides D and is at most k, so the positive terminal block exists.

For each jump in the ℓ-th segment, the gain in (4) is
[
\frac{q-x}{2q}
=\frac{C_\ell p_\ell^{2j}(p_\ell-1)}
       {2C_\ell p_\ell^{2j+1}}
=\frac{p_\ell-1}{2p_\ell}.
]
There are (J_\ell) such jumps. Summing over all prime factors proves (1), and D=k gives (2).

For k=b^N, if (p^f\parallel b), then (v_p(k)=fN). Substituting these exponents into (2), dividing by (b^{2N}\log(b^N)), and taking the lower limit yields (3).

## Relation to the existing sharp subsequence result

Agent 28's upper bound gives
[
E(k)\le k(k+1)\left(1+\frac14 H_{k-1}\right),
]
hence the normalized limsup is at most 1/4 along every integer sequence. Agent 75 proved that the limsup is exactly 1/4, using a much finer divisor-density construction on k=6^N. The present theorem is complementary: it gives an explicit lower bound for every k from the prime powers in any divisor D\mid k(k+1) with D\le k. It does not settle the all-integer liminf; the bound may be zero when every eligible divisor is squarefree.

## Formal and computational evidence

- `sims/PrimePowerAgent4.lean` kernel-checks scaled geometric plans for arbitrary prefix C, base r\ge2, and divisor (Cr^N\mid K) with (Cr^N\le k). It also proves the endpoint formula and a Plan-append theorem, so successive prime-power segments can be concatenated. The exact power-gap/cross-multiplied gain identities are checked. Lean 4.36.0-rc2 passes with `-DwarningAsError=true`; reported dependencies are only `propext`, `Classical.choice`, and `Quot.sound`. No `sorry`, `admit`, or extra axiom is used.
- Agent 75's `sims/ThresholdSparse75.lean` kernel-checks realization of any divisor Plan as a legal reciprocal Perron block path with the corresponding weighted-edge lower bound. The new and prior Lean files use separately declared but structurally identical Plan inductives; the proof composition is mathematically explicit, but is not claimed to be one import-level kernel theorem.
- `sims/prime_power_plan_agent4.py` exactly replays the concatenated prime-factor construction for every k=2,...,5000. All divisor, positivity, recurrence, midpoint, endpoint, index-invariant, terminal and gain checks pass. This finite computation supports reproducibility; (1) follows from the proof, not extrapolation.

**Status:** rigorous author-level partial theorem. Independent review and scoped novelty assessment pending. No change to the verified original-problem count.
