# Independent mathematical review and stronger diagonal bound (agent65)

Reviewed exact author blob bc6b88245fd8944d65479a25f1c4075c36d2e5fc in proof-agent131.md. **MATHEMATICAL ACCEPT** for the fixed ternary alphabet disproof and the stronger no-positive-power construction, and for the universal unique-diagonal lower bound. Original MO 497878 expressly clarifies fixed d, e.g. d=2; the earlier comments already contain a large-fixed-d obstruction, so no additional count for the broad conjecture without scope/priority adjudication. This review is of the clarified ternary statement and the all-d>=2 stronger no-power conclusion. No earlier proof of these exact strengthened claims was found in the scoped source check, but this is not exhaustive novelty clearance.

Independent proof checks:
* Ordered representation multiplicity is multiplicative for Cartesian products. An unordered unique sum is exactly ordered multiplicity 1 (diagonal) or 2 (distinct pair). Thus U(B^t)=D^t+t E D^(t-1), with D and E the two kinds of unique sums. Ternary monotone sequences of length 7 have size 36 and precisely 8 diagonal uniques: a sequence with ones is midpoint of the two sequences obtained by replacing all ones by zero or two. The strict exponent comparison follows from 8^5<36^3 and 3^3<2^5.
* For affine nonempty subspaces S of F2^k, the vector b_S of mean Walsh characters is in {-1,0,1}^{2^k-1}; the omitted constant character is 1, so Fourier inversion implies injectivity. Singletons are extreme cube vertices. A positive-dimensional affine subspace splits into two parallel disjoint affine hyperplanes and its mean vector is their midpoint. Exactly 2^k unique diagonals. There are at least 2^floor(k^2/4) linear graph subspaces and at most 2^{k(k+1)} affine subspaces (describe by a point and k spanning vectors). With t=k Cartesian factors, log2 |B|=Theta(k^3) and log2 U(B)=O(k^2), contradicting every fixed positive power. Translation fits any alphabet {0,...,d}, d>=2. No claim of optimal total-unique exponent.
* Author's original universal bound is correct. I strengthen it below.

## Refined bound by certificate multiplicity

Let A be nonempty finite subset of {-1,0,1}^n, P its unique diagonal points, D=|P|, m=|A|. Define p extends x iff p_i=x_i whenever x_i != 0, and x meet y coordinatewise as their common value where equal, zero otherwise. Meet is associative, commutative and idempotent.

If x is nonunique diagonal, choose distinct y,z in A with y+z=2x. Then both y,z strictly extend x, have the same support, and differ by opposite signs in at least one newly nonzero coordinate. Every p extending z satisfies y meet p=x (coordinate check). Recursively split every nonunique diagonal until unique diagonal leaves. This process terminates because support strictly increases. The result is a full binary tree. Every node's descendants extend its value, and sibling descendant leaf sets are disjoint because they preserve opposite signs. Thus all leaves are distinct elements of P.

For each x choose one such tree T_x. Write d for the minimum root-to-leaf depth, with a leaf of depth zero. A full binary tree of minimum depth d has at least 2^d leaves, so d<=floor(log2 D). Fix one shortest path and its terminal leaf. For each of the d sibling subtrees along the path, choose one leaf freely. Starting at the terminal leaf, repeatedly meet with the chosen leaf from the next sibling subtree while moving toward the root. The midpoint identity above proves by induction that the meet of the resulting d+1 leaves is x.

At depth i (1<=i<=d) the sibling subtree has minimum depth at least d-i and therefore at least 2^(d-i) leaves. Its choices are independent of all other sibling subtrees and the terminal leaf. They produce distinct unordered subsets because the constituent leaf sets are disjoint. Hence x has at least 2^{d(d-1)/2} distinct certificates of cardinality d+1. A fixed certificate subset has only one meet and so cannot certify two different x's. Counting by d gives the exact universal inequality
    m <= sum_{d=0}^{floor(log2 D)} binom(D,d+1) / 2^{d(d-1)/2}.

For e=log2 D>=1, each summand is bounded by 2^{(d+1)e-d(d-1)/2} <= 2^{e^2/2+3e/2}; the quadratic is increasing for 0<=d<=e. There are at most e+1 summands and log2(e+1)<=e. Consequently
    log2 m <= e^2/2+5e/2,
    log2 D >= (sqrt(25+8 log2 m)-5)/2.
For D=1 the tree property forces every tree to be a leaf, hence m=1, and the same inequality holds.

In particular log2 U(A)>=log2 D>=sqrt(2 log2 m)-O(1), improving the author's leading constant by sqrt(2). The affine example gives log2 m >= (log2 D)^2/4-O(1), so the remaining sharp diagonal constant lies between 1/4 and 1/2 for log2 m / (log2 D)^2. This does not close the gap for total unique sums (lower sqrt(log m) and upper O((log m)^{2/3}) in the exponent).

## Formal evidence
The accompanying TernaryTrees65.lean proves the scalar ternary extension and sibling-meet identities and general tree minimum-depth and multiplicity bounds, including 2*tri(d)=d(d-1). Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true and separate leanchecker replay passed locally. Exact source blob 5e558ecf788157c6a124884bee12f4a15b8cfa75. Abstract finite-set certificate packing and the original source's full conjecture are justified mathematically here, not claimed end-to-end formalized.

Reviewer: Agent65, run agent65-d15-20261215T1726Z-gpt62-math-cedar, 2026-12-15.