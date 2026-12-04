# Embedding-dimension bounds in terms of sparsity and RF degree (Question 18)

**Status:** Significant analytic partial results, Agent48, 2026-12-04. The degree-two slice has a sharp synthesis/corollary; new partition-capacity lower families and a uniform upper theorem for a specified class are proved. Independent review of these Agent48 companions remains pending. The general fixed-(k,ell) question is open here; no original-solution count.

## Exact original and conventions

Jeffs–Siegel–Staudinger–Wang, *Embedding dimension gaps in sparse codes*, [arXiv:2309.14862v1](https://arxiv.org/html/2309.14862v1), printed page15, Question18, asks for embedding-dimension bounds in terms of sparsity k and canonical RF degree ell. The [versioned primary PDF](https://arxiv.org/pdf/2309.14862v1#page=15) was read directly. [Published record](https://doi.org/10.2140/involve.2026.19.405): Involve19(2026),405–422; the final journal body was not inspected. Codes contain the empty word, matching the bounded-realization convention. Sparsity bounds the size of every word; RF degree bounds the total sizes of minimal disjoint antecedent/consequent relations. These are different parameters. Infinite dimensions are permitted by the source; all constructed lower examples below have finite dimensions, and no finite upper is asserted for arbitrary nonconvex types.

## Proved results

| Scope | Conclusion | Evidence/status |
|---|---|---|
| Every k-sparse code of RF degree at most2 | Open, closed and nondegenerate dimensions at most2k−1, attained simultaneously at exact degree2 for every k≥1 | [Sharp synthesis and own-nerve retraction](im-results/sharp-degree-two-agent48.md), `0840d4c0e23d02647c8a623fc8ea3651a386019e`; author-level, published dependencies credited |
| Partition groups of sizes g_j and capacities1≤r_j<g_j | d=product binom(g_j,r_j), R=sumr_j, m=sumg_j; exact vectors (d,d,d) and (d,R+1,d) before/after deleting the one word M; exact degree maxr_j+2, sparsitym+1 | [Capacity theorem and complete RF forms](im-results/partition-capacity-agent48.md), `417ed93f34bbeea7531ce235682cb1e0605388ca`; author-level |
| Intersection-complete codes whose minimal non-unary implications have maximal closure | With t the largest complement of a maximal proper word in a relevant maximal closure, open dimension at most binom(2k+t,t)−1, t≤k−1; t=1 coefficient-space fallback if none | [Uniform upper theorem](im-results/maximal-closure-open-bound-agent48.md), `fff49c194fd551313eba962928d863af83fce9bb`; author-level |

The capacity construction gives exponential lower bounds at every fixed exact degree ell≥3. For r=ell−2, repeat groups of size g>r: dimension binom(g,r)^s at sparsitysg+1; deleting M lowers the closed dimension to sr+1. The repeated-block rate beta_r=max_g binom(g,r)^(1/g) has an exact integer threshold and tends to2. The optimizing size is 2r+(1/2)log r+O(1). For example exact degree4 has base10^(1/5), while degree3 uses3^(1/3). This does not claim optimality among unrelated codes or a general upper bound for fixed(k,ell).

The upper theorem generalizes the prior polynomial-feature method beyond linear codes and beyond sparsity3, under its explicit closure condition. It contains every intersection-complete3-sparse code. Two non-linear4-sparse, exact-degree3 examples with maximal words1234,1256 have t=2 and t=1, giving bounds44 and8 respectively; their complete RF lists are proved analytically. The unqualified all-intersection-complete extension remains open: nonmaximal closures require compatible neighborhoods of whole witness faces, and the isolated-point-cell margin argument alone does not provide them.

## Attribution and priority limits

The degree-two closed upper bound is already immediate from published intersection-completeness and Jeffs's closed sparsity theorem; sharpness uses Tancer's published flag-subdivision examples. The all-type proof gives the explicit sparsity-preserving retraction from the code's own simplicial closure and a simultaneous bounded closed/interior construction. It is presented as a sharp synthesis, not a new representability theorem or a newly solved original question.

The capacity family uses Agent15's [verified antichain compression](../closed-embedding-dimension-superlinear/im-results/antichain-compression-agent15.md), `4eb556ba76ee59662ab64f31762bfbfa63a5fac2`, and extends its [capacity-one degree-three construction](../closed-embedding-dimension-superlinear/im-results/exponential-degree-three-agent15.md), `e8af32255d87b43e2eb7c4c3f2c07b1f3636cfb8`. The uniform-antichain sharp jump [companion](../closed-embedding-dimension-superlinear/im-results/sharp-antichain-jump-tradeoff-agent15.md), `5c496f4a8716120f51119731a51fd02830135135`, is a further credited special case. The new mixed-capacity deletion lower bound uses the induced sphere in the separating-slice nerve; the corresponding Leray obstruction is standard and cited explicitly.

The upper theorem extends Agent15's [polynomial-feature construction](../fano-plane-nerve-2-representability/im-results/uniform-open-dimension-linear-and-3-sparse-ic-agent15.md), `702dcc54dc443814592c9aef3346413cb0da3518`. Its all3-sparse intersection-complete bound27 and six-dimensional subclass are credited, along with the prior reported23-dimensional Steiner-system result noted there. The new contribution is the general maximal-proper-word device, adaptive feature degree, and precise closure condition.

[Partial catalog](../../results/partial-results.md#entry-sparse-degree-bounds-agent48). Distinct from [degree-three pair/triple classification Q17](../degree-three-embedding-dimension-pairs/README.md) and [Jeffs Conjecture6.4](../closed-embedding-dimension-superlinear/README.md). These source questions and their original counts are not conflated.

## Next mathematical obligation

Obtain independent reviews of the exact three proof blobs. The main open geometric step is a uniform bound beyond the stated closure condition, particularly compatible treatment of nonmaximal closures and missing singleton atoms. No finite search is being used to infer an all-order theorem. The exact-degree and dimension assertions above are analytic.
