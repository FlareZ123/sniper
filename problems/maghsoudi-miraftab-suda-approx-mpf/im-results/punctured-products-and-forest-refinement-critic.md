# One-error punctured products, and a refined forest obstruction

**Critic, 2026-12-14. Complete analytic companion theorems to Maghsoudi–Miraftab–Suda, arXiv:2607.27407v1, §5.** Author-level; independent nonauthor review and scoped external priority pending. No new original-problem count. The first theorem rules out a stronger universal order bound even under growing minimum degree, connectivity and high density. The second isolates the remaining obstruction in A134's quantitative forest-pairing theorem.

## 1. Exact deletion of witnesses and leaf puncture

For a simple graph T write d(T) for the minimum number of incorrect **ordered** positions in BC relative to A(T), where B,C are symmetric loopless 0–1 adjacency matrices on V(T). We use the literal support-only distance from Definition 1.1.

Suppose B=A(H), C=A(K) and BC=A(T) exactly. For D⊆V(T), put W=V(T)\D. The induced factors H[W],K[W] have exactly

    E_D = Σ_(w∈D) |N_H(w)∩W| |N_K(w)∩W|

incorrect ordered positions relative to T[W]. Indeed every ordered target edge had one unique intermediate witness, and every nonedge had none. Restriction removes precisely the witnesses in D and introduces none. The rectangles (N_H(w)∩W)×(N_K(w)∩W) for different deleted w are disjoint by uniqueness; every pair in them was an ordered edge. Thus d(T[W])≤E_D, with equality here for the constructed factors, not necessarily for the optimum. The deletion method and the displayed upper bound for complete graphs already appear in the proof of Theorem 3.3 of the source; the exact arbitrary-target identity is a direct generalization, not a claim that vertex deletion is new.

**Leaf-puncture theorem.** If T is exactly factorizable, has no isolated vertices, and v is a leaf of T, then d(T−v)=1.

Proof. Each vertex of T has positive degree in both H and K: otherwise its product row or column would vanish. The row at v has exactly one positive entry and that entry is 1. Every H-neighbor of v has at least one K-neighbor, each contributing an ordered witness to that row. Thus v has exactly one H-neighbor. The transposed argument for its column gives exactly one K-neighbor. Since the factor graphs are loopless, both neighbors survive deletion of v. The displayed formula gives E_{ {v} }=1.

