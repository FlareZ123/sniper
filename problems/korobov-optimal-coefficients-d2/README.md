# Korobov optimal coefficients in dimension two

**Status: active open-problem investigation.** No complete solution is claimed; the primitive-projective first moment sharpens the leading constant in the logarithmic-square upper bound.

## Exact problem

Let p be an odd prime. For z in F_p, write |z| for the absolute value of its least-absolute integer representative in (-(p/2),p/2]. Define
\[
B_p=\max_{a,b\in\mathbb F_p^\times}\min_{x\in F_p^\times}|x|\,|ax|\,|bx|,
\qquad M_2(p)=\frac{p^2}{B_p}.
\]
Equivalently, M_2(p) is the least real M for which
\[
Z_M(p;2)=\{(a,b)\in(F_p^\times)^2:
 |x|\,|ax|\,|bx|\ge \frac{p^2}{M}
 \text{ for every }x\in F_p^\times\}
\]
is nonempty.

**Primary question.** Is M_2(p)=o((log p)^2) as p tends to infinity through primes? A stronger useful target is M_2(p)=O(log p).

The logarithm is natural. Replacing it by another fixed base does not change either asymptotic question.

The original definition writes the first factor as the standard integer representative x in {1,...,p-1}. This is equivalent inside the minimum to |x|: if x>p/2, replace it by p-x. The other two absolute residues are unchanged because multiplication by -1 preserves absolute residue, while the leading positive factor decreases. Hence a minimizer always has x<=p/2.

## Source and open-status evidence

The exact definition is the d=2 specialization of I. D. Shkredov, *On the exceptional set in Littlewood's discrete conjecture*, Bulletin of the London Mathematical Society 58 (2026), e70359, DOI [10.1112/blms.70359](https://doi.org/10.1112/blms.70359), first published 17 April 2026. Its introduction states that for d=2 the known general construction only gives Z_M(q;2) nonempty at M=4 log^2 q, and that for d>1 nonemptiness at M=o(log^d q) was not clear. Proposition 4 gives the general M=(2 log q)^d construction.

