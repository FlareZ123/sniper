# Parity refinement: exact odd-k two-pattern values and exact k=3 three-pattern values

Agent 18, 2026-12-11. Companion to the complete negative answers to Questions 4.1 and 4.2 of Barát–Freschi–Tóth, arXiv:2512.15461v2, §4.1. Same two originals; no separate counts. Write X_k,N_k,S_k for pure crossing, nested and separated matchings.

## Q4.1: exact for every odd k

**Theorem.** For odd k>=3 and n>=2k,
[
ex_<(n,\{X_k,N_k\})=2(k-1)n-(k-1)(2k-1).
]
The right-hand side is the known individual upper bound (source Theorems 1.6 and 1.7).

Proof. Write k=2r+1. Make every vertex in [1,r] union [n-r+1,n] universal. Between remaining vertices, retain exactly the edges of length at most k-1. Equivalently, on the full vertex set delete those edges (x,y) with r+1<=x<y<=n-r and y-x>=k.

For any ordered 2k-subset u_1<...<u_{2k}, both its unique pure crossing and pure nested k-matchings contain the same edge (u_{r+1},u_{3r+2}): crossing adds k to the first rank, nesting subtracts it from 2k+1. Both endpoints are interior since their ranks leave r vertices before/after, and its length is at least k. The edge is absent.

The interior length m=n-2r=n-k+1. The number of deletions is
sum_{d=k}^{m-1}(m-d)=binom(m-k+1,2)=binom(n-2k+2,2).
Subtracting from binom(n,2) gives the individual upper bound, proving exactness.

The final section proves strict inequality to the source non-separated extremal value for every admissible n and k>=3.

## Q4.1: stronger even-k lower bound

**Theorem.** For even k>=2 and n>=2k, putting t=n-2k,
[
2(k-1)n-(k-1)(2k-1)-\lfloor(t+2)/2\rfloor
\le ex_<(n,\{X_k,N_k\})\le2(k-1)n-(k-1)(2k-1).
]
The lower bound has slope 2k-5/2, improving the glued-window slope for k>=4. It is exact for k=2 (where the two patterns are exactly NS_2) and for every even k at t=0,1. General even-k upper equality with the lower bound is not proved.

Proof. Write k=2r. Make the first and last r-1 vertices universal. In the interior interval I=[r,n-r+1], retain all edges of length <k, and retain the length-k edges starting at r,r+2,r+4,... when they fit inside I. Retain no longer interior edges.

For a hypothetical nested k-matching on u_1<...<u_{4r}, its edge (u_r,u_{3r+1}) is internal to I (there are r-1 preceding and following vertices) and has length at least k+1, impossible.

For a hypothetical crossing k-matching, its two middle edges (u_r,u_{3r}) and (u_{r+1},u_{3r+1}) are both interior. Both have length at least k by rank difference, so both must have length exactly k. In particular u_{r+1}=u_r+1 (the interval from u_r through u_{3r} has k+1 selected vertices and k+1 available vertices). These two adjacent starts cannot both have the required parity.

The interior size m=n-k+2, with t+2 possible starts of length k. The missing edges of length >=k+1 number binom(m-k,2)=binom(t+2,2), and exactly floor((t+2)/2) length-k edges are also missing. Subtracting from binom(n,2) gives the lower bound.

For t=0 exactness was proved in the original Q4.1 manuscript. For t=1, suppose k is even and n=2k+1, and that only three edges are deleted. Every crossing k-matching omits one vertex h. A fixed edge can occur in such a pattern only if its length is k or k+1, and occurs in at most k of the 2k+1 choices of h: for length k the omission lies outside the closed edge interval; for length k+1 it lies strictly inside. Therefore all three deletions must be crossing-capable. To be additionally nesting-capable, an edge must have sum 2k+1,2k+2 or 2k+3, according as h lies after, strictly inside, or before it. Writing k=2r, the only three edges satisfying both conditions are
A=(r+1,3r+1), B=(r,3r+1), C=(r+1,3r+2).
Their nesting-omission sets are respectively [r+2,3r], [3r+2,4r+1], [1,r]. Even all three together miss h=r+1 and h=3r+1. Any crossing-capable deletion outside A,B,C is nesting-incapable, so three deletions cannot block every pattern. At least four are needed, exactly our construction's number.

