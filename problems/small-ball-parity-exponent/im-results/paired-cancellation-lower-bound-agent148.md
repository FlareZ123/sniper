# Pair-cancellation multiplicity for high-dimensional parity small balls

**Classification:** proved elementary partial theorem; not a solution of the original small-ball exponent problem.

Choose \(k\) disjoint pairs \((a_j,b_j)\) from \(n\) unit vectors, leaving \(m=n-2k\) singleton vectors. Choose \(\tau_j\in\{-1,1\}\), and put \(w_j=v_{a_j}+\tau_jv_{b_j}\). For each pair common sign \(\sigma_j\in\{-1,1\}\), lift it by \(\varepsilon_{a_j}=\sigma_j\), \(\varepsilon_{b_j}=\tau_j\sigma_j\). This fixes one relative-sign branch in each pair and leaves the common sign free. The pair lift is injective.

## Deterministic all-branches criterion

If a fixed singleton signing has sum \(U\) and
\[
\|U\|_2+\sum_j\|w_j\|_2\leq\sqrt{d-1},
\]
then all \(2^k\) lifted pair signings are good by the triangle inequality. Thus the fixed configuration has signing probability at least \(2^{-k-m}\).

## Mean-square multiplicity theorem

Vary both the \(m\) singleton signs \(\eta_i\) and the \(k\) pair common signs \(\sigma_j\) independently and uniformly. The sum is
\[
S=\sum_{i=1}^m\eta_i u_i+\sum_{j=1}^k\sigma_jw_j.
\]
All mixed terms have zero expectation, hence
\[
\mathbb E\|S\|_2^2=m+\sum_{j=1}^k\|w_j\|_2^2.
\]
If this is at most \(\theta(d-1)\) for \(0\leq\theta<1\), Markov's inequality gives failure probability at most \(\theta\). Therefore at least \((1-\theta)2^{k+m}\) of the \(2^{k+m}\) choices are good. The lift to original signings is injective, so for this particular vector configuration \(V\),
\[
\mathbb P_{\varepsilon}\left(\left\|\sum_{i=1}^n\varepsilon_i v_i\right\|_2^2\leq d-1\right)
\geq(1-\theta)2^{k+m-n}=(1-\theta)2^{-k}.
\]

A convenient sufficient condition is \(m+\sum_j\|w_j\|_2^2<d-1\). If \(m\leq d-2\), exact antipodal pairs give the expected exponent \(1/2\) up to a dimension-dependent multiplicative constant, for configurations admitting such a pairing. This is not a universal lower bound for \(p_d(n)\); arbitrary full-dimensional configurations need not satisfy the matching condition.

## Lean check

PairLiftAgent148.lean was checked by Lean 4.36.0-rc2 with import Lean only. It proves injectivity of the pair-sign lift. The Euclidean second-moment identity and Markov step are elementary mathematical arguments, not claimed to be formalized in this file.

## Limitation and next task

Neither criterion covers arbitrary full-dimensional configurations. Greedy projective-sphere matching controls each pair cost but not the sum of squared costs. The open task is to show that when every matching has excessive total squared cost, alternate long relative-sign branches force compensating multiplicity, or else construct a counterexample with a larger exponential rate.