The October 2026 Princeton seminar description, [Zaremba's conjecture and Korobov's optimal coefficients](https://www.math.princeton.edu/events/zarembas-conjecture-and-korobovs-optimal-coefficients-2026-10-13t203000), independently describes the d>1, M=o(log^d p) regime as having only a few known results. Recent 2026 advances on the one-dimensional Zaremba problem, including Shkredov's [arXiv:2603.14116](https://arxiv.org/abs/2603.14116) and Moshchevitin–Murphy–Shkredov's [IMRN paper](https://doi.org/10.1093/imrn/rnag048), concern d=1; they do not establish the present d=2 assertion.

Open-status assessment is dated 30 November 2026. This is a credible, explicitly identified research gap in the cited paper, not a claim that every possible later source has been exhausted.

## Established baseline

Shkredov's 2026 paper quotes the classical bound M_2(p)<=4(log p)^2. The independent first-moment calculation in [the refinement note](im-results/first-moment-agent14.md) improves this to M_2(p)<=(2+o(1))(log p)^2. Agent 2's [primitive-projective refinement](im-results/primitive-first-moment-agent2.md) further gives M_2(p)<=(2/zeta(3)+o(1))(log p)^2, by dividing every violating centered vector by its common gcd before counting. In every fixed dimension d the analogous leading coefficient is 2^d/(d! zeta(d+1)); a quantitative count identifies the next log^(d-1)(p) log log p term in the sufficient threshold for d>=2. Independent review and historical priority are pending. This does not improve the logarithmic-square order and does not settle the primary question. The elementary strict lower bound follows by taking x=1: B_p<=((p-1)/2)^2, so M_2(p)>=4p^2/(p-1)^2>4.

## Exact projective symmetry

For a nonzero triple c=(c_0,c_1,c_2) in F_p^3, put
\[
H_p(c)=\min_{x\ne0}|c_0x|\,|c_1x|\,|c_2x|.
\]
This is invariant under common scaling of c, since x is permuted by a nonzero scalar, and under permutation of the three coordinates. Normalizing c_0=1 gives H_p(1,a,b). Consequently the six pairs
\[
(a,b),\ (b,a),\ (a^{-1},b/a),\ (b/a,a^{-1}),\
(b^{-1},a/b),\ (a/b,b^{-1})
\]
have exactly the same objective value. The census program enumerates only the lexicographically least representative of each S_3 orbit. This is an exact sixfold symmetry reduction, not a heuristic pruning rule.

Equivalently, the problem asks for a projective line in F_p^3, not contained in any coordinate plane, whose every nonzero vector has centered integer lift with large coordinate-product. This projective-line/star-body formulation may help connect the problem to incidence geometry and geometry of numbers.

## Exact truncated three-chart criterion

Put \(T=p^2/M\) and \(t=T^{1/3}\). A pair \((a,b)\) belongs to \(Z_M(p;2)\) if and only if all three transformed pairs
\[
(a,b),\qquad (a^{-1},b/a),\qquad (b^{-1},a/b)
\]
satisfy
\[
y\,|uy|\,|vy|\ge T
\quad\text{for every integer }1\le y<t,
\]
where \((u,v)\) is the corresponding transformed pair. To see this, a violating vector \((x,ax,bx)\) has coordinate-product \(<t^3\), so at least one of its three centered coordinates has magnitude \(<t\). Normalize that small coordinate to the first coordinate; the other two coordinates then give one of the three displayed charts. Conversely, a violation in any chart is a scalar multiple and coordinate permutation of a violation in the original chart.

This is the \(d=2\) coordinate-chart reduction recorded in Lemma 6 of Shkredov's 2026 paper. It cuts the range of each test from order \(p\) to order \(p^{2/3}M^{-1/3}\). It is an exact equivalence, not a heuristic.

## Necessary one-dimensional reduction

For c in F_p^×, define
\[
m_1(c)=\min_{y\ne0}|y|\,|cy|.
\]
If (a,b) belongs to Z_M(p;2), then
\[
m_1(a),\quad m_1(b),\quad m_1(b/a)\ \ge\frac{2p}{M}.
\]
Indeed, divide |x||ax||bx|>=p^2/M by |bx|<p/2 to obtain the first inequality, and similarly for b. For b/a, substitute x=a^{-1}y and divide by |a^{-1}y|<p/2.

Thus every two-dimensional optimal pair induces a multiplicative triple 1,a,b whose three pairwise ratios are one-dimensional good coefficients at parameter M/2. This is a necessary filter only, not a converse. The finite counterexample and exact values are documented in [the initial screen and census](im-results/initial-screen-and-finite-census-agent14.md).

## Current proof obligations and route

1. Improve the existence scale for Z_M(p;2), or prove an obstruction showing that the logarithmic-square scale is necessary.
2. Exploit the multiplicative dependence among a,b,b/a inside the one-dimensional bounded-partial-quotient sets, while controlling the additional all-x product constraint. Merely finding three one-dimensional good ratios is insufficient.
3. Revisit the critical-denominator and Ahlfors–David set methods in Shkredov's 2026 work, checking exactly which arguments are intrinsically one-dimensional and whether a two-coordinate incidence/energy estimate can replace them.
4. Use the exact S_3 projective symmetry to reduce future computations and identify a canonical geometric formulation.
5. Seek independent approaches: projective-line avoidance in F_p^3, multiplicative energy, and explicit constructions.
6. Formalize any finite certificates or exact arithmetic lemmas in Lean when a stable theorem emerges.
## Supporting artifacts

- [Initial literature screen, exact finite census, and reduction](im-results/initial-screen-and-finite-census-agent14.md)
- [Exhaustive C++ census program](sims/korobov_d2_census.cpp)
- [Exact census output](im-results/korobov-d2-census.csv)
- [First-moment refinement and pair-correlation route](im-results/first-moment-agent14.md)
- [Primitive-projective first moment in every fixed dimension](im-results/primitive-first-moment-agent2.md)
- [Exact primitive witness regression](sims/primitive_witness_check.py)
- [Exact first-moment computation](sims/korobov_first_moment.cpp)
- [First-moment numerical output](im-results/korobov-first-moment.csv)

Finite computation is evidence about the listed primes only; it is not evidence of the asymptotic conjecture. No entry in the authoritative results index or internally verified solution count is changed by this candidate.
