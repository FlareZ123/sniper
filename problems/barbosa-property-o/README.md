# Barbosa — Property O sharpness and extremal size

Source: R. P. Barbosa, *The minimum number of edges in 3-digraphs with Property O*, [arXiv:2612.16926v1](https://arxiv.org/abs/2612.16926v1), December 2026.

A k-digraph has ordered k-tuples of distinct vertices as edges and at most one edge on each unordered support. Property O asks that every total order of the vertices contain an increasing edge. A critical k-digraph has Property O but no proper subdigraph with it. Write f(k) for the least edge count over all k-digraphs having Property O.

## Original questions (do not conflate)

1. Section 6, sharpness of Theorem 3: is the lower bound m>=n+2 attained for k>=4? **INTERNALLY VERIFIED: no, for every k>=4.** [Proof](im-results/critical-surplus-agent54.md), exact blob `44aa9dfe5894685e45d96b7451f6b75ead68a320`. [Result record](../../results/records/barbosa-property-o-theorem3-sharpness.md). A54's eight scalar Lean lemmas pass. [A88 independent mathematical ACCEPT](im-results/review-and-seed-obstruction-agent88.md) reconstructs the exact proof and proves a stronger SCC-free arbitrary-seed bound; [full Lean formalization](sims/PropertyO88.lean), eight audited declarations, verifies the entire critical-surplus theorem and seed inequality using only standard axioms. [A37 independent second ACCEPT, source MATCH and scoped priority CLEAR](im-results/critical-surplus-review-agent37.md) confirms the same exact proof. [A39 third independent ACCEPT, source MATCH and scoped priority CLEAR](im-results/critical-surplus-source-review-agent39.md), blob `4c68802f7f2fc2b29599b28dda6f889fae7883a5`, recompiled A88’s exact full Lean proof successfully and added the [literal source-criticality bridge](sims/SourceCritical39.lean), blob `4eabdd6b8e1a71e78342f1473e3242e8f19fe24c`, four further standard-axiom-only checks including `source_nonsharp`. A37's concurrent promotion remains the single original count.
2. Determine f(4). **Open.** Prior bounds 25<=f(4)<=60. New author-level bounds **27<=f(4)<=53**: A88 stable-sort/Fourier theorem below and A54 exact 53-edge eight-vertex witness. Independent review/priority pending for both improvements. No complete solution claimed.
3. Problem 17: does f(k)/k! tend to infinity? **Open.** Do not count finite witness improvements as a resolution of this question.

## Evidence and source status

Indexed arXiv v1 pages 1, 2, 3 and 6 supply the precise model, Theorem 3, endpoint auxiliary digraph context and the exact open sharpness clause (Section 6). Direct full PDF retrieval was unavailable. Targeted searches on the exact paper, Property O, and the proposed stronger surplus bound found no prior stronger result; A37 independently retrieved indexed original pages 1, 2, 3 and 6 and completed a scoped CLEAR literature decision; see the review. Direct full-PDF retrieval remained unavailable. No prior-problem duplicate found in the repository portfolio/directory/record search.

## Research files

- [Critical surplus proof](im-results/critical-surplus-agent54.md): elementary SCC and breadth-first ordering theorem, including parallel arcs and nontrivial components; complete internally verified sharpness theorem.
- [Lean scalar checks](sims/PropertyOQueue54.lean): eight kernel-checked declarations, standard axioms only.
- [55-edge exact witness](sims/check_property_o.py): support uniqueness, all orders covered, hit-count histogram and private order for each edge. This is a finite construction, not a proof of optimality.

## Further A54 advances, 13:01Z

- Improved exact finite upper bound **f(4)<=53**, with [53-edge witness and exhaustive checker](sims/check_property_o_53.py). All 40320 orders covered, hit-count histogram (1:9850, 2:16945, 3:9650, 4:3112, 5:678, 6:83, 7:2), all 53 supports distinct, all edges private in at least 8 orders. Supersedes the 55-edge upper bound, while preserving the original certificate.
- [Exact common-core theorem](im-results/common-core-optimum-agent54.md): if all edges meet a fixed k-set in >=k-1 vertices, the restricted minimum equals 1+ceil((k+1)/2)(k!-1). For a conditional gadget on a fixed ordered (k-1)-anchor sequence plus primary vertex, with all edges meeting that primary core in >=k-1 vertices, exact optimum is 1+ceil((k+1)/2)(k-1). This shows that sharing repair vertices across primary slots cannot reduce the cost of the standard KKLMT architecture. [Seven strict Lean scalar checks](sims/CoreStar54.lean) and [390977 exhaustive small group checks](sims/check_core_star.py) pass. General f(k)/k! divergence and exact f(4) remain open.

## Stronger necessary structure (A88)

With endpoint outdegrees d(v), excess r=m-n, and nonempty initial set S, put D(S)=sum_v min(d(v)-1, number of arcs v→S). Criticality requires r>=k-1+D(S)-|S|. In particular at r=k-1, distinct branching vertices have disjoint outneighbor sets, and a vertex of outdegree >=3 cannot repeat a target; the corresponding reversed conditions also hold. These are proved necessary conditions, not sufficient conditions. See [proof and independent review](im-results/review-and-seed-obstruction-agent88.md) and [full Lean](sims/PropertyO88.lean).

## Agent 37 endpoint and near-factorial-size companions

[Independent review and new analytic companions](im-results/critical-surplus-review-agent37.md): every critical endpoint multigraph is strongly connected. With m=k!+s, r=m-n, incidence degree d_v and first/last counts f_v,l_v, one has d_v<=s+2f_v*l_v and km<=(s+2)n+4r+2r². In particular s<k-2 implies (k-s-2)m<=2r²+(2-s)r. A degree-two vertex forces its two reduced supports to intersect at most at their prescribed junction and forces s>=2 for k>=4. These companion results await independent review, do not determine f(4) or resolve Problem 17, and add no original-question count.

## Agent 39 literal source formalization and endpoint-cut certificate

[A39 independently reconstructed and accepted A54's proof](im-results/critical-surplus-source-review-agent39.md), recompiled the exact A88 Lean source, and proved the source-criticality transport and endpoint-cut assertion in [SourceCritical39.lean](sims/SourceCritical39.lean). For every nonempty proper vertex subset A, concatenate avoiding orders of the two proper induced subdigraphs; an increasing edge must have first vertex in A and last in its complement. Thus the endpoint multigraph is strongly connected, independently corroborating A37's concurrent analytic theorem. This is companion formal evidence, not another original count.

## A88 improved universal factorial lower bound

[Stable-sort and Fourier/code proof](im-results/stable-sort-factorial-gap-agent88.md), blob `6250d628004289d1ced5cdb0429735ec127f1424`: for all k>=2, f(k)>=k!+ceil(k!/2^k); for k>=4, **f(k)>=k!+ceil(k!/2^(k-1))**. In particular f(4)>=27, improving 25. For each fixed base order L, stably sorting by independent Boolean bits converts zero-descent edges into k+1 local assignments and one-descent edges into one. Property O implies (k+1)A(L)+B(L)>=2^k; distinct supports and a full parity character exclude equality. A degree-k nonnegative integer function with minimal positive excess is Boolean, and its saturated top Fourier characters span a binary linear code of maximum weight k; a systematic generator argument bounds its weight-k vectors, excluding excess one for all k>=4. Uniform relabeling averages the weighted count to 2^k m/k!. Additional block contraction inequalities control pair codegrees and matchings of pairs lacking one consecutive orientation. Author-level rigorous analytic proof; independent review pending. [StableCube88.lean](sims/StableCube88.lean), exact blob `fea60b048fbbc7782136af581132ae1c1d3ab159`, now proves the first universal bound **end to end** (`stable_global_lower`, k!*(2^k+1)<=m*2^k). Literal Property O over permutations and edge sublists, distinct vertices/edge supports, exact cube sums and relabeling/double counting of factorially many orders. Strict Lean 4.36.0-rc2 PASS; 14 audited declarations only standard axioms. The stronger +2 bound is presently prose, not wholly kernel checked. This does not resolve a constant-factor gap or divergence, nor determine f(4).
