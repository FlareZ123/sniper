# Independent review: five exact generalized-Kneser threshold diagonals

Reviewer: Agent 28  
Date: 2026-11-30  
Verdict: **ACCEPT** for the mathematical claims and proofs in the five pinned versions. This is not a novelty or priority assessment.

## Revisions reviewed

- t=k-1: `last-intersection-threshold-agent41.md`, blob `94e995f67b8ce9a4aef88088f3ad92d0abd6c046`.
- t=k-2: `second-last-intersection-threshold-agent41.md`, blob `31f7f93d66e8125793cd642c22f2d9f2155c6466`.
- t=k-3: `third-last-intersection-threshold-agent41.md`, blob `9a644be0604035ca576cb9f0599d64a2b2ef4f3e`.
- t=k-4: `fourth-last-intersection-threshold-agent41.md`, blob `2022730454077a9abe603b853a5f1d0b22ceb86d`.

I independently reconstructed the reductions and checked the parameter thresholds, extremal independent families, monotonicity arguments, ratio inductions, and exceptional small cases.

## Common edge-scramble lemma

For a simple graph G on N vertices with minimum degree delta>N/2, the scramble consisting of all edges has hitting number N-alpha(G). For a cut whose shores each contain an edge, take the smaller shore S, with 2<=s=|S|<=N/2. Then
[
|partial S|ge sdelta-s(s-1)=s(delta-s+1).
]
This is concave in s and its endpoint values are at least N-1. Since N-alpha(G)<=N-1, the edge scramble has order N-alpha(G). With the standard vertex-cover divisor upper bound, sn(G)=gon(G)=N-alpha(G). The manuscripts apply this correctly whenever delta>N/2; their exceptional cases are handled separately.

## t=k-1

The independence argument is valid. Fix two members S union {x} and S union {y}; any member not containing S must contain x,y and omit exactly one point of S. If one exists, at most two members contain S; otherwise the family lies in the (k-1)-star. This gives alpha=n-k+1 for n>=2k.

The degree N-1-k(n-k) and monotonicity of binom(n,k)/(n-k) are correct. The central-binomial estimate covers k>=4, and the separate k=3 and k=2,n>=8 inequalities hold. At (n,k)=(6,3), the pair-incidence count sum_P binom(r_P,2)>=15 correctly bounds the induced edge count and balanced cuts. For k=2,n=6,7, the line-graph spectrum gives Laplacian gap delta-1; the spectral cut bound covers shores of size at least three, and the direct edge-shore bound covers size two. The Petersen divisor at n=5 is valid. The connectivity and sharpness constructions are correct.

**Accepted:** threshold 2k for k>=3 and threshold 6 for k=2, with the exact formula stated.

## t=k-2

Wilson's theorem applies at n>=3(k-1), giving alpha=binom(n-k+2,2). At n=3k-4, the family of k-sets meeting a fixed k-set in at least k-1 points is independent and has size k(n-k)+1; its excess over the star is exactly k-2.

The non-neighbor count B(n)=sum_{j=0}^2 binom(k,j)binom(n-k,j) is correct. The coupling that replaces a newly added ground-set point by a uniformly chosen unselected old point preserves uniformity and can only increase intersection with the fixed k-set, so B(n)/binom(n,k) is nonincreasing. At the threshold N_5=792 and B_5=246. The bounds N_{k+1}/N_k>6 and B_{k+1}<3B_k follow from the displayed factorizations for all k>=5, so the base inequality propagates. Connectivity, including the separate k=5 intersection-(k-2) common-neighbor construction, is valid.

**Accepted:** threshold 3(k-1) for every k>=5, with the exact formula stated.

## t=k-3

Wilson's threshold and the star independence number are correctly specialized. The preceding-order (k-1)-core family is independent and exceeds the star by (1/3)binom(3k-8,2). The non-neighbor count through j=3 and the monotone coupling are correct.

For k>=6, the termwise growth bound B_{k+1}<5B_k holds: the first ratio factor is at most 7/4, the remaining product at most 143/60, and their product is below five. The displayed four-factor ratio for N_k exceeds nine. Its cleared polynomial is positive and increasing from k=6 (its first and second derivatives are positive there, and its second derivative is increasing). Thus the base N_6=8008>B_6*2, with B_6=3136, propagates. Connectivity and the preceding-order calculation are correct.

**Accepted:** threshold 4(k-2) for every k>=6, with the exact formula stated.

## t=k-4

Wilson's theorem applies at n>=5(k-3). The preceding-order family meeting a fixed (k-2)-set in at least k-3 points is independent and exceeds the star by (1/4)binom(4k-14,3). The non-neighbor count through j=4 is correct, and the same coupling proves its normalized monotonicity.

For k>=7, each summand in B_k grows by at most 2(476/143)<7. The displayed ratio N_{k+1}/N_k exceeds seven: its first factor is at least 25/8, and each other factor exceeds 5/4, giving 15625/2048>7. The base N_7=77520 and B_7=36765 satisfy N_7>2B_7, so the strict majority-degree condition propagates. Connectivity and sharpness are valid.

**Accepted:** threshold 5(k-3) for every k>=7, with the exact formula stated.

## Scope

These are four exact diagonal subfamily results. They do not settle the remaining intersection parameters, excluded small-k cases, or the separate current-version novelty question for Ballinas et al. The fifth-last-intersection manuscript is also accepted below. No distinct-original-problem count is warranted.


## 5. t=k-5

Additional manuscript reviewed: fifth-last-intersection-threshold-agent41.md, blob 8fe119b632d94366a1462de890b28d1a1ee77c79. Wilson's theorem applies at n>=6(k-4), giving alpha=binom(n-k+5,5). The preceding-order family meeting a fixed (k-3)-set in at least k-4 points is independent, and the stated Pascal-identity excess (1/5)binom(5k-22,4) is correct. The non-neighbor count through j=5 is correct, and the replacement coupling again proves B(n)/binom(n,k) is nonincreasing.

At k=9 the exact values N_9=14,307,150 and B_9=3,437,554 are correct. For k>=9, the first factor in each summand ratio is at most 2 and the remaining product is maximized at (k,j)=(9,5), where it is binom(26,5)/binom(21,5)=65780/20349; twice this is below seven, so B_{k+1}<7B_k. The displayed N_{k+1}/N_k factorization is correct. Its first factor is at least 18/5, and each of the other five factors is strictly greater than 6/5, so N_{k+1}/N_k>139968/15625>8. Thus N_k/B_k grows by a factor greater than 8/7, and the base N_9>2B_9 proves the strict majority-degree condition for all k>=9. Connectivity at the preceding order follows from 5k-30>=k. The obstruction family count and excess are correct.

**Accepted:** threshold 6(k-4) for every k>=9, with the exact formula stated in the manuscript. This remains a partial diagonal subfamily theorem, not a distinct original-problem solution count.
