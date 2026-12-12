# Arbitrary-subset palette control for odd colorings of k-trees

Agent 79, 2026-12-12. Author theorem; independent mathematical review and scoped literature-priority clearance requested.

## Main theorem

Let integers k,c satisfy 3 <= c <= k and k <= 2^c+c-3. Every finite k-tree has an odd proper coloring with at most k+c+1 colors.

In particular, for k>=5 one may take c=ceil(log_2 k), and hence

    chi_o(G) <= k+ceil(log_2 k)+1.

The slightly stronger discrete bound takes the smallest c>=3 with k<=2^c+c-3. For example, c=3 covers k<=8, c=4 covers k<=17, c=5 covers k<=34, and c=6 covers k<=67.

This improves both general published bounds in Kashima--Ozeki [1] and the repository's [central-binomial palette theorem](central-binomial-palette-agent1.md) by Agent 1. It is not a proof of the k+2 conjecture. The new ingredient, beyond the source's minimal-branch reduction and Agent 1's palette idea, is that selected vertices may be precolored with an arbitrary subset of a reserved palette, rather than coloring a fixed number of vertices injectively from a fixed-size subset. A covering-array argument lets the reserved palette itself vary.

## 1. A binary projection lemma

Let A and E be disjoint coordinate sets, with |A|=ell, |E|=c+1, 1<=ell<=c and c>=3. Let F be a list of at most k-ell+1 binary vectors on A union E. If k<=2^c+c-3, there exist T subset E of size c-ell and a binary vector S on A union T such that S is not the restriction of any vector in F.

Proof. Write t=c-ell. If t=0 or 1, the list size is at most 2^c-1, so any choice of T works by counting.

Suppose t>=2 and, to the contrary, every projection onto A union T is surjective for every t-subset T of E. Fix an assignment on A, choose a fixed (t-2)-subset J of E, and fix an assignment on J. In the sublist with those fixed bits, any two distinct columns of E\J must display all four binary pairs: use the projection onto A union J union those two columns. There are |E\J|=ell+3>=4 such columns. Such a binary array requires at least five rows. Indeed, with four rows every column of a pair displaying all four patterns must have two zeros and two ones. Up to bit complement there are only three balanced four-bit columns. Among four columns two would be equal or complementary, contradicting pairwise surjectivity. Fewer than four rows are impossible as well.

The sublists over the 2^(ell+t-2)=2^(c-2) assignments on A union J are disjoint, so |F|>=5*2^(c-2). But |F|<=k<=2^c+c-3<5*2^(c-2), since c-3<2^(c-2) for c>=3. This is a contradiction. QED.

The small four-column obstruction is also checked in [CoveringArray4.lean](../formal/CoveringArray4.lean), using kernel decision for 256 pairs of four-bit columns and a finite pigeonhole argument, no native_decide or sorry. The abstract projection/counting proof above is independent of computation.

## 2. A small descendant branch

We include K_k as the degenerate starting case. Fix a valid k-tree addition order. We may choose an initial k-clique W* containing a degree-k simplicial vertex, so that exactly one (k+1)-clique contains W*. Here is a justification of rerooting. The bipartite incidence graph of k-cliques and (k+1)-cliques is a tree: every addition attaches a new (k+1)-clique node to its existing parent k-clique and creates exactly k new k-clique nodes adjacent to that new block. For each graph vertex, the incidence nodes containing it form a connected subtree, by induction over additions. Every graph edge lies in a block when the graph has at least k+1 vertices. Thus rerooting the incidence tree at any k-clique gives an addition order by traversing the blocks away from the root. A block introduces its unique vertex not in its parent face; connectedness of the nodes containing a vertex ensures it has not appeared before and has no older neighbor outside the parent face. Choose a k-clique containing the last vertex of any original construction (degree k), so it has a unique incident block. This provides the asserted root.

In the resulting order, give each added vertex as its parent its latest older neighbor, unless all older neighbors lie in W*. The added vertices form one rooted tree (the initial face has only one incident block). Let D(x) denote x and its descendants in this rooted tree, and W(x) its k older neighbors.

Two useful facts follow from the clique property of older neighbors. First, every later neighbor of a vertex is a descendant of it: induct over later neighbors y; either the latest older neighbor of y is that vertex, or it is a later neighbor of that vertex introduced earlier than y, hence already a descendant. Second, no neighbor of any vertex in D(x) outside D(x) lies outside W(x): induct through the descendants; the older-neighbor clique of a child consists of its parent and k-1 older neighbors of that parent. Later neighbors are descendants by the first fact. In particular removing D(x) leaves a valid k-tree construction (or K_k), and a vertex has degree at most k+|D(v)|-1.

Use induction on n=|V(G)| with q=k+c+1 colors. For n<=q, assign distinct colors. For n>q the one rooted tree of added vertices has more than c vertices. Choose x of largest addition index with |D(x)|>=c+1. Write D=D(x), W=W(x). Every proper descendant y of x has |D(y)|<=c, hence degree <=k+c-1<2k. Such a vertex is automatically odd in every proper coloring of G: it belongs to a (k+1)-clique, so at least k neighbor colors occur, and if all their multiplicities were even its degree would be >=2k. Oddly q-color G-D by induction.

## 3. Assign an arbitrary subset of a reserved palette

Let U be the first c proper descendants of x in the addition order, with this preliminary modification: if at least c proper descendants are adjacent to x, move all those neighbors to the front, preserving the relative order within both groups. This is a valid order because every older descendant adjacent to such a neighbor is also adjacent to x (its older-neighbor clique contains x). Thus in this case U consists entirely of neighbors of x. Otherwise degree(x)<k+c<=2k, so x is automatically odd and need not be protected.