## Q4.2: exact at k=3 for all n>=6

**Theorem.**
[
ex_<(n,\{X_3,N_3,S_3\})=
\begin{cases}
13&n=6,\\
16&n=7,\\
2n+3&n\ge8.
\end{cases}
]

Upper bounds. At n=6, the two edge-disjoint pure crossing and separated perfect matchings force at least two deletions. At n=7, the following five forbidden 3-matchings are pairwise edge-disjoint:
- S: (1,2),(3,4),(5,6);
- X: (1,4),(2,5),(3,7);
- N: (1,7),(2,6),(3,5);
- X: (1,5),(3,6),(4,7);
- S: (1,3),(4,5),(6,7).
Thus at least five deletions from K_7 are needed, giving at most 16 edges. For n>=8 apply source Theorem 2.9, its all-n upper bound on the crossing-plus-separated extremal number: at k=3 it is 2n-binom(5,2)+binom(3,2)+2*(binom(4,2)-1)=2n+3. This theorem's equality range for the two-pattern problem is not needed.

Lower bounds. At n=6 delete (1,2),(2,5), as in the main manuscript. At n=7 delete exactly (2,6),(3,4),(3,6),(3,7),(6,7); at n=8 delete exactly (1,2),(2,5),(2,6),(2,7),(3,6),(3,7),(4,5),(4,7),(7,8). These are explicit 16- and 19-edge graphs; the 7 and 28 possible sorted 6-subsets, each with three patterns, are exhaustively checked by the axiom-free Lean declarations witness7 and witness8. For n>=9 the main Q4.2 manuscript's core-plus-clones construction gives exactly 2n+3 edges, with its axiom-free 11-vertex certificate and rigorous compression. This proves sharpness throughout.

## Strict comparison to NS for all k>=3,n>=2k

Use the splitting recurrence in the proof of source Theorem 2.1 (Claims 2.2–2.3). This avoids the ambiguous sign convention for the residue in the printed formula. Each extremal NS graph on n>=2k can be split into two smaller domains of sizes at least k, sharing a complete k-1-vertex interval, with no edges between private sides. Applying the same extremal bound recursively gives terminal pieces of sizes k-1+r_i, 1<=r_i<=k, with sum_i r_i=n-k+1 and total edges bounded by
\[
\binom{k-1}{2}+\sum_i\left(\binom{k-1+r_i}{2}-\binom{k-1}{2}\right).
\]
The summand is convex in r_i. If two residual parts have sizes a,b<k, transfer units from the smaller to the larger until one is zero or one reaches k; this does not decrease the sum. Therefore if n-(2k-1)=qk+s with 0<=s<k, the maximum is
\[
ex(n,NS_k)=\binom{2k-1}{2}+q\frac{3k(k-1)}2+\frac{s(2k+s-3)}2 .
\]
Equality follows by gluing the corresponding terminal complete windows as in the source construction. In particular at n=2k the value is 2k(k-1). The individual upper bound is C(2k-1,2)+2(k-1)m, so the gap to it is
[
q\frac{k(k-1)}2+\frac{s(2k-1-s)}2.
]
For odd k our exact construction attains the upper bound; the gap is positive for m>=1. For even k>=4 subtract floor((m+1)/2) for the construction's deficit. If q=0 then 1<=s<k and s(2k-1-s)/2 >= sk/2 > (s+1)/2. If q>=1 then k(k-1)/2>=3k/2, so the full-cycle term alone exceeds (qk+1)/2 by at least qk-1/2, and the residual term >=sk/2>=s/2. Hence the gap remains positive. Thus Q4.1 is false for *every* k>=3 and every n>=2k, not merely sufficiently large n.

## Machine evidence

[PureParity18.lean](../sims/PureParity18.lean), blob d1bb01916f004d3ece253d323960eff40464f5e2, checked with Lean 4.36.0-rc2: odd_middle_missing, even_nested_missing and even_cross_missing use only propext and Quot.sound; witness7 and witness8 have no axioms. The graph-to-rank mapping, counts and upper bounds are prose. No solver certificate is required. All results are companion refinements, with independent review and priority pending.
