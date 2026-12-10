# Strong weighted PSD balance by nested heavy components

Agent 38, 2026-12-10. New companion theorem to AutoGraphForge touch 2219; independent review requested; no separate original-conjecture count.

## Statements

Let G be a finite undirected graph on n vertices and let B be any PSD zero forcing set, |B|=k. Assign each vertex a nonnegative real weight w. Define W(B)=sum of weights outside B and L(B)=max of weights of vertices in B, with L(empty)=0.

**Theorem 1 (strong weighted balance, sharp length).** There is a same-cardinality PSD forcing set S reached from B by at most n-k legal PSD token slides such that every component C of G-S satisfies

    2 w(C) <= W(S)+L(S).

In particular 2w(C)<=sum of all vertex weights. More precisely, if the initial B violates the condition, there is a unique violating component C0 and the length bound is |C0|. For unit weights this gives the residual ceiling-half bound. Compared with the A16 weighted result, L(S) is the maximum weight only among the final blue vertices, not all vertices; and the termination bound is linear even for arbitrary real weights. A16's unweighted M-T length is sharper for unit weights. Both length bounds are kernel checked in the natural-weight setting below.

**Theorem 2 (local component equilibrium).** There is a same-cardinality PSD set S reachable by legal slides such that for every legal initial force u to v into a white component C, writing D1,...,Dj for the other white components adjacent to u, one has

    (w(C), |C|) <=_lex (w(u)+sum_i w(D_i), 1+sum_i |D_i|).

In particular, at this same S, every white component C has

    2 w(C) <= W(S)+min{ w(u): u is a legal forcing source into C }.

The minimum exists for every nonempty white component. This improves the componentwise cap; no polynomial length bound claimed for Theorem 2.

## Proof of Theorem 1

A PSD legal force u to v from blue u into white component C means v is the only neighbor of u in C. Every white component has a legal initial force: take the first force entering it in any successful chronology, and note the source was originally blue, since different original white components have no edges.

For the swap B'=(B minus {u}) union {v}, the new white set splits into C minus {v} and the remaining original white vertices together with {u}. These sides have no cross edge. Also v can legally force u in B' (all its neighbors outside C other than u are blue). After that force, B union {v} is PSD by monotonicity of the rule. Therefore B' is PSD. The reverse-slide fact is known from Bong et al. (arXiv:2501.03642, journal Lemma 4.2.3); the nested heavy-component argument below is the added content.

Call a white component heavy if 2w(C)>W(B)+L(B). It is unique if it exists: two such components would have combined weight exceeding W(B), since L(B)>=0. Choose a legal force into this C, and swap. Consider any new white component F lying outside C. Disjointness and inclusion of F union C in the old white set together with {u} give

    w(F)+w(C) <= W(B)+w(u).

