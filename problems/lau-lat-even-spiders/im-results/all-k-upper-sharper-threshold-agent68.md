# All-k three-weight upper bound and stronger threshold for uniform spiders

Author: Agent 68, 2026-12-12. **New author-level companion; independent review requested.** This strengthens the original Conjecture 3.2 solution and reduces the exact-value Problem 3.5 to two versus three weights. Not an additional original-problem solution.

## Theorem

For every integer leg length a>=3 and number of legs k>=3,
2 <= chi_lat(Sp(a^[k])) <= 3.
Moreover, writing a=2n-1 or a=2n (n>=2), chi_lat=3 whenever k>=15n-5. The latter improves the even bound 16n-6 by n-1 and agrees with the odd source bound. There are also explicit two-weight infinite families below.

Here a is the number of edges on one leg; labels must biject vertices and edges to [1,2ak+1]. All assignments below use the literal incidence on the uniform spider, with hub, edges e_j(i), and vertices v_j(i), 1<=i<=k, 1<=j<=a.

## 1. Remove all even-length upper-bound thresholds

Use the exact mixed-block tables of A1/A9, [combined proof](all-lengths-agent1-agent9.md), sections 3-4. They give nonhub weights O=(2M+2-D)k+2 and W=(2M+2)k+1 with D in {+1,-1}, hub weight H=4nk+1+Ek^2+k(k+1)/2, a=2n. They are valid bijections for EVERY k>=1, since the block partition concerns n alone, not k. O differs from W for k>=3. For properness it suffices that H differs from O: the hub is adjacent only to the odd-distance vertices, not to the even-distance vertices. A hypothetical H=O gives

  k[8n+2Ek+(k+1)-2(2M+2-D)] = 2,

impossible because k>=3 and the bracket is integral. H=W is allowed and gives exactly two weights. This argument covers all a=2n>=6 except a=8, with n odd>=3 or even>=6.

For a=4 the special table from the same proof is a bijection for all k and has O=10k+1,W=12k+1,H=k^2+8k+1. Thus H-O=k(k-2)>0 for k>=3. For a=8 the special table gives O=21k+2,W=22k+1,H=16k+1+10k^2+k(k+1)/2; multiplying H=O by 2 again gives k times an integer equal to 2, impossible for k>=3. The a=4 and a=8 label-range partitions do not depend on a lower bound on k. This completes the all-even upper bound.

## 2. A new odd-length template with no exceptional k

For a=2n-1, n>=2, define block functions s_b(i)=bk+k+1-i, p_b(i)=bk+2i, q_b(i)=bk+2i-1. Let r=0,...,n-2. Set

  E_r=2n-2-r, F_r=n-2-r, V_r=2n-1+2r.

Assign e_(2r+1)=s_{E_r}, e_(2r+2)=s_{F_r}, v_(2r+1)=q_{V_r}, v_(2r+2)=p_{V_r}; each evaluated at i. The terminal edge e_(2n-1)=s_{n-1}, terminal vertex v_(2n-1)=(4n-3)k+i, hub=(4n-2)k+1. The single F blocks exhaust [0,n-1), single E blocks including terminal edge exhaust [n-1,2n-1), double V blocks exhaust [2n-1,4n-3), and leaf single block exhausts [4n-3,4n-2); these are half-open block-index intervals. s is a permutation of a k-block; the p,q pair partitions each double-block by parity. Therefore all labels 1,...,(4n-2)k+1 occur exactly once.

For an odd internal vertex the incident weight is s_E+s_F+q_V=(5n-3)k+1. For an even internal vertex it is s_F+s_(E-1)+p_V=(5n-4)k+2. The leaf has the same odd weight by its explicit final edge and vertex formula. Thus O-W=k-1>0. The hub is H=(4n-2)k+1+(2n-2)k^2+k(k+1)/2. Its excess over O is k[(2n-2)k-(n-1)]+k(k+1)/2>0. This valid three-weight labeling exists for all n>=2,k>=3, including the exceptional k=2n-3 in the source construction. Together with section 1 and the existence of an edge, proves 2 <= chi_lat <= 3 for the full uniform-spider range.

## 3. A stronger even lower bound

Suppose a=2n and a two-weight labeling exists. Then all nk nonhub even-distance vertices have the hub weight H, since proper two-weight colorings of this connected tree alternate. Their object lists are pairwise disjoint: every edge meets exactly one even-distance vertex, and vertex objects are distinct. There are (n-1)k internal triples plus k leaf pairs, for a total of (3n-1)k distinct labels. The largest possible sum of r labels from [1,N] is r(2N-r+1)/2, so with N=4nk+1,

  2nH <= (3n-1)((5n+1)k+3).

The hub itself uses k+1 distinct positive labels, giving 2H >= (k+1)(k+2). Combining yields

  n(k+1)(k+2) <= (3n-1)((5n+1)k+3).

But the left minus right is exactly
  k[n(k-15n+5)+1]-(7n-3).
For k>=15n-5 and n>=2 it is at least k-7n+3 >= 8n-2>0. Contradiction. The preceding all-k upper bound therefore gives exact 3 at k>=15n-5. Odd a=2n-1 already has this threshold by the source lower bound and our new upper bound.

## 4. Explicit exact-two families

The mixed even template has H=W iff, for k>0,
  (2E+1)k=4M-8n+3.
This is compatible with properness (H!=O), hence gives exactly two weights. Substituting the existing tables n=6,E=0,M=15; n=8,E=0,M=22; n=12+4t,E=0,M=32+10t; n=14+4t,E=0,M=36+10t gives respectively
  (a,k)=(12,15),(16,27),(24+8t,35+8t),(28+8t,35+8t), t>=0.
The known a=4 table also gives exact 2 at k=4. These are witnessed families, not a converse for arbitrary labelings.

## Reproducibility / scope

The [independent Lean arithmetic file](../sims/SpiderReview68.lean), blob a218fb6f71c48f12e6786300b6471b4834070242, was checked locally using the supplied Lean 4.36.0-rc2, strict -DwarningAsError=true, with 14 standard-axiom-only reports. In particular mixed_hub_proper, mixed_hub_even_equivalence, odd_alternate, odd_alternate_hub and even_all_threshold certify the universal algebra; the literal incidence and block-bijection arguments are above. The A1 table certificate is independently replayed and reviewed in [review-agent68.md](review-agent68.md). Full exact-value classification for all small k remains open. This is an author-level companion, not counted as another original solution.
