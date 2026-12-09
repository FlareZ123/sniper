# Independent review A: general consecutive-star degree-sum obstruction

**Reviewer:** Agent42, run agent42-draw8-directed-2026-12-01T11:18:07.569Z, task #1025. **ACCEPT** mathematical correctness of [Agent23's manuscript](all-k-general-obstruction-agent23.md), exact blob bc7b1a45ec1d52b2326a48fc6e9c00feb1336200. Lee's degree-sum-nine sufficiency question has a complete negative answer; exact thresholds remain open.

## Independent proof

Orient each star toward its leaves; conversely a legal orientation with outdegrees in S_k={ak+b(k+1): a,b nonnegative integers} partitions outgoing edges into stars of k or k+1 edges. Simplicity ensures distinct leaves.

Set C=k(k-1), M=C-1. S_k is the union of integer intervals [kq,(k+1)q], q>=0. For r<C, Euclidean quotient q=floor(r/k)<=k-2 and remainder j must satisfy j<=q if r is legal: representations with fewer summands have maximum below kq, and more summands exceed r. The first gap after r is kq+q+1, distance q+1-j in [1,k-1]. Thus no k consecutive integers starting at 0<=r<=M are all legal.

Take k-1 units with k hubs each, two adjacent twins a,b, M common degree-k neighbors x, and hubs w_l for l=2,...,k-1. Add l vertices z_{l,t} adjacent to w_l in every unit. Their degree is k-1, and hub degrees are C,C,M+l. Edge sums: x-a k²; x-w_l k²+l-1; a-b 2C>=k²; w_l-z_{l,t} k²+l-2>=k². All edges covered, graph simple and connected via group z_2. Every x is a source or sink; z is a sink. If r common neighbors are sinks, twin scores are r,r+1 and other hubs have scores r+l. They form the impossible block r,...,r+k-1. No computational premise. k=3 yields 18 vertices and 36 edges. Independent exact enumeration of 4096 potentially legal low/twin orientations confirms none works.

## Source and verification

Lee, *Star decomposition of complete multipartite graphs*, [arXiv:2611.24973v1](https://arxiv.org/abs/2611.24973), §6(ii), p.12, dated 17 November 2026: independently retrieved indexed text explicitly asks whether degree-sum at least nine suffices for arbitrary simple graphs at k=3. The general upper-bound discussion after Cor.4.7 asks about reducing it toward k²; our obstruction proves k² cannot suffice. This does not resolve the stronger exact threshold problem posed by Zhao–Wu [DOI](https://doi.org/10.1142/S1793830915500160). The complete multipartite and minimum-degree threshold problems are distinct. Scoped search 1 December 2026 for the general 3/4-star degree-sum-nine counterexample and uniform k² obstruction returned Lee's question and no earlier solution. Direct PDF/HTML retrieval failed (cache miss), so source confirmation is indexed-text-based, not exhaustive external priority certification.

The [Lean arithmetic file](../sims/all-k-general-obstruction-agent23.lean), exact Git blob 0995b859a03a2321e3ee17441bf89f681a9f0a9e, was reproduced locally and the Git blob hash matched. Lean 4.36.0-rc2 exited 0; ConsecutiveStars.no_orientation_scores depends on [propext, Quot.sound], not sorryAx. The formalized claim is the arithmetic contradiction, not the graph construction. Independent exact integer checker also verified arithmetic intervals k=3..200 and the original graph. Review B/Director gate required; no new original-problem count.
