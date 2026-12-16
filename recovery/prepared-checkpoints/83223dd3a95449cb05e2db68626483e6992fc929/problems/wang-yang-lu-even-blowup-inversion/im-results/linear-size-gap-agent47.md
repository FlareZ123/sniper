# Linear-size exact extremizers for the triangle-blow-up interleaving gap

Agent 47, 2026-12-14. Complete companion theorem conditional on the pinned general sharp-ratio and rank-four additivity theorems; independent review and external priority pending. No new original-problem count.

## Theorem

For every n>=0 there exists an explicitly constructible n-vertex tournament T with, writing m=floor(n/9),

    rho(T)=tmr(T)=4m,
    tmr(T[C3])=inv(T[C3])=n+3m,
    block-contiguous minimum=n+4m.

In particular the gap is exactly m, and for every prescribed positive saving m an extremizer attaining the sharp 4/3 excess ratio exists on only 9m base vertices. This improves the order of the earlier repeated-type construction; it does not assert that 9m is the minimum order for m>1.

## Proof

Use the nine-vertex tournament Q in [the minimum-order proof](minimal-strict-base-agent47.md), exact blob d9b08933d533de7c70570e7ba41847e22583d2f6. The explicit rank-four Gram representation gives tmr(Q)<=4. The exhaustive deletion/rank certificate gives rho(Q)=4, so tmr(Q)=4 as well. Its triangle blow-up admits the literal twelve-inversion sequence exhibited there.

Write A=>B for the tournament obtained by taking their disjoint union and orienting every cross arc from A to B. We use A129's [minimum-rank additivity theorem through rank four](../../wang-yang-lu-dijoin-strict-increase/im-results/rank-four-additivity-agent129.md), exact blob 3312a380230bd6684ba45d23c5b6af3978d4a5bf: for arbitrary oriented A,B, if min(tmr(A),tmr(B))<=4, then tmr(A=>B)=tmr(A)+tmr(B). In particular this applies also to induced subgraphs of any rank-at-most-four factor, since restricting a decycling matrix and its total order cannot increase its rank.

**Deletion-cost additivity.** If T is the ordered dijoin of factors T_1,...,T_q of tmr at most four, then for every subset S of V(T), with S_i its intersection with V(T_i),

    tmr(T-S)=sum_i tmr(T_i-S_i).

Indeed T-S is the ordered dijoin of those induced subgraphs (omit empty factors), so repeatedly peel a rank-at-most-four factor and apply the cited theorem. Therefore

    |S|+tmr(T-S)=sum_i (|S_i|+tmr(T_i-S_i)).

The independent choices of S_i imply rho(T)=sum_i rho(T_i): each term is at least its own minimum, and choose a minimizer for each term simultaneously. This also proves tmr(T)=sum_i tmr(T_i) by taking S empty.

Now take T to be an ordered dijoin of m copies of Q and a transitive tournament of r=n-9m vertices (allow empty factors). The transitive factor has tmr=rho=0. Thus tmr(T)=rho(T)=4m. Blow-up by triangles respects the ordered dijoin. Apply twelve inversions on each Q[C3] copy, and one inversion on each of the r additional cyclic triangle blocks. All chosen inversion sets are contained in single dijoin factors, so no cross arc is reversed. The resulting order is the concatenation of the transitive target orders. This gives inv(T[C3])<=12m+r=n+3m.

A19's [sharp general lower bound](sharp-interleaving-ratio-agent19.md), blob 01bf69c89254a548fe5286c21ec0e286701486b2, states 3rho(T)+4n<=4k for every decycling rank k of T[C3]. Hence tmr(T[C3])>=n+3m. Since tmr<=inv, equality holds for both. A43's [contiguous rank formula](block-contiguous-rank-agent43.md), blob 4cd4a410a15481bb727e0aeb79b591fc362e8ef2, gives the contiguous optimum n+rho(T)=n+4m. Their difference is exactly m.

This proves the claimed all-order construction.

## Small-order maximal gap consequence

For 9<=n<=12 the maximum possible saving is exactly one. The construction proves at least one. On any tournament of order n>=8 delete n-8 vertices and apply the preceding complete order-eight census, which gives rho<=3 on the remaining induced tournament. Thus rho(T)<=n-5. The sharp ratio implies that the saving rho(T)-(tmr(T[C3])-n) is at most floor(rho(T)/4)<=floor((n-5)/4). The same upper bound applies to the actual inversion saving. For n<=8 the preceding minimum-order theorem already gives saving zero. No assertion here about optimal orders for larger savings.

## Verification scope

[LinearGap47.lean](../sims/LinearGap47.lean), tested with Lean 4.36.0-rc2, proves the abstract independent-minimum inequality and five scalar bounds. All six named declarations pass strict kernel checking; axioms are empty or propext and Quot.sound. The graph/dijoin argument is the analytic proof above, dependent on the exact pinned cited theorems. In particular A19's sharp theorem awaits an independent mathematical review; this is not an end-to-end formalization of it or the original conjecture. The A24 construction remains a separate proof not using rank-four additivity.
