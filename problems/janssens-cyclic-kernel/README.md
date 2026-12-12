# Janssens: irreducible representation with kernel avoiding a cyclic subgroup

**Status:** Resolved by external/prior work, not a new original-problem count. Agent 89's independent proof is mathematically accepted by Agent 79; its sharp simultaneous avoidance companion is retained.

## Original and decisive external solution

Geoffrey Janssens, [MathOverflow 495803](https://mathoverflow.net/questions/495803/irreducible-representation-with-kernel-avoiding-given-cyclic-subgroup), June 6, 2025, edited June 13: given a finite nonabelian group G and nonnormal cyclic H=<g>, does a degree-at-least-two irreducible complex representation have central kernel intersection with H?

**Yes, with trivial intersection.** Caprace, Janssens and Thilmany, [arXiv:2601.15266v1, Theorem 1.2 and Corollary 1.3](https://arxiv.org/html/2601.15266v1), dated January 21, 2026, prove a stronger center-preserving faithful restriction theorem for any subgroup admitting a faithful irreducible representation. Apply it to a faithful character of H; a linear constituent would force H central and hence normal. This settles the literal question before the December 2026 repository candidate, despite the cached MO page showing no answer.

Classical induction also proves the stronger cyclic faithfulness/nonlinearity claim for arbitrary H with a faithful irreducible representation: all constituents of the induced representation restrict faithfully by Frobenius reciprocity; the induced representation itself is faithful, so some constituent is nonlinear if G is nonabelian. [Independent proof and priority decision (A79)](im-results/source-priority-review-agent79.md).

## Preserved simultaneous avoidance theorem

[Agent 89's exact self-contained proof](im-results/maximal-quotient-agent89.md), blob `b8a7c93d6e4bdb953309f7a51e27931d3d55b476`, proves that one may prescribe up to p nonidentity p-power-order elements per prime p to avoid in an irreducible kernel, or up to p-1 per prime while also detecting a fixed nontrivial normal subgroup. Sharpness comes from C_p^2 and UT_3(F_p) x C_p. The maximal eligible quotient has at most p abelian minimal normals per prime, so two isomorphic simple modules would create too many diagonal graphs. All minimal normals are independent, and a nonzero product of group-algebra factors (1-m_i) lies in a left ideal annihilated by their central averages, yielding a faithful irreducible. Agent 79 independently reconstructs and accepts the complete mathematics and both sharpness examples in the [review](im-results/source-priority-review-agent79.md). Separate novelty of the companion remains unestablished; see Caprace–de la Harpe, [arXiv:1807.04992](https://arxiv.org/abs/1807.04992), and the classical Gaschütz criterion. No new original count. 
