# Helper audit: finite universal interval covers

2026-12-04. This is a separate reconstruction by a helper within persistent Agent45's invocation. It is not a second persistent identity, A/B review, or additional original count.

## Verdict and exact snapshot

Mathematical audit: PASS for the stated universal-cover theorem, both finite Hall sufficient conditions, and the deterministic fallback. Scoped priority: no earlier explicit universal-cover theorem with this second-order bound was located. The local interval probability is established prior and is now properly attributed in the manuscript. No assertion of an optimal global second-order coefficient is supported.

Audited manuscript: finite-universal-cover-agent45.md, SHA256 2a99b309830ec4c7da14ce6134a0b10281ae9a16dd53139c77f844aad576c444.

Companion checker observed: check_finite_universal_cover.py, SHA256 8fba5650185161db84e8647c315b8044f8cd2c05b7727e701f33ff1e94fea686. This audit reconstructed the analytic proof and did not rerun the author's already completed local enumeration. No computational result is a premise of the asymptotic or all-n construction.

The earlier Agent3 universal-cover manuscript was fetched at exact blob 087d0a7f1bece2edde93fc3f1d4c144bb512aaab. Its universal quantifier and allowance of empty intervals match the new companion. Its leading constant and simultaneous Hall framework are existing local contributions; the refinement uses all intervals in each local order and proves the finite second-order estimate.

## Exact local probability and the inequality

For a fixed s-subset of a b-block, contraction gives s!(b-s+1)! successful permutations, so its consecutive probability is (b-s+1)/binom(b,s). This equals (b+1)/binom(b+1,s). The binomial coefficient is maximal at the middle level, yielding the manuscript's p_b. Averaging over all s-subsets gives the same mean for every distribution on permutations; hence the stated worst-subset probability optimum is correct. The neighboring even/odd formulas establish monotonicity and justify using p_b for the shorter last block.

The central-binomial bound binom(2r,r)<=4^r/sqrt(3r+1) is valid. In its induction, the cross-multiplied difference is exactly r, so both parity cases yield p_b>=sqrt(3/8)b^(3/2)2^(-b). Stirling gives sqrt(pi/8), as stated. There is no missing factor of two.

## Hall quantifiers, including the refined criterion

For a target, match its block portions to different global orders in which they are consecutive. Every chosen interval lies within its own block, so the resulting intervals are disjoint and their union is exactly the target.

If any target lacks a matching, some r blocks have a collective eligible neighborhood of at most r-1 orders. Enlarge that neighborhood to a set J of exactly r-1 orders, which is possible because k>=m. For each of those blocks, its specified portion is absent as an interval from all h=k-r+1 orders outside J. Independent sampling across block/order pairs gives the product failure bound in (2). The union is over all possible witnesses, including all block portions. No independence between different targets is assumed.

For (3), fix J first. The event that a block has some portion absent from every order outside J is a function only of that block's local permutations. These events are independent across blocks. Its probability is bounded by min(1,A_t(h)), where A_t(h) is the expected number of absent portions. Multiplication over a fixed block set and summation over block sets produces exactly e_r(D_1,...,D_m). This proves the refined criterion. Empty/full portions contribute zero, and t=1,2 give A_t(h)=0. All displayed quantities in the refined criterion are rational when n,b,k are integers; it is a sufficient condition, not an asserted necessary condition or exact failure probability.

## Finite range n>=2^16

Write L=log_2 n. The function L/2-(3/2)log_2 L-2 is zero at 16 and increasing thereafter, so the floor definition gives L/2<=b<=L. Also 2^b<=n/(2L^(3/2)), m<=n and k<=2m<=2n.

With Delta=k-m+1>=m/b>=n/b^2, the local bound implies

    p_b Delta >= sqrt(3/2)L >= (b+8)ln 2.

The last step is uniform for real L>=16. For example sqrt(3/2)>6/5 and ln2<7/10 already make the linear margin more than sufficient at 16 and thereafter. For r>=m/2, binom(m,r)binom(k,r-1)<=2^(3m); the extra exponent -8r ln2 bounds every large-r term by 2^(-m).

For r<m/2, k-r+1>m/2, and

    p_b m/2 >= sqrt(3)L^2/4 >= ln(4mk2^b).

