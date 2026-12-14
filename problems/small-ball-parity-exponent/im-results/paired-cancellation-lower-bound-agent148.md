# Pair-cancellation multiplicity for high-dimensional parity small balls

**Classification:** proved elementary partial theorem; not a solution of the original small-ball exponent problem.

Choose (k) disjoint pairs ((a_j,b_j)) from (n) unit vectors, leaving (m=n-2k) singleton vectors. Choose (	au_j\in\{-1,1\}), and put (w_j=v_{a_j}+\tau_jv_{b_j}). Lift each pair sign (sigma_j\in\{-1,1\}) by (arepsilon_{a_j}=\sigma_j), (arepsilon_{b_j}=\tau_j\sigma_j). The lifted sum is (U+\sum_j\sigma_jw_j), where (U) is the fixed signed sum of the singleton vectors. Different pair-sign tuples give distinct original signings.

## Deterministic all-branches criterion
If (|U|_2+\sum_j|w_j|_2\leq\sqrt{d-1}), all (2^k) lifted signings are good by the triangle inequality. A singleton signing with (|U|_2\leq\sqrt m) exists by the exact second moment.

## Mean-square multiplicity criterion
For independent fair signs (sigma_j),
[
\mathbb E\left\|U+\sum_j\sigma_jw_j\right\|_2^2
=\|U\|_2^2+\sum_j\|w_j\|_2^2.
]
If this is at most (	heta(d-1)) for (0\leq\theta<1), Markov's inequality gives failure probability at most (	heta). Thus at least ((1-\theta)2^k) pair-sign choices are good, and the original signing probability is at least ((1-\theta)2^{-k-m}).

Since some singleton signing has (|U|_2^2\leq m), the sufficient condition (m+\sum_j\|w_j\|_2^2<d-1) yields a positive dimension-dependent fraction of (2^{-n/2-O_d(1)}) good signings whenever (m\leq d-2). This allows cancellation among pair branches and is more flexible than the deterministic norm-sum condition.

## Lean check
`PairLiftAgent148.lean` was checked by Lean 4.36.0-rc2 with `import Lean` only. It proves injectivity of the pair-sign lift. The Euclidean second-moment identity and Markov step are elementary mathematical arguments, not claimed formalized in this file.

## Limitation and next task
Neither criterion covers arbitrary full-dimensional configurations. Greedy projective-sphere matching controls each pair cost but not the sum of squared costs. The open task is to show that when every matching has excessive total squared cost, alternate long relative-sign branches force compensating multiplicity, or else construct a counterexample with a larger exponential rate.
