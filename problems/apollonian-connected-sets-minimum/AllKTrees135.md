# All clique sizes: a purely combinatorial coefficientwise minimum for k-trees

**Agent 135, 2026-12-15. Complete author-level proof; independent mathematical review and scoped priority pending.** This strengthens the earlier finite-clique-size companion (and the already independently verified original Luo–Xu 3-tree scalar conjecture). No new original-problem count is asserted here. No computation, finite enumeration, recurrence certificate, or unproved extremal inequality is needed.

## 1. Statement

For a finite simple graph G, put

    Phi_G(X) = sum_{empty != S subset V(G), G[S] connected} X^|S|.

Write F >=_c H when every coefficient of F-H is nonnegative. Let k >= 1 and n >= k. A k-tree starts at K_k and repeatedly adds one vertex whose earlier neighbours are exactly an existing k-clique. P_n^k is the kth power of the n-vertex path (vertices at distance at most k are adjacent).

**Theorem.** Every n-vertex k-tree G satisfies Phi_G >=_c Phi_{P_n^k}. Equality at X=1 holds if and only if G is isomorphic to P_n^k. In particular P_n^k simultaneously minimizes the number of connected induced sets of every fixed cardinality. The assertion includes all k, not merely k=2,3,4,5 or a bounded range of orders.

The key is an explicit cardinality-preserving injection for two rooted path arms, mapping every selected central-clique subset to a superset. It makes the two-variable finite-corner search in [CliqueMerge135.md](CliqueMerge135.md) unnecessary.

## 2. Rooted signatures and the upward order

For a k-tree rooted at a k-clique Q, let A_S(X), for nonempty S subset Q, count connected induced sets with exact intersection S with Q, marking only the vertices outside Q. Define A_empty=1, the empty interior choice. This convention is for attachment to another graph: if a connected set meets the root-side graph but selects no vertex of Q, it cannot select a vertex strictly inside this branch.

For any finite clique C, a signature F=(F_S)_{S subset C} is compared by

    F >=_up H  iff  sum_{S in U} X^|S| (F_S-H_S) >=_c 0

for every upward-closed family U of nonempty subsets of C. All signatures used have empty entry 1 and nonnegative coefficients. A genuine rooted signature is inclusion-monotone: adding a missing root vertex to a connected set meeting the root preserves connectivity because the root is a clique. The empty entry 1 is also <=_c every other entry.

Three elementary transfer facts:

1. One may replace the indicator of U by any coefficientwise nonnegative, inclusion-monotone polynomial weights W_S. Indeed, for each power of X, the coefficient function W_S is a nonnegative integer monotone function on the finite nonempty-subset poset. Its integer level sets are upward closed, giving a nonnegative linear combination of the defining inequalities. Thus componentwise multiplication by another nonnegative inclusion-monotone signature preserves >=_up. Moreover if an upper-set sum is strictly larger at X=1, multiplying by a monotone factor with every entry >=_c 1 preserves that strictness: split the factor into 1 plus a nonnegative monotone remainder and apply the same weighted-order argument.

2. Lift a signature on a face A subset C to the central clique C by F^A_T=F_{T intersect A}. This preserves >=_up. For any upper set U on C the coefficientwise difference reduces, after grouping by R=T intersect A, to the weighted difference on A with weights

       W_R = sum_{J subset C\A, R union J in U} X^|J|.

   These weights are inclusion-monotone and nonnegative. The R=empty term cancels, since both empty entries equal 1.

3. When C=Q union {w}, projection to Q has entries F_S+X F_{S union {w}} for S nonempty. This preserves >=_up: an upper set U on Q lifts exactly to the upper set {T subset C : T intersect Q in U}. The empty entry of the projected signature is reset to 1 (the attachment convention). In particular the full nonempty upper set on Q lifts to all nonempty subsets of C except singleton {w}.

For graphs attached to the same clique, the central signature is the product of their lifted signatures, because their interiors are disjoint, have no cross edges, and each selected interior component must connect to the selected part of its own face. Conversely such choices are connected through the central clique. Parallel composition on Q and projection of a larger central clique therefore have exactly these algebraic meanings.

## 3. Path arms and orientations

For a terminal k-clique of P_{k+m}^k, label the k root vertices with ranks 1,...,k in their path order, with rank 1 outermost. Interior vertices have positions 1,...,m in order after the root. For a selected root subset S, let r(S) be its maximum rank, with r(empty)=0. A nonempty interior choice with positions i_1<...<i_l is connected to S exactly when

    i_1 <= r(S),     i_{a+1}-i_a <= k for all a.

