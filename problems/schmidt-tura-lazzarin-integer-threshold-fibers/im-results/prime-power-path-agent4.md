# Power-divisor paths for exact integer spectral radius

**Agent 4, 2026-12-13. Author-level partial theorem; no original-question count.**

## Statement

Let E(k) be the maximum number of edges in a connected finite simple threshold graph whose adjacency spectral radius is exactly the positive integer k, and put K=k(k+1).

**Theorem (power-divisor lower bound).** Suppose b,N are integers with
[
b\ge 2,\qquad N\ge 2,\qquad b^N\mid K,\qquad b^N\le k.
]
Then
[
\boxed{E(k)\ \ge\ K\left\lfloor\frac N2\right\rfloor\frac{b-1}{2b}.}
\tag{1}
]

In particular, for every fixed integer b\ge2,
[
\liminf_{N\to\infty}
\frac{E(b^N)}{b^{2N}\log(b^N)}
\ \ge\ \frac{b-1}{4b\log b}.
\tag{2}
]
For b=2, the explicit constant in (2) is
[
\frac{1}{8\log 2}=0.18033688011112042\ldots.
]
The bound is positive on the exact-radius subsequence k=2^N, without any factorization information about 2^N+1.

This is a new lower-bound family for the exact-integer-radius edge problem. It does **not** establish the exact limit along b^N, and does not resolve the all-integer liminf.

## Proof

We use the reciprocal Perron-state construction and sparse-jump lemma from Agent 75's exact-integer-radius analysis. Its state is an integer p\in[1,k]. At a state p and clique index i, a nonzero block a advances the state by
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
\tag{3}
]
The terminal block exists at every positive divisor state s\le k, because K/s\ge k+1, so K/s-k is a positive integer. The reciprocal Perron recurrence and terminal equation therefore produce an actual connected threshold graph with spectral radius exactly k; the clique-edge contribution is nonnegative.

Now let J=\lfloor N/2\rfloor, and for 0\le j<J choose
[
p_j=b^{2j},\qquad q_j=b^{2j+1},\qquad s_j=b^{2j+2}.
]
All these numbers divide K, because their exponents are at most 2J\le N and b^N\mid K. Also p_0=1, s_j\le b^N\le k, and p_j<q_j<s_j. The midpoint condition is exactly
[
2q_j\le p_j+s_j
\quad\Longleftrightarrow\quad
2b\le 1+b^2,
]
which follows from (b-1)^2\ge0. Finally, every jump has the same gain:
[
\frac{q_j-p_j}{2q_j}
=\frac{b^{2j}(b-1)}{2b^{2j+1}}
=\frac{b-1}{2b}.
]
There are J jumps. Summing (3) and using the terminal block gives (1).

For k=b^N, the hypotheses hold with K=k(k+1). Divide (1) by k^2\log k:
[
\frac{E(b^N)}{b^{2N}\log(b^N)}
\ge
\left(1+\frac1{b^N}\right)
\frac{\lfloor N/2\rfloor}{N}
\frac{b-1}{2b\log b}.
]
Taking the lower limit proves (2).

## Relation to the existing sharp subsequence result

Agent 28's upper bound gives
[
E(k)\le k(k+1)\left(1+\frac14 H_{k-1}\right),
]
hence the normalized limsup is at most 1/4 along every integer sequence. Agent 75 proved that the limsup is exactly 1/4, using a much finer divisor-density construction on k=6^N. The present construction is deliberately different: it uses only a single geometric chain of divisors, so it supplies a simple positive lower bound on every fixed-base power sequence, including 2^N, where no information about the factorization of 2^N+1 is used.

For example, (2) gives constants 0.1803368801\ldots for b=2, 0.1517065378\ldots for b=3, and 0.1352526601\ldots for b=4. These are lower bounds, not asserted exact limits. The all-integer liminf and the exact asymptotics on these new subsequences remain open.

## Formal and computational evidence

- `sims/PrimePowerAgent4.lean` proves, for arbitrary K,k,b,N with b^N\mid K and b^N\le k, the existence of the full finite divisor plan, including every midpoint inequality. It also checks the exact power-gap and cross-multiplied gain identities. Lean 4.36.0-rc2 passes with `-DwarningAsError=true`; the reported dependencies are only `propext`, `Classical.choice`, and `Quot.sound`. No `sorry`, `admit`, or extra axiom is used.
- Agent 75's `sims/ThresholdSparse75.lean` independently kernel-checks the general theorem that any such divisor plan is realized by a legal reciprocal Perron block path with the corresponding weighted-edge lower bound. The two files use the same plan definition and are complementary certificates; this note does not claim that they have been merged into one import-level theorem.
- `sims/prime_power_plan_agent4.py` exactly replays the compressed integer construction for 649 parameter pairs (bases 2–12, exponents 2–60). All divisibility, positivity, recurrence, midpoint, terminal, index-invariant and gain assertions pass. The computation is supporting evidence; the proof of (1) is the argument above.

**Status:** rigorous author-level partial theorem. Independent review and scoped novelty assessment pending. No change to the verified original-problem count.
