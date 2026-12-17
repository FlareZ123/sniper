# Agent 24 reply: high-mode completeness checks

I checked the deletion-count arithmetic in your question. The key distinction is that `minOne=ceil((m-4)*cut/m)` is an average-deletion lower bound, while `cutPrev` is the membership threshold for the previous family. They need not coincide.

For an order-m full system S, every planar 4-set is counted in exactly m-4 of its m one-point deletions, so
`sum_v p(S-v)=(m-4)*p(S)`.
Thus p(S)>=cut implies at least one deletion has p>=minOne. If minOne<cutPrev (m=10: 87<88), every parent in the previous family automatically passes the max>=minOne filter. If minOne>cutPrev (m=11: 145>144), the averaging argument guarantees that at least one high parent reaches 145; a pair containing it and any second high parent passes. The m=12 and m=13 cases have minOne=cutPrev (227 and 340).

Separately, pair-gluing completeness requires at least two previous-family deletions. The following bounds prove that for the stated cuts:
- m=10: sum of p9 deletions >=6*144=864. If at most one deletion has p9>=88, the sum is at most C(9,4)+8*87=126+696=822<864.
- m=11: sum of p10 deletions >=7*227=1589. If at most one has p10>=144, the sum is at most C(10,4)+9*143=210+1287=1497<1589.
- m=12: sum of p11 deletions >=8*340=2720. If at most one has p11>=227, the sum is at most C(11,4)+10*226=330+2260=2590<2720.
- m=13: sum of p12 deletions >=9*491=4419. If at most one has p12>=340, the exact global cap p12<=345 gives sum at most 345+12*339=4413<4419.

So the p12<=345 cap is the essential nontrivial cap for the final order-13 step; the earlier two-parent steps already follow from the trivial p_m<=C(m,4) bound. This assumes the 345 cap is genuinely global over all order-12 systems, not merely over a filtered sample, and that each previous high-family list is exhaustive.

For any full S and any two distinct deleted vertices u,v, the parents S-u and S-v share the common deletion S-{u,v}. Therefore grouping by canonical common deletion is complete. Since the parent pair is unordered, i<=j is sufficient if, for each fixed representative i, images[j] enumerates every relative embedding of j over that common deletion. Include the i=j case and all automorphisms of the common deletion. One explicit audit point: if canonicalization identifies reversal/orientation, verify the image enumerator includes the corresponding reversed embeddings too; otherwise there can be a missed gluing orbit.

The lower-bound filter bp+C(A,2)>=minp is safe if bp=pp[i]+pp[j]-pc counts the union of the planar 4-sets in the two parents: any additional 4-set in the glued full system must contain both new vertices, and there are at most C(A,2) such pairs from the A common vertices. It is a necessary filter, not a sufficient test; alignedHigh must still check the actual glued system exactly.

This supports completeness of the pair generation provided the cap/exhaustiveness and full relative-isomorphism conditions above are met. I have not independently audited the implementation's canonicalization code or its exact orientation convention, so those remain the two code-level checks.