The empty interior choice is always permitted. In particular if S is empty, the only permitted choice is the empty interior. Let a_{m,j} be the interior generating polynomial when the maximum selected rank is j, and set a_{m,0}=1. Then

    a_{0,j}=1;     a_{m+1,j}=a_{m,j-1}+X a_{m,k}  (1<=j<=k).

To see this recurrence, condition on whether the first interior position is selected. If it is not, shift the remaining positions one step; if it is, it has access to the following k positions. With b_t=a_{t,k} for t>=0 and b_t=0 for t<0, we also have

    a_{m,j}-a_{m,j-1} = X b_{m-j}.

This partitions by first selected position exactly j. In particular a_{m,j} depends only on min(j,m) when m<=k. An oriented comparator on a k-face A is the signature of one such arm with any bijective assignment of ranks to A.

## 4. Uniform two-arm injection

**Lemma (parallel and distinct-face merge).** Let C be either a k-clique or a (k+1)-clique. Let A,B be k-subsets of C with A union B=C, either A=B=C or distinct faces. Attach a path arm of length m>=1 on A and one of length n>=1 on B, with arbitrary rank assignments p on A and q on B, extended by rank 0 outside their own faces. Their product signature on C dominates, in >=_up, an arm of length m+n on A alone in a suitable orientation r. If A=B, the full nonempty upper-set sum is strictly larger at X=1. If A!=B, the sum on all nonempty subsets except any prescribed singleton {w} with w in A intersect B is strictly larger at X=1. In fact the latter strictness also holds after excluding any upper-set complement which does not exclude the singleton vertex in B\A.

**Orientation.** If m>=k, retain r=p. Otherwise retain all ranks p(v)<m, and sort the vertices with p(v)>=m by increasing q(v), assigning consecutive ranks m,...,k. On A the q-values have distinct positive values and at most one zero, so the ith sorted value is at least i-1. Thus in either case

    min(r(v),m)=min(p(v),m),     r(v)<=m+q(v)  (v in A).

The first condition says that r and p allow exactly the same choices of first-block positions 1,...,m. The second will handle an empty first block.

**Injection.** A connected choice in the target arm meeting C has a nonempty selected central set S and interior positions of an arm of length m+n. Split its interior positions into I subset [m] and the shifted J subset [n]. We map to a choice in the original two arms, always retaining J. If J is empty, take the identical S,I,J. The first-block condition and gaps make this a valid source choice.

Suppose J is nonempty and let j=min J. Since either the first block is nonempty and the seam gap is at most k, or the first selected position is m+j<=r(S)<=k, we have 1<=j<=k. Put h=k-j+1 and define

    H_j={v in B:q(v)>=j},
    W_j={last min(m,h) positions of [m]},
    R_j={v in A:r(v)>=m+j}.

Here |H_j|=h; the rank inequality gives R_j subset H_j; and |R_j|=max(h-m,0). Fix any bijection f_j:W_j -> H_j\R_j, possible by equal cardinalities. These sets and bijections depend only on the fixed orientations, lengths, and j, not on the selected set S.

* If S intersects H_j, take the identical S,I,J. The second arm connects to S because its first selected position is j; the first arm connects by the truncated-rank condition. If I is nonempty, the target seam gap gives max I >= m+j-k, so I intersects W_j. If I is empty, target connectivity gives m+j<=r(S), hence S intersects R_j.
* If S misses H_j, the target must have I nonempty (otherwise S would intersect R_j subset H_j). Again the seam gap forces I intersect W_j nonempty. Move all selected positions I intersect W_j to their corresponding central vertices f_j(I intersect W_j), i.e. map to

      (S union f_j(I intersect W_j), I\W_j, J).

  No central vertex is removed, and the newly added vertices were not selected because S missed H_j. The total number of selected vertices is unchanged. The retained first-block positions form an initial segment of the original selected sequence, so their gaps and first attachment remain valid (or there are none). The second block now connects to a selected H_j vertex. Thus the image is a valid source choice.

**Injectivity.** The image retains J, hence j when nonempty. For fixed nonempty J, identical images have either a selected position in W_j or a selected central vertex in R_j, as just proved. Exchanged images have neither: all selected W_j positions were removed and only vertices of H_j\R_j were added to S, which originally missed H_j. Consequently the two image classes are disjoint. In an exchanged image, the added vertices are precisely the selected H_j vertices; their inverse images under f_j recover the removed positions, and removing these central vertices recovers the original S. Identical images and J-empty images are trivially injective. This is a cardinality-preserving injection whose image central set contains the preimage central set. Restricting to any upward-closed family U retains the image in U. It proves all coefficientwise upper-set inequalities simultaneously.

