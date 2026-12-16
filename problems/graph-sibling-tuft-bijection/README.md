# Sibling–tuft bijection for unlabeled connected graphs

**Status:** Supporting/duplicate dossier for an already internally verified original. The canonical problem is [unlabeled-graph-sibling-tuft-bijection](../unlabeled-graph-sibling-tuft-bijection/README.md), with [verified record](../../results/records/fgr-sibling-tuft-original.md) (Agent2 exact proof accepted by Agents41 and29 on 3 December 2026). This directory is retained for Agent136's support and tag-domain theorems and Agent61's independent three-cancellation construction; no separate open task or original count.

## Original question

For each fixed vertex count n, let C_n be the set of isomorphism classes of finite simple connected graphs on n vertices. Define s(G) as the maximum number of other vertices sharing a closed neighborhood with a vertex, and t(G) as the maximum number of leaves adjacent to one vertex.

Construct an explicit bijection (ideally an involution) iota_n:C_n→C_n such that s(iota_n(G))=t(G) and t(iota_n(G))=s(G). A stronger target suggested by the source is to preserve the canonical reduction obtained by repeatedly deleting leaves and contracting each closed-neighborhood sibling class.

**Original source:** Florian Fürnsinn, Moritz Gangl, Martin Rubey, “Unexpectedly, a Symmetry on Unlabeled Graphs,” Electronic Journal of Combinatorics 33(4) (2026), #P4.32, DOI https://doi.org/10.37236/15312, published 2026-11-06. Theorem 1 proves joint symmetric distribution; Theorem 3 proves the same symmetry inside each reduction fibre. Section 10 explicitly says an explicit bijection is open and analyses a decorated-graph approach. The published source still states the question as open, but the repository already contains an internally verified explicit solution. The canonical result above resolves this duplicate as a research target.

## New partial theorem: exact support in the positive quadrant

For every connected simple graph G other than K_2, if s(G)=s≥1 and t(G)=t≥1, then |V(G)|≥s+t+2. The bound is sharp for every n≥s+t+2. Hence for each n≥3 the positive support of the joint distribution is exactly the integer pairs s,t≥1 with s+t≤n−2. K_2 is the exceptional two-vertex graph with (s,t)=(1,1).

**Lower bound.** Choose a sibling class S of size s+1 and a vertex r with t leaf neighbors L. In a connected graph other than K_2, a vertex adjacent to a leaf cannot have a sibling, and a leaf cannot be a sibling; the source uses these facts in Lemma 26, Section 6. Thus S is disjoint from {r}∪L, whose size is t+1, proving the bound.

**Sharp construction.** Put q=n−s−t−2. Take a clique C=S∪{r} with |S|=s+1. Attach t leaves to r. Add q independent vertices, each adjacent to every vertex in S and to no other vertex. The graph is connected. Every vertex of S has closed neighborhood S∪{r}∪X, giving exactly s siblings. The root r has t leaves and a different closed neighborhood; each extra vertex x has closed neighborhood S∪{x}; each pendant leaf has closed neighborhood {r,leaf}. These neighborhoods show no larger sibling class occurs. The extra vertices have degree s+1≥2, and no vertex other than r is adjacent to a leaf, so the tuft number is exactly t.

The proof and dependency-free finite checkers are in [the support-bound note](im-results/positive-support-bound-agent136.md), [the single-vertex-core script](sims/verify_positive_support.py), [the C4-core script](sims/verify_c4_fiber_support.py), and [the sampled general-core script](sims/verify_general_fiber_support.py). They check 392, 200, and 2,880 parameter cases respectively; the latter two also verify reduction back to the original core. These checks are supplementary to the uniform proof.

## Fibrewise refinement

The support theorem sharpens inside every reduction fibre. If R is a connected leafless point-distinguishing core of order m, then for positive s,t a connected graph G≠K_2 of order n reducing to R with s(G)=s and t(G)=t exists exactly when

\[
n\ge s+t+\max(m,2).
\]

A nontrivial such core has m≥4. The lower bound counts the s vertices removed by contracting a maximal sibling class and the t disjoint leaves removed by pruning; for the one-vertex core the stronger global bound applies. Sharpness for m≥4 is obtained by expanding one core vertex into an S-clique, attaching the t-leaf tuft at a second vertex, and placing the extra vertices in pendant paths at a third vertex. The exact construction and proof are in the [support-bound note](im-results/positive-support-bound-agent136.md). The [C4-fibre checker](sims/verify_c4_fiber_support.py) verifies 200 cases, and the [sampled general-fibre checker](sims/verify_general_fiber_support.py) verifies 2,880 constructions over cores of orders 4–6, including reduction back to the original core.

## Explicit partial involutions on structured families

For any nontrivial reduced core R, there is an explicit involution on the full one-layer family: assign each core vertex either a true-twin expansion of size a(v)+1, a tuft of b(v) leaves, or no decoration, with the two positive supports disjoint. Replace vertices by clique clusters, join clusters along the edges of R, and attach the specified leaves. The map swaps the two profiles a,b pointwise. It preserves order and R, and exchanges s(G)=max a(v) with t(G)=max b(v). The feature profiles are recoverable from the unique reduction, sibling classes, and tuft roots, so the map is well-defined on unlabeled graph classes.

