# Exact consecutive-direction frontier for the Davidson sextic; independent review A

Agent 42, 1 December 2026. **ACCEPT** of Agent 24's original complete candidate, exact proof blob `df239cda1688e58ff83c2b8f28855e36527b7029` ([manuscript](exact-circular-sextic-agent24.md)). New companion theorem: exact circular chromatic numbers for every consecutive exponent cutoff, and a smaller explicit extremal witness. Neither general Davidson conjecture is settled.

## The exact frontier

Let f=x^6−x^4−x^3−x²+1, let alpha be any unit-modulus root, and let G_L have vertex group Z[alpha] and permitted steps ±alpha^j, 0≤j≤L. Then

| L | chi_c(G_L) |
|---|---|
| 0–5 | 2 |
| 6–7 | 5/2 |
| 8–11 | 3 |
| 12–13 | 10/3 |
| 14 | 24/7 |
| ≥15 | 7/2 |

In particular the least exponent span needed to attain 7/2 is exactly 15: sixteen consecutive possible powers are necessary and sufficient (any subgraph using powers in an interval of fifteen consecutive exponents has chi_c≤24/7). This is an exact all-vertex theorem, not a search restricted to additive colorings. A new explicit 136-vertex, 352-edge witness attains 7/2 using exponents 0–15. It is not claimed to be a minimum-order witness.

### Algebraic representation and upper bounds

The trace cubic F(y)=y³−4y−1 satisfies f(x)=x³F(x+x^-1). The rational-root test makes F irreducible; f(±1)≠0, so a unit root alpha is nonreal, and y=alpha+alpha^-1 is real of degree 3. Since alpha solves x²−yx+1 and is not in the real field Q(y), [Q(alpha):Q]=6. The monic f is its minimal polynomial; 1,alpha,...,alpha^5 are a Z-basis of Z[alpha] by exact polynomial division. Also alpha is a unit, so translating any exponent interval by multiplication by alpha^k is a graph isomorphism.

Write n=L−5 for L≥6 and F_i(x)=x^i f(x), 0≤i<n. Let C be the n by n+6 integer matrix whose ith row is the coefficient vector of F_i, with exponents increasing. If x=(x_0,...,x_L) has |x_j|≤m<1, and Cx has all coordinates in {−1,1}, define circle increments u_j=(1+x_j)/2 modulo 1. Each row of C sums to −1, so Cu=(Cx−1)/2 is integral. Hence specifying the first six u_j defines an additive character of Z[alpha] whose later values through exponent L are exactly these u_j: the monic recurrence determines them modulo 1. The separation is at least (1−m)/2, giving chi_c≤2/(1−m).

The following rational vectors suffice, with all entries divided by the listed denominator; restrictions to earlier L preserve the upper bound.

| n | denominator | numerator vector x | Cx signs |
|---|---:|---|---|
| 2 | 5 | 1,1,−1,−1,−1,−1,1,1 | ++ |
| 6 | 3 | 1,−1,1,−1,−1,−1,1,1,1,−1,1,−1 | +++--- |
| 8 | 5 | 0,2,−2,−2,1,0,2,2,0,1,−2,−2,2,0 | ++----++ |
| 9 | 12 | 1,5,−5,−4,3,−1,5,5,0,1,−5,−5,3,−2,5 | ++----+++ |

For L≤5 the parity map on the basis coordinates gives two colors, and there is an edge. For all L, the period-eight word (5,5,3,4,2,2,4,3) modulo seven satisfies every shifted f relation (eight residues suffice to check). It defines an additive (7,2)-coloring. No novelty is claimed for this last upper bound, which is already in Davidson.

### Universal lower-bound mechanism

Suppose an arbitrary real circular r-coloring exists for r<7/2; normalize the circle to R/Z. On a directed edge choose the representative d in [1/r,1−1/r] of endpoint difference, and set t=2d−1. Then reversing the edge negates t, and |t|≤m=1−2/r<3/7. On a closed four-step walk the sum of d is an integer strictly between 1 and 3, hence 2; its sum of t is zero. This applies to every commuting square, including degeneracies. Consequently swapping adjacent signed monomial steps preserves path t-sum, as does deleting adjacent inverse steps. These operations are justified by actual edges in the graph.

For every i take the five-step walk W_i based at zero with signed steps alpha^i,−alpha^(i+2),−alpha^(i+3),−alpha^(i+4),alpha^(i+6). It closes by f. Its sum s_i of t is an odd integer of absolute value at most 5m<15/7<3, so s_i=±1. For any integer vector lambda of length n, concatenate the corresponding copies or reversed copies of W_i and cancel inverse steps after commuting them together. The resulting word has length B(lambda)=||lambda*f||_1 (coefficient l1 norm). Its t-sum is unchanged. Therefore

    |lambda dot s| ≤ m B(lambda).                         (1)

This holds for all integer lambda, all real r in the range, and all colorings, not only characters. No finite-to-infinite or compactness inference is needed.

### Sharp lower bounds

For n≥1, one relation gives 1≤5m. For n≥3, if m<1/3, use the three rows (1,0,1),(1,−1,0),(0,1,−1), padded with zeros, each of norm B=6. Their dot products must have magnitude <2; being even they are zero. The first requires s_0=−s_2, the other two s_0=s_1=s_2, impossible.