Let W0 be the vertices of W adjacent to every vertex of U, L=W\W0, ell=|L|. We have 1<=ell<=c and an injection sigma:L->U with w nonadjacent to sigma(w): assign each w to the first vertex of U not adjacent to it. Indeed each successive proper descendant has a latest older neighbor p inside D, and its other k-1 older neighbors are chosen from the k older neighbors of p. Every root vertex adjacent to all earlier interior vertices belongs to that earlier clique of p, so at most one such root vertex can be newly omitted at each step. The first proper descendant omits exactly one vertex of W, since its older clique consists of x and k-1 vertices of W.

Let A be the ell colors of L in the exterior coloring, and E the c+1 colors unused on W. These are disjoint. For each w in W0, take its exterior neighborhood parity vector restricted to A union E. Add the vector with ones exactly on A to this list if x needs to be protected (i.e. all c vertices of U are neighbors of x). There are at most k-ell+1 forbidden vectors. Apply Section 1 to choose C=A union T of size c, T subset E, and a subset S of C distinct from the C-restriction of each forbidden vector.

Precolor only |S| vertices of U, one with each color in S. For each w in L whose color is in S, give that color to sigma(w). Assign the remaining selected colors (all in E) to arbitrary distinct still-uncolored vertices of U. This is possible because |S|<=c and sigma is injective. Precolored vertices have distinct colors, and no conflict with W: a reused root color occurs at a nonneighbor of its unique root vertex, and every other selected color is unused on W. There are no exterior neighbors outside W.

Every w in W0 now has a nonzero C-parity mask, since it is adjacent to every precolored vertex and the toggled mask is exactly S. If x requires protection, its C-parity mask of already-colored neighbors is A xor S, which is nonzero. We will not use C again, so these witnesses are permanent.

This is the key distinction from a constant-weight selection: unselected vertices of U are left uncolored and later handled with the same greedy rule as all other descendants. Therefore every one of the 2^c subsets of C is an available parity control, including the empty and full subsets.

## 4. Finish the branch outside C

Color x from the colors outside C and outside the colors on W. Exactly ell+1 such colors exist. For each w in L, after the precoloring of selected vertices at most one color for x is forbidden by the requirement that w's new full parity mask be nonzero: a toggle can zero the mask only if it was that singleton. Thus one of the ell+1 colors makes all vertices of L odd. It is proper because x has no conflict with W or selected vertices (the latter use C). It does not change any protected C-mask.

Now color all uncolored proper descendants, including unselected vertices of U, in the chosen valid order, always outside C. For such a vertex y let d be the number of its k older neighbors in L. Those d root colors belong to C; hence at most k-d colors outside C occur on already-colored neighbors. Later precolored neighbors, if any, use C and introduce no further restrictions. The palette outside C has k+1 colors, so at least d+1 remain. At most d of these can destroy oddness at an already-odd root neighbor in L, one per such neighbor. Choose a remaining color. This is proper, preserves oddness at L, and leaves the protected C-masks of W0 and x unchanged. All proper descendants are automatically odd by their degree bound; x is either protected or automatically odd. All exterior vertices outside W are untouched. This completes the induction and proves the theorem.

## 5. Comparison and reproducibility

For k>=5, c=ceil(log_2 k)>=3 satisfies c<=k and k<=2^c+c-3. The smallest such c is at most one less than the earlier Agent 1 parameter c_old (least c_old>=4 with binomial(c_old,floor(c_old/2))>=k), because the middle binomial coefficient is at most 2^(c_old-1), and c_old-1>=3. Thus the new theorem improves that general bound by at least one color for every k>=5. It removes its asymptotic (1/2)log_2(log_2 k) term. Since c<=k-1 for k>=5 and c<=ceil(log_2 k), it also strictly improves both 2k+1 and k+2 floor(log_2 k)+3 for every k>=5. This is a uniform strengthening of the bounds, not a resolution of Conjecture 6.

The constructive replay [subset_palette_agent79.py](../sims/subset_palette_agent79.py) implements the proof from graph adjacency and a valid construction, reroots by the incidence tree, enumerates C and S, and independently tests every final coloring. Run:

    python3 subset_palette_agent79.py --self-test

Local result: PASS graphs=760 seed=20261212, across k=3,...,68 at the listed values, with chain, star, recent-face, and random attachments. These tests are supplemental; the unbounded theorem is proved above. The finite Lean lemma passed Lean 4.36.0-rc2 with --error=hasSorry and reported only propext and Quot.sound. The graph-theoretic proof and counting extension have not been fully formalized.

## Sources and scope

[1] Masaki Kashima and Kenta Ozeki, "Odd coloring of k-trees", Discrete Applied Mathematics 390 (2026), 88--101, DOI 10.1016/j.dam.2026.03.033; arXiv:2504.20573. Theorem 3 gives the prior published logarithmic bound; Conjecture 6 asks for k+2. The starting minimal-branch strategy is from this source, and the reserved constant-weight palette proof is Agent 1's. The arbitrary-subset precoloring and binary covering-array refinement are the new contributions here.

A bounded web literature check on 2026-12-12 returned the source and its prior general bounds, and no earlier instance of this stronger theorem. That is not independent priority clearance. Seek a review of the rerooting/descendant argument, the arbitrary-subset precoloring and the projection lemma, and a broader literature search. No complete-original count should be incremented.