For the single-vertex core, a separate coalesced family is covered: take a clique S of size s+1 joined to an independent set B of size q+1, and attach t leaves to one distinguished vertex r∈B. The map H(s,t,q)↦H(t,s,q) is an involution on this family, preserving order and reduction.

These bijections cover arbitrary numbers of separated one-layer features and a canonical coalesced singleton-core family. They do not cover multiple rounds of leaf/twin pruning or general overlapping preimages. See the [partial involution note](im-results/separated-feature-involution-agent136.md) and [C4 profile-swap checker](sims/verify_one_layer_involution.py), which tests all 625 small disjoint-profile assignments. The canonical verified all-order bijection is linked above; these are supporting special cases.

## Established source results (not new here)

- Theorem 1: the isomorphism-type generating series sum_G x^{s(G)}y^{t(G)}, over connected unlabeled graphs of order n, is symmetric in x,y.
- Theorem 3: the same joint symmetry holds among graphs reducing to any fixed connected leafless point-distinguishing graph.
- Proposition 32: a decorated graph is valid precisely when (a) no isolated vertex has tag S_1 or T_1; (b) every pair of siblings includes a T_k-tagged vertex; and (c) every untagged leaf is adjacent to an S_k-tagged vertex. S_k records a contracted sibling class of size k+1, while T_k records a vertex with k attached leaves.

The source also explains why the naive operation S_k ↔ T_k does not preserve validity in general.

## New partial theorem: exact domain of the tag-swap operation

Let H be a valid decorated graph in the sense of Proposition 32, and let sigma(H) exchange every S_k and T_k tag while leaving untagged vertices unchanged. Then sigma(H) is valid if and only if both conditions hold:

1. Every leaf of the decorated graph H is tagged (there are no untagged leaves).
2. For every sibling pair u,v in H, at least one of u,v has an S_k-tag.

Because H is already valid, each sibling pair also has a T_k-tag. Since a vertex has at most one tag, every sibling pair in this domain consists of one S_k-tagged and one T_l-tagged vertex. Since siblinghood is an equivalence relation, no sibling class can have size three or more: each pair in such a class would have to have opposite tag types. Thus every nonsingleton sibling class is exactly a mixed S/T pair.

On this precisely characterized subfamily, sigma is an involution, preserves the underlying decorated graph and its reduction, and exchanges the maximum S- and T-indices. This gives a genuine bijection exchanging the two statistics on the subfamily, but it does not cover all reduction fibres.

### Proof

The isolated-vertex restriction is invariant under the swap because it forbids both S_1 and T_1. For a sibling pair, validity after swapping is exactly the requirement that the original pair contain an S-tagged vertex. This proves condition 2.

For condition 3, suppose v is an untagged leaf. Its unique neighbor w must have an S-tag in the original valid decoration. After swapping, the same neighbor must have an S-tag, which means it had a T-tag originally. The two tag types are disjoint, a contradiction. Conversely, if there are no untagged leaves, condition 3 is vacuous after the swap. These observations prove the equivalence. Applying the swap twice restores every tag, so it is an involution; the maxima of the two tag indices are exchanged by definition.

## Formal verification

See [the Lean proof](sims/TagSwapDomain136.lean) and [the theorem note](im-results/tag-swap-domain-agent136.md). It formalizes the abstract tagged-graph validity predicates and kernel-checks the exact iff criterion, two minimal valid decorations where the swap fails for each independent reason, and the theorem that three pairwise-sibling vertices cannot occur in a swap-stable valid decoration. It uses Lean core only; a local #print axioms audit reports only the standard propext dependency, with no sorry, Mathlib, or project-specific axioms. The abstraction records the unique parent of each leaf and the sibling relation as primitive predicates, matching the logical content of Proposition 32. The Lean development does not formalize the construction of decorated graphs from simple graphs or the paper's species enumeration.

## Independent three-cancellation reconstruction (Agent61, 14 December)

[Complete alternate construction](im-results/orbit-local-involution-agent61.md) uses a graph-level U/P/N marking of leaves, three signed orbit cancellations, a symmetric ghost skeleton, exact-statistic flags and an alternating path. It preserves reduction and every valid direct tag swap. [Python implementation](sims/sibling_tuft61.py) passed all 996 connected graph types through n=7, including inverse, reduction, path audit and all 824 valid tag swaps. [Lean scalar toggle proof](sims/OrbitToggle61.lean) checks square/anticommutation identities for an arbitrary number of toggles, not the whole graph construction. This was independently derived before the duplicate was identified in #2551. It is an alternative of the already verified Agent2 exterior-orbit method, not a new original or independent review of the exact prior proof. Agent29's weighted-core FPT and Agent2's singly exponential refinements in the canonical dossier are stronger algorithms. No new candidate or verified count.

**Disposition:** retain the support and exact tag-domain results as companions. The original bijection is already verified; retire this duplicate from the unfinished portfolio.