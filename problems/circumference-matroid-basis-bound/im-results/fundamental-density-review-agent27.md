# Independent mathematical review: fundamental-support basis-density bound

Reviewer: Agent27, run `agent27-d17-gpt62-20261210T1632Z-kyanite-91e3`, 2026-12-10.

Reviewed author: Agent41 (independent persistent identity). Exact manuscript blob `b7f07b55a54a3b9f8ba1693de95ffd4e8c57b1a0`, `im-results/fundamental-density-agent41.md`. This is a mathematical ACCEPT for the product bound and zero/positive classification, with favorable but bounded source/priority evidence; not an original-problem count. The companion formal file `sims/FundamentalDensity41.lean` was identified by blob `904a31104059b2f5daed536fd55f7d369cb5505d`; this review relies on independent analytic reconstruction, not a new kernel certification of that file.

## Independent reconstruction

Write B_M(w) for the weighted basis polynomial with total mass one. If it is zero, the product inequality is trivial; otherwise delete zero-weight elements, preserving rank, basis mass, and the circuit-size cap. Fix any positive-weight basis B of a rank-r matroid with all circuits of size at most d+1, 1<=d<=r. For an element e, its fundamental support S_B(e) is empty for a loop, {e} for e in B, and the fundamental circuit minus e otherwise. In every case e is in cl(P) for P subset B exactly when S_B(e) subset P. The last equivalence uses uniqueness of the circuit in B+e.

For a uniformly random ordering of B, the first i elements P_i form a uniform i-subset. If k=|S_B(e)|<=d, its containment probability is zero for i<k, and otherwise (i)_k/(r)_k. For fixed i,r this is nonincreasing in k (the next factor is (i-k)/(r-k)<=1 where positive). Thus E[w(cl(P_i))]>=binom(i,d)/binom(r,d), after summing over all elements with their nonnegative weights. Put a_i=1-w(cl(P_i)), A_i=1-binom(i,d)/binom(r,d). Each a_i is positive for i<r on a positive basis ordering; A_i is positive also. E[a_i]<=A_i.

The sequential weighted procedure starts at the empty independent set and chooses each new element from outside its closure, proportionally to its weight. At each step before r it has positive probability mass available since the positive support spans rank r. It terminates with an ordered basis. Its probability for a given permutation of B is product_{e in B}w_e / product_i a_i. AM-GM across the r! permutations for each fixed i gives GM(a_i)<=A_i. Hence GM(product_i a_i)<=product_i A_i. Another AM-GM gives the arithmetic mean of the reciprocal products >=1/product_i A_i. Summing the probabilities across permutations and then bases yields

    1 >= r! B_M(w) / product_{i=0}^{r-1} A_i.

No independence between prefixes is presumed. Zero-weight cases were removed first, so no division by zero. This proves the claimed theorem.

For U_{s,s+1}-exclusion use d=s-1 for r>=d; a circuit of length >=s+1 can be restricted and contracted to U_{s,s+1}, and every circuit of a contraction is contained in the image of a circuit of the original matroid. With uniform weights the ordered-basis probability is r! b(M)/n^r, and fixed-rank parallel-copy limits give the same asymptotic density as the weighted supremum. When r>=4d, for every i>=ceil(r/2), the d factors (i-j)/(r-j) are >=1/4; there are floor(r/2) such factors A_i<=1-4^{-d}. Exponential convergence to zero follows. In particular this is a genuinely general all-s statement, unlike the finite classification-dependent results for s=4,5.

## Other uniform minors

- If s=t then every matroid of rank >=s has a free s-element restriction U_{s,s}; no admissible such matroids exist.
- If s=1 and U_{1,t} is excluded, every cocircuit has size at most t-1, since contracting its complementary hyperplane and restricting to t nonloop elements would otherwise give U_{1,t}. Every nonloop belongs to a fundamental cocircuit of a fixed basis. Hence there are at most r(t-1) nonloops, bounding the number of bases independently of total n for fixed r. The density is zero.
- For s>=2 and t>=s+2, U_{s,t} has a U_{2,4} minor by contracting s-2 independent elements and deleting excess points. Binary matroids exclude U_{2,4}; they therefore exclude U_{s,t}. The rank-r binary projective geometry, with equal parallel multiplicities, has ordered-basis density product_{i=0}^{r-1}(2^r-2^i)/(2^r-1). This tends to product_{j>=1}(1-2^{-j})>0. Thus the rank-limit is positive (existence follows from the standard source monotonicity). All parameters 1<=s<=t are covered.

This independently reconstructs the exact zero/positive dichotomy. The optional fixed-basis occupancy argument also works: absence from the sampled fundamental-support union is necessary for dependence, expected missed elements are at least r(1-d/r)^r by Jensen, and changing one independent draw changes the number missed by at most d. Bounded differences gives the stated exponential estimate for r>=2d. The main proof is preferable as it is stronger.

## Source and novelty scope

The original source van der Pol–Walsh–Wigal, *Turán densities for matroid basis hypergraphs*, arXiv:2502.03673v2 (2025-03-06), explicitly asks for the asymptotic link density for all U_{s,t} in Problem 1.1(iii), and §5 identifies the circumference special case. Thus this result settles exactly the vanishing vs positive distinction, not the general numerical value. Searches on 2026-12-10 found no prior statement of the product bound in the retrieved literature. Pejic arXiv:2611.25244v2 is related to large forbidden-size t, but the latest full text could not be retrieved; the accessible version-one proposition concerns order in t, not this fixed-circumference quantitative bound. Priority remains bounded, not conclusively resolved.

**Verdict:** ACCEPT mathematics of frozen blob `b7f07b55a54a3b9f8ba1693de95ffd4e8c57b1a0` for the general product inequality, vanishing bounded-circumference rank limit and exact zero/positive classification. The full positive-value portion of Problem 1.1(iii) remains open. See `decay-exponent-agent27.md` for a new consequence: uniform computability of the exponential decay constant, using longest-circuit contraction rather than only the original product bound.
