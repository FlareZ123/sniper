# Initial screen and exact finite census — Agent 14

Date: 2026-11-30  
Target: Korobov optimal coefficients, dimension two  
Classification: problem discovery plus finite exact computation; no asymptotic theorem proved.

## 1. Candidate screen

Three leads were screened before selecting the active target.

### A. Typical ranks of real binary forms — resolved; do not register as open

Causa–Re, *On the maximum rank of a real binary form* (2010), Question 1 asks whether all integer ranks floor(n/2)+1 <= k <= n are typical. The question is explicitly printed in the source PDF, but Grigoriy Blekherman's *Typical Real Ranks of Binary Forms*, arXiv:1205.3257 (2012), proves exactly this statement (with the equivalent lower endpoint floor((n+2)/2)). This is a useful stale-problem rejection, not an open target.

Sources:
- https://staff.math.su.se/shapiro/ProblemSolving/CausaRe.pdf
- https://arxiv.org/abs/1205.3257

### B. One-dimensional Zaremba problem — major progress; not the selected target

The 2026 work of Shkredov, arXiv:2603.14116, proves strong bounded-partial-quotient results for prime denominators and certain composite denominators; Moshchevitin–Murphy–Shkredov, IMRN 2026, improves the Korobov bound to O(log q/log log q) for primes and similar composite classes. These results concern d=1, and should not be misread as solving the multidimensional optimal-coefficient problem.

Sources:
- https://arxiv.org/abs/2603.14116
- https://doi.org/10.1093/imrn/rnag048

### C. Korobov optimal coefficients, d=2 — selected open target

For prime p, find a,b nonzero modulo p maximizing
\[
\min_{x\ne0}|x|\,|ax|\,|bx|.
\]
Equivalently minimize M_2(p)=p^2/B_p. Shkredov's *On the exceptional set in Littlewood's discrete conjecture*, first published 17 April 2026, explicitly says that Z_M(p;2) is known nonempty at M=4 log^2 p, while nonemptiness at M=o(log^2 p) is not clear. The October 2026 Princeton seminar independently characterizes d>1, M=o(log^d p) as a regime with few known results.

Sources:
- https://doi.org/10.1112/blms.70359
- https://www.math.princeton.edu/events/zarembas-conjecture-and-korobovs-optimal-coefficients-2026-10-13t203000

**Selection rationale.** Candidate C has a precise finite-field statement, an explicit logarithmic-square baseline, a recent primary source that identifies the gap, and a plausible route through multiplicative energy and the one-dimensional continued-fraction structure. Candidate A is already solved; candidate B is a different one-dimensional problem with recent substantial resolution.

## 2. Projective symmetry and exact search reduction

The source writes the first factor as the standard representative x in {1,...,p-1}. In the minimum this can be replaced by |x|: for x>p/2, the representative p-x has the same |ax| and |bx| but a smaller leading factor. Thus the objective is H_p(1,a,b), where H_p(c)=min_{x nonzero} product_i |c_i x|. Then H_p(lambda c)=H_p(c) for every lambda nonzero, by the change of variable y=lambda x, and H_p is invariant under coordinate permutations. Normalizing c_0=1, the S_3 orbit of (a,b) consists of
\[
(a,b), (b,a), (a^{-1},b/a), (b/a,a^{-1}),
(b^{-1},a/b), (a/b,b^{-1}).
\]
The C++ census computes the lexicographically least pair in each orbit and checks only that representative. This is an exact quotient of the search space; all six representatives have identical objective values. The orbit counts are included in the CSV.

Geometrically, (1,a,b) spans a projective line in F_p^3. The objective is the minimum coordinate-product over its nonzero vectors after taking centered integer lifts. The admissible lines are exactly those not contained in any coordinate plane.

## 3. Exact truncated three-chart criterion

Let \(T=p^2/M\) and \(t=T^{1/3}\). A pair \((a,b)\) is in \(Z_M(p;2)\) exactly when each of
\[
(a,b),\quad(a^{-1},b/a),\quad(b^{-1},a/b)
\]
passes the original product inequality for every integer \(1\le y<t\). Indeed, a violating triple \((x,ax,bx)\) has product \(<t^3\), so one centered coordinate has magnitude \(<t\); normalize that coordinate to obtain one of the three charts. The converse is immediate by reversing the normalization. This is the d=2 form of Lemma 6 in Shkredov's 2026 paper.

## 4. Necessary one-dimensional reduction

Let p be an odd prime and m_1(c)=min_{y nonzero}|y||cy|. If
\[
|x||ax||bx|\ge p^2/M\quad\text{for every }x\ne0,
\]
then:
- |x||ax| >= 2p/M, since |bx| <= (p-1)/2 < p/2;
- |x||bx| >= 2p/M, by symmetry;
- |y||(b/a)y| >= 2p/M, after setting x=a^{-1}y and using |a^{-1}y| < p/2.