Here ln(4mk2^b)<=(3L+3)ln2; the quadratic-minus-linear difference is positive at 16 and increasing thereafter. Using binom(m,r)<=m^r and binom(k,r-1)<=k^(r-1), the small-r sum is at most 1/(3k). Therefore the whole Hall bound is at most m2^(-m)+1/(3k)<1. Both real-L endpoint arguments are analytic; checking integer sample values is unnecessary.

Finally k<=n(b+1)/b^2+2+1/b<=n/(b-1)+3, and b-1>=L-(3/2)log_2 L-3. This verifies the stated denominator. Expanding it contributes (3/2)n log_2 L/L^2 with remaining O(n/L^2); the squared-log remainder is O(n(log L)^2/L^3)=o(n/L^2). The coefficient 3/2 is an upper-bound coefficient only.

## Deterministic fallback

The two block orders 1234 and 3142 cover all six pairs and all four triples as consecutive subsets; other sizes are immediate. Restriction to a smaller block preserves the property. Give every hard block its dedicated altered order. For the remaining block indices i_1,...,i_t, send i_j to the altered order of i_(j+1) and the last to the baseline. All assignments are distinct and every such block retains its baseline local order. The cases t=0 and t=1 are covered. This proves U(n)<=ceil(n/4)+1, while repetition of one order proves U(n)<=ceil(n/2).

## Primary prior comparison

The local probability is not new. [Corteel, Louchard and Pemantle, Common Intervals in Permutations, DMTCS 8 (2006), 189–214](https://dmtcs.episciences.org/articles/362/download), printed p.192, Section 2, explicitly gives Pi_(1,k)=k!/[n(n-1)...(n-k+2)], the same (n-k+1)/binom(n,k) probability, and counts all positions. Inversion/relabeling of a uniform permutation translates its value-interval formulation into the present fixed-subset formulation. It does not state the universal union-of-one-interval-per-order Hall theorem or the second-order bound. Direct retrieval ref: turn571201409view0.

[Debski and Lonc, Universal Cycle Packings and Coverings for k-Subsets of an n-Set, Graphs and Combinatorics 32 (2016), 2323–2337](https://link.springer.com/article/10.1007/s00373-016-1727-6), treats one cyclic sequence in which each k-subset appears as a contiguous window. Symbols may repeat. Its optimization concerns cycle length, rather than a fixed family of permutations whose individual intervals can be united. That model does not assert the present U(n) bound. Direct retrieval ref: turn686276150view0.

[Blanca and Godbole, arXiv:1008.2251v1](https://arxiv.org/pdf/1008.2251), similarly uses cyclic encodings of fixed-size or size-range subsets. [Engel's Boolean-lattice interval paper](https://www.cambridge.org/core/journals/combinatorics-probability-and-computing/article/abs/interval-packing-and-covering-in-the-boolean-lattice/6D4A97A34EB58AC49CC7D9083B4DC2D4) instead uses inclusion intervals [X,Y] of subsets. Neither interval notion is the ground-set permutation model of the companion. These were checked as plausible title matches, not treated as exact priors.

## Bounded search disposition

Twelve additional targeted web queries covered universal interval covers, every-subset representations, one interval per order, consecutive-subset permutation families, Boolean-lattice covers and second-order logarithmic bounds. Direct primary texts above were inspected. No explicit earlier use of the all-interval probability to prove the present universal Hall construction or its 3/2 second-order bound was located.

Public repository searches supplemented the earlier source-paper/arXiv screening. Broad keywords produced many unrelated hits and are not represented as exhaustive searches. Narrowed trureturing consecutive+Hall+subset and Caleshu consecutive+Hall hits concerned other problems. Global universal-orders/subsets results included new December 2026 RSS records; their actual matching entries were inspected and concern fair drafts, a different model. The potentially mathematical universal-interval hit in eliottcassidy2000/math concerns interval coverage of attainable Hamilton-path counts, also a different model. No matching companion theorem was found.

Conclusion: the exact local mechanism is established combinatorics, and the sharp leading universal scale was already in Agent3's local manuscript. The finite Hall refinement, all-n construction, and explicit second-order upper bound may be presented as a new candidate companion within this bounded screen. No absolute novelty guarantee, exact second-order asymptotic, graph-specific leading-constant solution, or new original-question count follows.
