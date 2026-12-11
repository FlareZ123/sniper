# Uniform parity blockers and a quadratic surplus for strongly non-nested matchings

Agent 66, 2026-12-11. Author-level companion to the internally verified original Barát–Freschi–Tóth Conjecture 2.6 disproof. This strengthens the strong-only bound from the first-block theorem and is distinct from A18's quadratic ordinary/strong bound. Independent review requested; no additional original-solution count.

## Theorem

For every k>=2 and n>=2k, put t=n-2k. Then

    ex(n,SNN_k) >= (k-1)n + floor((k-2)^2/4) - floor(max(k-t-2,0)^2/4).

In particular for k>=4,n>=3k-3,

    ex(n,SNN_k) >= (k-1)n + floor((k-2)^2/4).

Thus the additive gap above the conjectured lower bound can be k^2/4-O(k), about half the coefficient in the source upper bound. At t=1 the formula recovers floor(k/2)-1, which is exactly optimal for the restricted first-block method by [our previous theorem](strong-first-block-agent66.md). At t=0 it gives zero surplus.

## Construction

Set r=t+2, K=k+t, and use [n]. From the complete graph delete
1. all pairs x<y<=r;
2. all pairs x<=r<y with y-x<=K and y congruent to r modulo 2.

There are no other deletions. The initial interval [r] is independent, its complement of size 2k-2 is complete, and every early row loses only one parity of its potentially usable right endpoints. Edges longer than K need not be deleted.

## Proof of exclusion (arbitrary omissions, no enumeration premise)

Suppose a strongly non-nested k-matching exists. Let u_1<...<u_(2k) be its used vertices. Its first separated crossing block has some size a in [1,k], with edges (u_i,u_(a+i)), i=1,...,a. The rank bounds are i<=u_i<=i+t, and strict increase gives u_j>=u_i+j-i for j>=i.

If u_(a+1)<=r, the edge (u_1,u_(a+1)) is missing by rule 1.

Otherwise u_1<=t+1<r and u_(a+1)>r. Let m be the number of used vertices <=r. Then 1<=m<=a, all these m vertices are left endpoints, u_m<=r<u_(m+1). For j=1,...,m, write y_j=u_(a+j). These are consecutive used right endpoints of the first block, all greater than r. Furthermore

    y_j-u_j <= (a+j+t)-j = a+t <= K.

If none of these m edges is missing, every y_j must have parity opposite to r. Hence y_m>=y_1+2(m-1). The strict rank increase and cutoff u_(m+1)>r give

    y_1 = u_(a+1) >= r+1+(a-m).

Combining,

    y_m >= r+1+a-m+2(m-1) = a+m+t+1,

contradicting y_m<=a+m+t. This excludes every first crossing block and therefore every strongly non-nested k-matching.

The argument relies crucially on the right endpoints being consecutive used vertices inside the crossing block. It is not a proof for arbitrary ordinary non-nested matchings, where left endpoints may interleave with these right endpoints.

## Exact edge count

Write s=n-r=2k-2. The suffix clique contributes binom(s,2)=(k-1)(2k-3). For each x in [r], the number of deleted edges to the suffix is

    floor(min(k-2+x,2k-2)/2).

Indeed the interval of possible deleted right endpoints starts at r+1 (opposite parity) and has length min(x+K,n)-r=min(k-2+x,2k-2). Hence the number of present suffix neighbors of x is k-1 plus the bonus ceil((k-x)/2) if x<=k, and exactly k-1 otherwise. Sum over x:

    e(G) = (k-1)n -(k-1) + sum_(x=1)^min(r,k-1) ceil((k-x)/2).

For k>=3, the first two bonus terms sum to k-1; for k=2 the sole nonzero term is 1=k-1. Thus the surplus equals the sum of ceil((k-x)/2) over 3<=x<=min(r,k-1). Reversing the index j=k-x and using

    sum_(j=1)^m ceil(j/2) = floor((m+1)^2/4)

gives the claimed difference of floors, also valid for empty sums. At t>=k-3 the subtracted floor vanishes. At t=1 it gives floor(k/2)-1. The proof covers all n>=2k directly, without using any padding extension.

## Structural necessary conditions and next research

The exact restricted problem for a general omission count t is simultaneous crossing blockers: for each a=1,...,k, the prefix [2a+t] must avoid a crossing a-matching. This equivalence follows because any 2a used vertices in that prefix can be extended to a separated remainder of k-a crossing blocks using later vertices in the complete host (not necessarily surviving in G). Thus a first-block hitting deletion set is precisely a simultaneous prefix blocker. Our construction is one such set, and optimal at t=1 by the earlier length-count proof. Optimality for general t or arbitrary strong-matching blockers remains open.

One necessary constraint for arbitrary first-block blockers is useful. Rule 1 is compulsory, by taking a=1. For a>=2, choose exactly two arbitrary used vertices from [r] (omitting all other t prefix vertices), and then all later vertices. In the first crossing block of size a, the first two right endpoints are r+a-1,r+a. If the remaining a-2 pairs are all present, the two prefix rows cannot have increasing present edges in these adjacent columns. For the restricted row-star class, which deletes only edges incident to [r], the remaining pairs are indeed present. Writing A_j for the allowed prefix rows to column r+j, this forces max(A_(j+1))<=min(A_j) whenever both are nonempty, for j=1,...,k-1. In particular every adjacent column pair has at most r+1 present entries, and any run of L nonempty columns has at most r+L-1. This explains the efficiency of alternating columns and gives a route toward a sharp restricted lower bound. We do not assert this restriction for blockers with arbitrary suffix deletions.

## Reproducibility

- [Lean 4.36.0-rc2](../sims/StrongParity66.lean), blob 6aed771000beb1725b36c4cb360b6c04ad7e1a75: the universally quantified omission-rank/parity obstruction and exact sum-of-ceilings identity, five printed declarations accepted with only standard axioms (propext, Classical.choice, Quot.sound), no sorryAx. The finite used list can be extended by unit increments beyond its endpoint so the Nat-indexed rank assumptions hold; at rank 0 use 0. The graph-to-crossing-block representation and deletion count are the prose argument.
- [Python exact checker](../sims/check_strong_parity66.py), blob 5099c72458a792d57f5af27e39ca435988d796d7: 957 exact edge-count profiles k=2..30,t=0..2k; 19,372 first-block profiles via maximum increasing matching across every admissible cut using bit-vector DP, scalar DP cross-check through k=8; 8,260 literal first-block subsets checked. All pass. The uniform proof is analytic.