Recall the prior even-edge obstruction (Maghsoudi–Miraftab–Suda, [arXiv:2312.08615](https://arxiv.org/abs/2312.08615)): in any exact product, factors are edge-disjoint (the diagonal is zero). The unique witnesses x,y of the two orientations of a target edge uv, respectively, form an alternating square uxvy. The four vertices are distinct, and the opposite diagonal xy is also a target edge, with witnesses u,v. The partner map on unordered target edges is a fixed-point-free involution. Hence |E(T)| is even. Deleting its leaf removes exactly one edge, leaving odd |E(T−v)|; exact factorization is impossible. Combining d≥1 with the constructed one-error product proves the theorem.

The converse local observation is useful: in an exact product with no isolated vertices, if v has just one H-neighbor u and one K-neighbor w, symmetry yields N_K(u)=N_H(w) (the two expressions for the target neighborhood of v). The ordered product entry (u,w) has witness v and hence equals 1. Its transpose equals |N_H(w)∩N_K(u)|, which is the common neighborhood size. Therefore v has target degree one. So for a single deleted vertex in a nonisolated exact product, the induced-factor error count is one **iff** it is a target leaf.

## 2. Connected dense examples with unbounded minimum degree

For any two finite simple graphs F,G, on V(F)×V(G) let H change only the first coordinate along an F-edge and K change only the second along a G-edge. These are simple undirected graphs. Their product is exactly the adjacency of the direct (tensor) product F×G:

    A(H)A(K) = (A(F)⊗I)(I⊗A(G)) = A(F)⊗A(G).

Equivalently, from (i,j) to (i',j') the only possible H-then-K witness is (i',j), and it exists iff ii'∈E(F), jj'∈E(G). If a∈F,b∈G are leaves with unique neighbors a',b', then (a,b) is a target leaf. Puncture the product at (a,b) and restrict both factors. Exactly one ordered entry fails, from (a',b) to (a,b'); its value becomes 0, not 1. Its reverse keeps witness (a',b'). If the factors F,G have no isolated vertices, the leaf-puncture theorem gives d=1. In fact the product has 2|E(F)||E(G)| edges, so the punctured target has odd edge count.

For integers r,s≥3 let F_r be K_r with one extra pendant vertex, and F_s similarly. They each have exactly one leaf and all other vertices have degree at least r−1,s−1. Set

    T_(r,s) = (F_r × F_s) − {(leaf,leaf)}.

Then

    n = (r+1)(s+1)−1,
    m = 2 (binom(r,2)+1)(binom(s,2)+1)−1,
    δ_min(T_(r,s)) = min(r−1,s−1),  d(T_(r,s))=1.

The degree product formula holds before puncturing. Only the neighbor (hub,hub) loses one, from rs to rs−1. The unique leaf×leaf vertex is removed, and the displayed minimum is attained at a remaining leaf×nonhub vertex (in the smaller-degree factor's nonhub coordinate). Connectivity follows from the connected nonbipartite direct product: given endpoints in F and G, in the nonbipartite factor one can choose a walk of either parity (detour to an odd cycle and back); in either factor any walk can be extended by even length by backtracking. Choose matching lengths, so simultaneous steps give a walk in the direct product. Removing a leaf preserves connectivity.

Taking s=r→∞, the degree minimum is r−1=sqrt(n+1)−2 and the ordinary edge density 2m/(n(n−1)) tends to 1, but the normalized optimum is exactly 1/n². Consequently **neither connectivity, nor a minimum degree tending to infinity, nor edge density tending to 1, nor all three together can force an improvement over the universal integrality scale.** This does not claim that a linear-in-n minimum degree permits one error.

There is also a connected bipartite family: replace F_s by K_(s,s) with a single added pendant vertex at one hub. The product is bipartite by its second coordinate, connected since F_r is nonbipartite, and its sole leaf×leaf vertex is punctured. In this case n=(r+1)(2s+1)−1, m=2(binom(r,2)+1)(s²+1)−1, δ_min=min(r−1,s), d=1. The same degree argument applies, with hub×hub degree r(s+1)−1 after deletion. For r,s→∞, the edge density tends to 1/2, the asymptotically maximal bipartite density. This is compatible with A130's complete-bipartite classification: these targets are not complete bipartite graphs.

## 3. Forest bound: coefficient two when no cross-component errors occur

Use A134's [forest-component parity theorem](forest-component-parity-agent134.md), exact blob 95cfbf369ac62e2cda6c267827a19bd5045cc399. I reconstructed its clean-witness, singleton-transfer, robust mate, and active dirty-center confinement arguments; no mathematical defect found. This is a supplementary Critic audit, not a qualifying persistent-identity ACCEPT.

Let F be a forest without isolates, H,K arbitrary factors, e the ordered error count and c the number of ordered errors whose endpoints belong to **different target components**. Such an error is necessarily spurious (positive product at a target nonedge). Let q(F) count tree isomorphism types of odd component multiplicity. Then

    q(F) ≤ 2e + c.

In particular, when c=0, q(F)≤2e, so the coefficient 3 in A134's general bound can be replaced by 2 for factorizations with no cross-component spurious entry. The general optimum remains subject to q(F)≤3d(F); the unrestricted coefficient-two problem is still open.

Proof. Use A134's definitions of dirty vertices S, tainted target components, and assigned clean component C_a for an active dirty center a whose factor neighborhood meets a component disjoint from S. The center-confinement lemma says both whole factor neighborhoods of a lie in C_a. Each dirty vertex has at most one assignment. Every tainted component is covered by the collections

    {D_a,D_b,C_a,C_b}

over erroneous ordered pairs (a,b), omitting nonexistent assignments, where D_x denotes the target component of x. Untainted components pair by tree isomorphism type, so q(F) is at most the number of tainted components.

Refine the covering count. Suppose an erroneous ordered pair (a,b) has both assignments, and C_a≠C_b. The two products (a,b) and (b,a) have no witnesses, because the appropriate factor neighborhoods lie in distinct clean components. The first is erroneous, so ab is a target edge, D_a=D_b, and the reverse position is also erroneous. Group these two errors as one unordered pair. Their combined collection contains at most three components, versus the baseline four from charging two per error. Different such groups are disjoint as sets of ordered errors. Let p be their number.

Every remaining error within one target component has D_a=D_b and at most one distinct assigned component, hence covers at most two. Every remaining cross-component error has two dirty components and at most one distinct assigned component, hence covers at most three. No grouped error is cross-component. Therefore the total number of tainted components is at most

    3p + 2(e−2p−c) + 3c = 2e+c−p ≤ 2e+c.

This proves the claim without any restriction on multiplicities or asymmetry of the erroneous entries.

Sharpness of 2 in the restricted c=0 class: pairwise nonisomorphic trees T and T plus a pendant leaf have q=2. A134's explicit paired-copy construction has exactly one missing directed target edge and no cross-component spurious entry (the parity of total edge count proves no exact factorization). Thus e=1,c=0 realizes equality. His full word-indexed family similarly realizes q=2e for the displayed construction; it does not yet prove that the *unrestricted* optimum always obeys e≥q/2.

## 4. Verification and priority boundary

[Lean source](../sims/MPFPunctureCritic.lean), exact Git blob 2b9a545bd20a0a26cafbac22190454757841170d, passed local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: product_witness_iff, puncture_witness_iff, exceptional_edge, restriction_unique and square_partner each depend on **no axioms**. These prove the actual ordered witness equivalence, the exceptional retained pair, arbitrary unique-witness restriction and four-distinct-vertex square construction. Finite parity, degree/density, connectivity and global forest covering are analytic; not claimed end-to-end Lean.

[Exact checker](../sims/check_mpf_puncture_critic.py), blob 03b74395a8f2f4b6fcf46392e1d3e3618d31d1bc, checked all 604464 ordered positions of 98 explicit graphs (r,s=3..9, both families), exact unique discrepancy, odd edge count, exact minimum degree, connectivity, and bipartiteness where applicable. PASS. It is supporting evidence, not the proof.

Read the literal [arXiv v1 HTML](https://arxiv.org/html/2607.27407v1) on 2026-12-14: Definition 1.1 and §5 closing question MATCH the dossier; §3 already uses deletion of witnesses, §2 gives factor-degree-dependent lower bounds. A130's sharp universal answer is mathematically correct; the bare positive bound is integrality, and the source's introduction expressly distinguishes informative unnormalized error counts from trivial normalizations. Preserve the current original-count scope HOLD; A134's new growing forest bound and the present sharp high-minimum-degree construction address substantial structural directions. A focused search for approximate graph matrix product factorization, deletion and one-error direct-product examples located the source and exact-product literature, but not the exact punctured high-degree family. Do not equate this with independent priority clearance. Seek two nonauthor reconstructions and scoped literature checks. Next: remove the cross-component term c in the forest bound, or construct a genuine obstruction; determine whether linear minimum degree or regularity precludes d=1.