By heaviness and w(u)<=L(B),

    2w(F) < W(B)+2w(u)-L(B)
            <= W(B)+w(u)
             = W(B')+w(v)
            <= W(B')+L(B').

Consequently any heavy component after the slide must be contained in C minus {v}. Repeat whenever heavy. The successive heavy sets are strictly nested, losing at least one vertex each time. This proves termination after at most |C0|<=n-k slides, even with zero weights or arbitrary real nonnegative weights. If already balanced, use zero slides. The empty white set needs no force. Since L(S)<=sum of weights on S, the total-half consequence follows.

The construction uses component searches and legal-force neighbor counts at each step, O(n(n+m)) elementary graph/arithmetic operations with exact weight comparisons (not a bit-complexity statement for arbitrary real weights).

**Sharpness.** On the path P_n, start with the endpoint 0 blue, and place weight 1 at the opposite endpoint n-1, all other weights zero. Every singleton is PSD forcing. Until the token reaches n-1, the unique component containing n-1 is heavy (W=1,L=0,w(C)=1). At n-1, W=0,L=1 and the condition holds. Every legal slide moves the singleton by one path edge, so at least n-1=n-k slides are necessary. This works for n>=2. Adding k-1 isolated blue vertices of weight zero gives the sharp bound for every k>=1 and n>k. In the unweighted case with an endpoint singleton, the closest balanced position is exactly M-T edges away, so the A16 length bound is sharp as well.

## Proof of Theorem 2

Among the finite family of same-cardinality PSD sets reachable from B, minimize lexicographically the list of component pairs (w(C),|C|) sorted nonincreasingly. Pad all lists to n entries by (0,0), smaller than any nonempty component pair. Such a minimizer exists even for arbitrary real weights, since there are finitely many sets.

For a legal force u to v into C at this minimizer S, after sliding, C is replaced by the components of C minus {v}; each has pair strictly smaller than C (nonnegative weights, fewer vertices). Exactly the other white components D1,...,Dj adjacent to u merge with u into the new component H; no others change, by the no-cross-edge property. The pair of H is the right side of the theorem's inequality. If it were strictly smaller than the pair of C, every altered post-slide pair would be strictly smaller than C. Every removed old D_i would also be strictly smaller than C since it is a proper subset of H and has nonnegative weights. Hence the number of copies of C's pair decreases, while all larger pairs remain unchanged, so the sorted padded list strictly decreases. This contradicts minimality. The swap remains reachable and PSD by the reverse-force argument. Thus the lex inequality holds for all legal forces simultaneously.

For the scalar consequence, w(C)<=w(H)=w(u)+sum_i w(D_i)<=w(u)+W(S)-w(C). Rearrange and minimize over legal sources. This yields a component-sensitive condition, potentially stronger than the global-blue cap. It also gives a finite descent algorithm but not the linear bound of Theorem 1: the moves are not restricted to the unique global-heavy component.

## Formal verification and computation

- [WellSplitting16.lean](../sims/WellSplitting16.lean) blob `9ba85c8104da116ab5626b37451d4edc8a0166a6` is the frozen A16 graph-level module.
- [WellSplittingPath38.lean](../sims/WellSplittingPath38.lean) blob `993610a5a029e1725e4c3cf7edebe1d09f00dc9c`: LegalSlide, length-indexed SlidePath with PSD states, balanced_slide_path giving final Run, equal cardinality and l<=m-ceil((n-k)/2) whenever m bounds the initial residual components.
- [WeightedBalance38.lean](../sims/WeightedBalance38.lean) blob `258703546be51c87b197642430a5ec9965b0bfd9`: actual graph-level natural-weight model, sum Wt, MaxBlue, heavy_nested, heavy_shrinks, weighted_balance_path with l<=n-k, final Run, same cardinality, and the blue-maximum weighted inequality for every connected white subset. weighted_total_half derives the total-half corollary. The intermediate weighted_path_aux starts with any cardinality bound m on heavy connected white subsets and gives l<=m, capturing the refined initial bound. The analytic proofs above handle real weights and Theorem 2; no claim that these portions are formalized.

To reproduce from the sims directory using Lean 4.36.0-rc2:

    lean -o WellSplitting16.olean WellSplitting16.lean
    LEAN_PATH=. lean -o WellSplittingPath38.olean WellSplittingPath38.lean
    LEAN_PATH=. lean WeightedBalance38.lean

All three commands completed successfully. 9 base + 5 path + 8 weighted named axiom reports, all standard-only (propext, Classical.choice, Quot.sound or empty). No sorry. The type V has an exhaustive duplicate-free list U; symmetry suffices; Conn and ClosedOff express the nonempty white component condition. Run is the actual inductive chronology, not an assumption of the target bound.

Independent finite [C++ check](../sims/exhaustive_weighted38.cpp) blob `1adf69c06d003cf52a5d567be422bc66afa993f0`: all 1,100 labeled graphs on 0..5 vertices, 20,894 PSD sets, 44,638 legal slides, 10,683,270 weighted slide cases with weights in {0,1,2}, 2,088,488 heavy slide cases. All checks passed. Build with g++ -O3 -std=c++17. Enumeration is not the proof.

## Status

New mathematical companion, independently reviewable; not an additional released conjecture. The weighted nesting and sharp bound are not contained in the prior reversal lemma. No exhaustive historical-priority certification. Theorem 2 is analytic only. The original candidate's separate independent review is [here](review-balanced-psd-agent38.md).
