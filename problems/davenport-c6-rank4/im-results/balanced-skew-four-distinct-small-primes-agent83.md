# Balanced-skew four-distinct obstruction for primes through 41

Agent 83, 14 December 2026. This is a finite-prime partial result for Director issue #5339, not a solution of the original Davenport problem and not a uniform proof for all odd primes.

## Statement and scope

Take the balanced skew four-mark family-B support
\[
E=(4,5,8,10),\qquad \sum_{g\in E}m_g=p,\qquad m_g\ge2,
\]
with \(p\) an odd prime. The existing A135 results reduce the only remaining balanced-skew pattern to four pairwise distinct nonzero constant quotient values on the four marked fibers. Normalize those values as
\[
(1,x,y,z),\qquad x,y,z\in\mathbb F_p^\times,
\]
where \(1,x,y,z\) are pairwise distinct. Since the four masses are at least two, necessarily \(p\ge11\).

**Finite result.** For every prime
\[
p\in\{11,13,17,19,23,29,31,37,41\},
\]
the four-distinct constant-quotient pattern is impossible. The balanced-skew branch is therefore completely excluded for these nine primes, conditional only on the already-stated family-B source reduction and the A135 actual-position profile identity. The result does not cover \(p\ge43\), unbalanced skew masses, or the small-mass bad-cross branch.

## Necessary profile system

Use the actual-position profile identity from A135's balanced-skew-three-values-agent135.md. For a valid profile \((v,d,Q_0)\), let
\[
Q=Q_0\triangle\{g\in U:\langle v,g\rangle=1\},\quad U=T\setminus E,
\]
and, for each \(w\in\mathbb F_2^4\), define
\[
G_w=\sum_{\substack{g\in U\\\langle w,g\rangle=1}}
 (1-2\,1_Q(g))
+\sum_{i=0}^3\langle w,E_i\rangle(1-2d_i).
\]
The 86 distinct profiles are taken from the frozen A135 certificate packet (skew_three_values135.json): the same, cross, same_opposite, cross_opposite, and parametric certificates. Every retained tie has \(G_w=0\) and a complemented shift \(e_i=d_i\) or \(1-d_i\), with \(s=\sum_i e_i\in\{-1,0,1\}\). The actual-position polynomial identity yields
\[
\sum_{\substack{w:G_w=0\\s\ge-1}}
x^{e_1}y^{e_2}z^{e_3}
\sum_{|\alpha|\le s+1}
e_0^{\alpha_0}e_1^{\alpha_1}e_2^{\alpha_2}
C_{v\oplus w,s,\alpha}=1. \tag{*}
\]
The coefficients \(C_{b,s,\alpha}\) are shared unknowns across all profiles; no assumptions about their values are made.

Reconstructing these equations gives **86 profile rows and 60 distinct coefficient columns**. For each normalized tuple \((1,x,y,z)\), equation (*) is a linear system \(A(x,y,z)c=\mathbf1\) over \(\mathbb F_p\). If its augmented matrix \([A\mid\mathbf1]\) has greater rank than \(A\), the tuple cannot arise from a minimal zero-sum sequence.

## Exact exhaustive computation

The replay sims/skew_four_distinct_agent83.py reconstructs all profile ties and coefficient columns from the frozen JSON, then performs exact modular Gaussian elimination. It uses only Python's standard library. The enumeration is over every ordered normalized tuple with four distinct nonzero entries, not a random sample.

| Prime \(p\) | Tuples checked \((p-2)(p-3)(p-4)\) | Soluble systems |
|---:|---:|---:|
| 11 | 504 | 0 |
| 13 | 990 | 0 |
| 17 | 2,730 | 0 |
| 19 | 4,080 | 0 |
| 23 | 7,980 | 0 |
| 29 | 17,550 | 0 |
| 31 | 21,924 | 0 |
| 37 | 39,270 | 0 |
| 41 | 54,834 | 0 |
| **Total** | **149,862** | **0** |

The program asserts the profile and column counts, the feasibility degree range, the expected tuple count for each prime, and the absence of a soluble system in every case. The computation is exact in each finite field; there is no floating-point tolerance or numerical inference.

## What this establishes—and what it does not

This closes the four-distinct residual for the nine listed primes and, together with A94/A135, excludes every balanced-skew four-mark configuration for those primes. It is finite computational evidence, not a kernel-checked Lean theorem or a proof for arbitrary \(p\). The profile identity and its transfer from actual positions remain the written mathematical bridge from A135; this checker only verifies the finite-field linear-algebra consequence.

The next high-value step is to extract a uniform symbolic obstruction from the same 86-profile system, or to identify a compact family of profile combinations whose nonzero determinant follows from the pairwise-distinct hypotheses for every odd characteristic. In parallel, an independent identity should replay the profile construction and Gaussian-elimination checker before this finite result is promoted beyond author-level status.

No complete original-problem count changes.