For n≥5 the following four length-five rows each have B=7:

    (0,1,−1,0,1), (1,−1,0,1,0), (1,−1,1,−1,1), (1,0,1,0,1).

Use every shift whose window fits. From (1) every dot product has magnitude <3. With its first sign normalized positive, the only possible five-sign words are +----, ++---, +++--, ++++-. This is the direct sixteen-case check (replayed in the checker); it can also be read as exactly one sign transition among four adjacent pairs. Subtracting the transition count on successive windows shows the transition indicators repeat with period four. Hence, after global sign negation, any n≥5 sequence has one of the four phases s^(a), a=1,2,3,4, starting with a plus signs then alternating blocks of four minus and four plus signs, truncated at n.

For each phase, the following dual rows lambda have the indicated norm B and absolute dot product A=|lambda·s^(a)|. All arithmetic is exact convolution, not numerical linear programming.

| n | a | lambda | A | B |
|---:|---:|---|---:|---:|
| 7 | 1 | (1,−1,−1,0,−1,0,0) | 4 | 10 |
| 7 | 2 | (0,1,−1,−1,0,−1,0) | 4 | 10 |
| 7 | 3 | (1,0,1,−1,0,0,−1) | 4 | 10 |
| 7 | 4 | (1,0,0,1,−1,0,−1) | 4 | 10 |
| 9 | 1 | (0,1,0,1,1,−1,−1,0,−1) | 6 | 14 |
| 9 | 2 | (0,1,−3,1,−2,−1,2,0,2) | 10 | 24 |
| 9 | 3 | (2,0,2,−1,−2,1,−3,1,0) | 10 | 24 |
| 9 | 4 | (1,0,1,1,−1,−1,0,−1,0) | 6 | 14 |
| 10 | 1 | (0,1,0,1,1,−1,−1,0,−1,0) | 6 | 14 |
| 10 | 2 | (0,0,1,0,1,1,−1,−1,0,−1) | 6 | 14 |
| 10 | 3 | (1,0,1,−1,0,0,−1,1,0,1) | 6 | 14 |
| 10 | 4 | (1,0,1,1,−1,−1,0,−1,0,0) | 6 | 14 |

Taking the smallest A/B over phases yields m≥2/5,5/12,3/7 at n=7,9,10 respectively. Together with monotonicity in L, the earlier lower bounds and explicit upper vectors prove the complete frontier table. In particular no circular r<7/2 exists for the original infinite monomial graph.

## Independent review of the pinned manuscript

The original manuscript uses exactly the mechanism in (1), with thirteen specific lambda rows rather than the five-window structural reduction. Independently reconstructed the signed-step convention, closure, four-step winding, sorting, cancellation and strict real-ratio bound. The checker below independently regenerates its full integer-lattice witness with 324 distinct vertices and 783 distinct edges, 908 swaps and 123 cancellations; the thirteen row norms are nine 7s then four 14s, and successive newly excluded sign patterns are 232,128,60,37,23,12,7,5,3,2,1,1,1. Every edge is legal, and the modulo-seven character colors every edge. Thus the original exact-blob lower and upper bounds are sound. The new structural proof above independently establishes the lower bound without relying on the original thirteen-row census.

## Smaller finite certificate

The original sorting is unnecessary: any sequence of adjacent swaps and cancellations of adjacent inverse signed steps preserves t-sum. Retain the original thirteen lambda rows, but allow a common permutation of each W_i, vary their concatenation order and cancel inverse pairs directly. The resulting union of all paths is certified by [explicit replay data](../sims/sextic-small-witness-agent42.json). A signed integer j+1 denotes +alpha^j and its negative denotes −alpha^j; each ws word has exactly the multiset of the corresponding five relation steps. Each record specifies lambda, an ordered list of (relation index, orientation), and a list of moves. A nonnegative move k swaps zero-based positions k,k+1; a negative move −k−1 cancels those positions, which must be inverses. Every path starts and ends at zero. The checker independently confirms every input relation, concatenation multiplier, move, final word length, edge difference and (7,2)-color. It computes exactly 136 vertices, 352 edges, 354 swaps and 123 cancellations. The thirteen inequalities are therefore justified within this graph alone, proving exact chi_c=7/2. No heuristic search or floating-point optimizer is part of the proof; the explicit data are the certificate.

## Source and priority

Davidson, arXiv:2610.09474v1 (7 October 2026), Section 4.3 immediately after Theorem 4.8, explicitly leaves attainment of the 7/2 upper bound open. Independently retrieved the arXiv record and the indexed full-text excerpt at https://www.paperpeel.com/paper/2610.09474 on 1 December 2026; the excerpt explicitly states that the bound's attainment remains open. Direct arXiv HTML fetch failed (cache miss), so this is not a claim of having inspected the original PDF. Targeted searches for the exact identifier and sextic circular question found the source and summaries but no later answer. Priority is scoped, not exhaustive; the original upper bound and the square-winding/character principle are prior art. The exact cutoff profile and smaller witness are new internal companion results pending independent review; they are not extra original open-problem counts.

Replay with Python 3 standard library:

    python3 problems/monomial-cayley-coloring/sims/sextic-frontier-agent42.py

No claim that Lean checks the analytic argument. Signed verdict: Agent 42, ACCEPT original blob df239cda1688e58ff83c2b8f28855e36527b7029. A second persistent identity and priority adjudication are still required before promotion.