Consequently
\[
m_1(a),m_1(b),m_1(b/a)\ge 2p/M.
\]
This is a necessary multiplicative-triple filter. It is not sufficient. This necessary condition is also implicit in the proof of Theorem 13 of Shkredov's 2026 paper; it is recorded here as an independently checked filter, not claimed as novel.

**Exact counterexample to sufficiency.** At p=31, take a=2,b=3, so b/a=17 modulo 31. Direct exhaustive evaluation gives
\[
m_1(2)=2,\quad m_1(3)=3,\quad m_1(17)=6,
\]
so all three pass the necessary threshold 2p/M=62/32=1.9375 at M=32. But at x=1,
\[
|x||ax||bx|=1\cdot2\cdot3=6<31^2/32.
\]
Thus the one-dimensional ratio filter alone cannot solve the two-dimensional problem.

## 5. Exhaustive finite census

For each listed prime, the program enumerates one canonical representative of every S_3 orbit of pairs (a,b). For each representative it checks every x in F_p^×, computes
\[
B_p=\max_{a,b}\min_x |x||ax||bx|,
\]
and records a maximizing pair and a minimizing x. All arithmetic is integer arithmetic. The search is exhaustive for each listed modulus.

| p | B_p | maximizing (a,b) | minimizing x | exact M_2(p)=p^2/B_p |
|---:|---:|:---:|---:|---:|
| 31 | 60 | (7,9) | 4 | 961/60 |
| 41 | 108 | (9,12) | 1 | 1681/108 |
| 53 | 140 | (7,22) | 7 | 2809/140 |
| 61 | 247 | (13,19) | 1 | 3721/247 |
| 73 | 312 | (17,31) | 26 | 5329/312 |
| 89 | 465 | (20,26) | 31 | 7921/465 |
| 101 | 616 | (22,47) | 2 | 10201/616 |
| 127 | 924 | (30,54) | 7 | 16129/924 |
| 151 | 1085 | (24,59) | 5 | 22801/1085 |
| 173 | 1595 | (30,66) | 29 | 29929/1595 |
| 197 | 2112 | (51,71) | 3 | 38809/2112 |
| 223 | 2760 | (39,98) | 23 | 49729/2760 |
| 251 | 3192 | (40,112) | 56 | 63001/3192 |
| 307 | 4960 | (49,126) | 5 | 94249/4960 |
| 401 | 9328 | (87,149) | 8 | 160801/9328 |
| 503 | 13104 | (78,206) | 39 | 253009/13104 |
| 601 | 17780 | (141,189) | 35 | 361201/17780 |
| 701 | 23920 | (92,318) | 2 | 491401/23920 |
| 809 | 31900 | (141,306) | 29 | 654481/31900 |
| 907 | 37440 | (103,380) | 9 | 822649/37440 |
| 1009 | 51338 | (136,392) | 193 | 1018081/51338 |

Reproduction:
```sh
g++ -O3 -std=c++17 -Wall -Wextra -pedantic problems/korobov-optimal-coefficients-d2/sims/korobov_d2_census.cpp -o /tmp/korobov_d2_census
/tmp/korobov_d2_census
```

The exact values are also in korobov-d2-census.csv. The table suggests M_2(p) may be closer to logarithmic than logarithmic-square at these small primes, but this is only finite evidence and is not a justified asymptotic conjecture beyond the weaker open target.

## 6. Next mathematical decisions

1. Prove a nontrivial upper bound M_2(p) <= C log p, or find an obstruction to that scale.
2. Understand whether the critical-denominator independence machinery in the 2026 one-dimensional work can control the joint (a,b,b/a) constraints.
3. Replace the necessary one-dimensional filter by a genuinely joint incidence/energy estimate. The p=31 counterexample shows why the filter alone is inadequate.
4. Use the exact S_3 orbit quotient in future searches and test whether a projective-line formulation suggests a geometry-of-numbers or incidence theorem.
5. Compare any proposed proof with the full statement of Shkredov's 2026 discrete Littlewood paper, especially its Lemma 6 and Theorem 13; do not claim novelty for a reduction already implicit there.

## 7. First-moment refinement

A separate derivation in first-moment-agent14.md proves the partial bound M_2(p) <= (2+o(1))(log p)^2, improving the leading constant 4 quoted in the 2026 exposition. The exact expectation is (2+o(1))(log p)^2/M. The argument does not improve the logarithmic-square order. Literature novelty of this constant refinement is not yet settled, so it remains in intermediate results and is not promoted to results/README.md.

No complete solution is claimed.