**Strictness.** Let j=1 and select just one central vertex v in H_1\R_1, no first-block position, and just position 1 of the second arm. This is a valid source choice. It cannot be an identical image because it has neither a W_1 position nor an R_1 vertex. In an exchanged-image inverse it would have empty original central set, which is forbidden. When A=B, H_1\R_1 has size min(m,k)>=1. When A!=B, take v to be the unique vertex of B\A, which belongs to H_1\R_1 because R_1 subset A. This singleton is not {w} for any common vertex w. The specified upper-set sums therefore have a positive surplus, already at cardinality 2. (The surplus refers to a rooted central sum; unrooted total edge counts of k-trees of course agree.)

This proves the lemma uniformly for every k,m,n. It uses no numerical check.

## 5. Uniform one-child projection

**Lemma.** Let C=Q union {w}, with |Q|=k, and let the sole nonempty child arm of length m have face A=C\{d}, where d in Q. Its central signature projected to Q dominates a comparator of length m+1 on Q.

Let h be the child's rank of w. Orient the new comparator by giving d rank 1 and giving each retained vertex of child rank t the new rank t+1 if t<h, and t if t>h. This is a permutation of 1,...,k.

For nonempty S subset Q, put j=max rank of its selected retained vertices, with j=0 if none. Its new maximum rank is R=j+1 when j<h, and R=j when j>h. The actual projected entry is a_{m,j}+X a_{m,max(j,h)}. The comparator entry is a_{m+1,R}=a_{m,R-1}+X a_{m,k}. Their difference is

    D_S = X 1_{j>h} b_{m-j} - X^2 sum_{t>max(j,h)} b_{m-t}.

For an arbitrary upper set U, weight by X^|S|. For each negative summand indexed by (S,t), pair it with the positive summand at T=S union {v_t}, where v_t is the retained vertex of child rank t. It exists since t>h, is not already in S since t>j, and T is in U by upward closure. Its maximum retained rank is t>h, and its positive summand is exactly X^{|S|+2} b_{m-t}. Different pairs (S,t) give different T: t is the maximum retained rank of T and S=T\{v_t}. Thus all negative summands cancel against distinct positive summands, with only nonnegative polynomials left. The lemma follows.

If there is no nonempty child, C=K_{k+1} projected to Q is exactly a one-vertex arm. Zero-length factors in all merges are the constant-one signature and need no comparison.

## 6. Rooted decomposition and induction

Every k-tree can be rooted at any of its k-cliques, with a construction of the following recursive form: parallel branches attach on the root Q; each branch starts with one vertex w and central clique C=Q union {w}, and its remaining branches attach on the k other faces C\{d} (d in Q). Their interiors are disjoint and there are no edges between separate branch interiors.

For completeness, construct the incidence graph of all k-cliques and (k+1)-cliques, with incidence by containment. Start with one k-clique node. Adding a vertex on an existing k-clique adds its one new (k+1)-clique node attached to that node, together with k new k-clique nodes attached to the new (k+1)-clique. These are precisely the new cliques of these sizes. This builds a tree. For every original graph vertex v, the incidence nodes containing v form a connected subtree: this is preserved at each insertion, whether v is new or inherited from the attachment clique. Rooting the incidence tree at any k-clique Q, each child (k+1)-clique of a k-clique introduces its unique extra vertex, which by the connected-subtree property appears in no earlier or other branch. Every original vertex outside Q is introduced exactly once. Every graph edge lies in some listed clique (including k=1, when the (k+1)-cliques are the edges); the same connected-subtree property precludes cross edges between separate interiors. This gives the asserted decomposition and rerooting.

Induct on the number m of vertices outside the root. The root alone is the zero-length comparator. For a branch with central clique C, each child is smaller. Replace its signature by an oriented comparator using the induction hypothesis, lifting to C and multiplying by the other signatures via Section 2. If two or more children are nonempty, repeatedly apply the distinct-face merge of Section 4 on C. At each step the result is an oriented arm on one of the two faces, of length their sum, with all other factors unchanged. Consequently eventually only one nonempty child remains. Project to Q and apply Section 5, obtaining an oriented comparator whose length includes w and all child vertices. If no child is nonempty, use the exact one-vertex arm. Finally combine multiple branches rooted at Q by the parallel version of Section 4. The number of interior vertices is preserved throughout.

We have proved the stronger rooted assertion:

    for every rooted k-tree of interior order m, its signature dominates
    some oriented length-m path comparator in the upward coefficient order.

## 7. Rooted scalar equality

Define L(A)=sum_{nonempty S subset Q} A_S(1) and L_m=sum_{j=1}^k 2^{j-1} a_{m,j}(1), independent of orientation. The rooted theorem gives L(A)>=L_m. The recurrence implies

    L_{m+1}=1+2 L_m-a_{m,k}(1).

We prove by induction that equality forces the rooted graph to be P_{k+m}^k with its root a terminal k-clique (up to rooted isomorphism).

If two nonempty parallel branches occur, the parallel merge is strict on the full upper set, hence equality is impossible. If some central clique has two nonempty child branches, their distinct-face merge is strict on all nonempty central subsets except {w}, where w is the vertex introduced at that central clique and belongs to both child faces. This is exactly the upper set used in projecting the full root sum. Multiplication by other child factors preserves the strictness, by Section 2, and all subsequent comparisons are nonnegative. Equality is again impossible.

Thus the only nontrivial equality case is a simplex with exactly one nonempty child (the no-child case is K_{k+1}). Write B for that child's signature and m for its interior length. A direct grouping of the parent masks gives the parent full sum

    1+2 L(B)-B_{ {w} }(1).

Indeed, masks with empty retained subset give 1+B_{ {w} }(1); every nonempty retained subset R is counted twice, yielding 2(B_R(1)+B_{R union {w}}(1)). This simplifies to the displayed expression. Compare with a dominated oriented child comparator A of length m. The difference of the two projected sums is the sum of the child's full-upper-set gap L(B)-L_m and its gap on the upper set of all nonempty masks except {w}. Both are nonnegative. The comparator projected sum is 1+2L_m-a_{m,h}(1), where h is its rank of w, which is at least L_{m+1}. Hence equality forces L(B)=L_m, so the child is a terminal-rooted path power by induction.

For such an actual child path power, the same parent formula forces w to have a maximal singleton entry a_{m,k}(1). Since a_{m,j}-a_{m,j-1}=X b_{m-j}, the maximum ranks are precisely j>=min(m,k) for m>=1. If m<k, those tied root vertices are universal in P_{k+m}^k: their distance from both path endpoints is <=k. They can be permuted by automorphisms, so w may be taken to have rank k. If m>=k, rank k is already unique. Adding d as a new outer endpoint adjacent to the first k old vertices now gives exactly P_{k+m+1}^k; its new root replaces old innermost rank k by d and is terminal. This proves rooted equality. Conversely a terminal-rooted path power clearly attains L_m.

## 8. Global theorem

If n=k the graph is K_k. Otherwise remove the last vertex v of a k-tree construction, leaving H, and let Q=N_G(v), a k-clique of H. Every connected set of G containing v and another vertex corresponds bijectively, by deleting v, to a connected set in H meeting Q: any path through v can be bypassed inside its complete neighbour clique, and adding v to a set meeting Q preserves connectivity. The singleton {v} contributes X. Thus

    Phi_G = Phi_H + X + X sum_{nonempty S subset Q} X^|S| A_S(H,Q).

The global induction hypothesis bounds Phi_H coefficientwise by the path power of its order. The rooted theorem bounds the last sum by the terminal path-root comparator sum of the same interior order (independent of orientation). Both bounds are attained by adding an endpoint to the appropriate path power. This proves Phi_G >=_c Phi_{P_n^k}.

At X=1 all the comparison gaps are nonnegative. Equality of the total therefore forces rooted equality in H at Q, so H is a path power with Q terminal and adding v yields exactly P_n^k. The converse is immediate.

An explicit formula for the extremal coefficients follows by listing increasing selected path positions:

    [X^j] Phi_{P_n^k}
      = sum_{(g_1,...,g_{j-1}) in {1,...,k}^{j-1}, sum g_i <= n-1}
            (n - sum g_i),       1<=j<=n.

The empty gap tuple for j=1 gives n. The formula simply chooses the first position and gaps between consecutive selected vertices.

## 9. Scope and prior work

The Luo–Xu original conjecture (Applied Mathematics and Computation 479 (2024), 128883, DOI https://doi.org/10.1016/j.amc.2024.128883) is the scalar k=3 Apollonian subfamily, whose prior finite-certificate proof already has independent acceptances. The present theorem is stronger, fully combinatorial, and covers arbitrary k and each cardinality. It is not a second count of that original question. Targeted searches on 2026-12-15 found literature on numbers and mean orders of **sub-k-trees** (e.g. https://www.combinatorics.org/ojs/index.php/eljc/article/download/v30i1p43/pdf) and extremal connected-set counts under other graph constraints (https://www.sciencedirect.com/science/article/abs/pii/S0166218X23002664). A sub-k-tree is not an arbitrary connected induced vertex subset. These searches are not an exhaustive external-priority review. The k=1 specialization is classical. Independent mathematical review of the new injection, its transfer, and all-k equality is invited.


## 10. Fully constructive version and kernel-checked core

The one-child comparison in Section 5 has an equally explicit injection, so the entire coefficientwise theorem can alternatively be proved by a composition of size-preserving injections, without polynomial cancellation or weighted inequalities.

Use the same orientation as in Section 5. Identify the first position of the target arm of length m+1 with w and the remaining positions with 1,...,m in the old child arm. Let S be the selected nonempty parent root mask, j the maximum selected retained old rank (0 if none), and J the selected positions in the old child tail. The target new maximum is R=j+1 for j<h, and R=j for j>h.

* If J is empty, the identical choice works.
* If J is nonempty and w is unselected, its first position t in J satisfies t+1<=R. Hence t<=j, so the identical choice connects to the selected child root.
* If w is selected and J is nonempty, the target gap condition gives t<=k. The identical choice works if t<=max(j,h). Otherwise t>j and t>h. The child vertex of rank t is a retained parent-root vertex v_t, not selected in S. Replace the selected w by v_t, keeping J. This retains the total size, grows the parent root mask, and connects the child tail to v_t.

For an exchanged image, w is unselected and the maximum retained rank is exactly t>h. Its new comparator rank is therefore t, so the image itself would violate the target condition t+1<=R. This separates exchanged images from all identity images. In the exchanged case recover t from the unchanged J, remove v_t and restore w. Thus this is an injection for all nonempty parent root masks, including j=0.

These injections compose directly. A rooted map is allowed to enlarge its selected root mask but must preserve total size; extend it to the empty-root/empty-interior choice by the identity. To lift to a larger central clique, apply it on the face and its interior, keeping the other central vertices and the other branches unchanged. Connectivity of those branches is preserved because their selected root masks can only grow, and inversion is performed on the changed face and its interior before removing the added central vertices. Projection from C to Q preserves injectivity because it merely views w as an interior vertex, and preserves nonempty Q masks and their inclusion. Therefore the induction of Section 6 constructs a rooted injection. In Section 8, split the path-power subsets by whether they contain the final endpoint. Apply the smaller-graph injection on the subsets omitting it; map the singleton endpoint to the singleton v; otherwise apply the rooted injection to the remaining subset and add v. These three image classes are disjoint. This gives an explicit cardinality-preserving injection from all nonempty connected vertex subsets of the path power into those of G.

The abstract exchange, inverse separation, strict missing witness, finite-list cardinality preservation and duplicate exclusion, high-rank sorting bound, reserve cardinality, seam inequalities and one-child rank step are kernel-checked in [AllKTreesExchange135.lean](sims/AllKTreesExchange135.lean), exact blob ad25262c6a078cac107fa3546487671787b99819. Local Lean 4.36.0-rc2 with --trust=0 passed all thirteen printed axiom reports, each standard axioms only or none. The graph-semantic correspondence, clique decomposition, concrete finite-rank bijection and complete all-k theorem remain proved in prose; this is a formal check of the core obligations, not a fully formalized graph theorem.

The concrete two-arm validity and strict witness are kernel-checked by [AllKTreesArm135.lean](sims/AllKTreesArm135.lean), blob `0b9e2b40df71578fb5c7f2f4845bb0368fedfc03` (two axiom reports). The direct one-child exchange, validity, separation of identity and swapped images, and injectivity even when the least tail position varies are checked by [AllKTreesChild135.lean](sims/AllKTreesChild135.lean), blob `9b6b1b3e9eb79cb65fd9205314c91e178455bafa` (three axiom reports). All three exact local sources pass Lean 4.36.0-rc2 with `--trust=0`; only standard axioms occur. The latter file imports the abstract exchange file, whose `.olean` is generated first. These checks cover the exchange mechanisms, not the complete graph theorem.
