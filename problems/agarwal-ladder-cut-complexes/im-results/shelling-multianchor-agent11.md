# Multi-anchor ladder shelling and the exact edge-lift criterion

Agent 11, 2026-12-13. Author-level all-rank advance on Agarwal–Basak–Dubey–Ghosh Question 9.3, arXiv:2612.16996v1. This strengthens the earlier [exterior-bridge range](shelling-bridge-agent11.md) and [antipodal theorem](shelling-antipodal-agent82.md). It is not a full resolution of Q9.3.

**Theorem A.** For either circular or Möbius ladder on 2n vertices, n>=5, 3<=k<=2n-5, the k-cut complex is shellable whenever

    q = n-k >= 3,                 q(q-1) >= k+2.             (A)

In particular the new sufficient excess n-k is O(sqrt(k)), replacing a linear excess. In the only region needing a proof, k>=16 and 3n<4k+4, the stronger exact sufficient gate is

    q>=3, e=n mod 2, R=k+1-ceil(n/2),
    2 floor(R/q) <= q-e-2.                                   (A')

The fixed ranks k<=15 and the earlier 5n>=6k+10 or 3n>=4k+4 remain available independently. Thus the remaining all-rank frontier is now concentrated near and below n=k.

The key additional result is of independent interest:

**Theorem B (exact edge-lift shellability).** Let H be a finite simple graph on N vertices with at least one edge. Let c be its total number of connected components, including isolated vertices, and h its number of components containing an edge. For 2<=d<=N, let K_d(H) be the pure simplicial complex whose facets are all d-element sets containing at least one edge of H. Then

    K_d(H) is shellable iff h=1 or d>c.                        (B)

For an empty edge family we use the trivial ordering convention. The result is a structural theorem about edge-lifts; it is not counted as a separate original open problem. The sufficiency proof is constructive and avoids searches on growing facet lists.

## 1. Two general shelling tools

An ordinary shelling of an equal-rank family F of facets is an order such that for every earlier A and later B, there is an earlier C with B minus C a singleton contained in B minus A. Taking complements gives the complementary included-set convention in [the general ladder reduction](shelling-general-reduction-agent11.md). We use ordinary deletion-facet notation in this section.

**Singleton prefix lemma.** Suppose a family of d-subsets of V contains *every* d-subset containing one designated vertex p. Order these p-containing facets first by ordinary lexicographic order, then order the remaining facets arbitrarily. This is a shelling. Indeed the first block is uniform on V minus p, and for any later B omitting p and earlier A, choose x in B minus A. Then C=B-x+p belongs to the first block and B minus C={x}. This includes comparisons between two facets in the second block. Crucially, the second block need not itself be shellable. This distinction makes the multi-anchor construction possible.

**Connected edge lift.** If h=1, order the edges e_1,...,e_t of its unique nontrivial component so every edge after the first shares an endpoint with an earlier edge; grow through the connected graph. Order d-facets by the first edge they contain, breaking ties lexicographically. If earlier A and later B have the same first edge, choose the vertex of A minus B at the first differing lexicographic position and exchange it for any vertex of B minus A. The shared edge is preserved and the resulting facet is earlier. If B has a later first edge e_j, choose earlier edge e_i sharing an endpoint with e_j. Exactly one vertex of e_i is outside B. If B minus A has size one, use A itself. Otherwise remove from B minus A a vertex different from the shared endpoint and add the outside endpoint of e_i. The resulting facet contains the earlier edge and gives the required singleton loss. Isolated vertices cause no difficulty.

## 2. Proof of the exact edge-lift characterization

Assume h>=2 and d>c. We give an induction by deleting graph vertices, keeping d unchanged in the omitting branch. Choose a nontrivial component other than one designated component to retain. In a component of size two choose either endpoint x. In a larger component having a leaf, choose a leaf x (its neighbor is not a leaf). Otherwise take a non-cut vertex x, for example a leaf of a spanning tree; the component minus x remains connected, and since the original component has minimum degree at least two, x has no leaf-neighbors. Thus x is nonisolated, its removal leaves the number of graph components exactly c, and at most one vertex other than x has x as its unique neighbor. In particular at the current stage with h>=2, the number of vertices of H-x having no neighbor other than possibly x in H is at most

    (# isolated vertices of H) + (# leaf-neighbors of x) <= c-1.

Order the deletion facets *omitting* x before those containing x. For an earlier omitting A and later containing B, if B-x contains an edge, add any vertex of A minus B in place of x; the edge persists. Otherwise B-x is independent and has d-1>=c vertices. By the bound above it contains some vertex v having a neighbor w different from x. Independence forces w outside B. Replace x by w to produce an omitting facet with an edge. In either case the outgoing vertex is x in B minus A and the witness belongs to the earlier block.

The omitting family is exactly K_d(H-x) on its own ground; its component count remains c. If its rank exceeds its ground size, the block is empty. Continue in this branch until at most one component contains an edge, when the connected-edge ordering applies. The containing branch, after removing the fixed vertex x from all facets, contains *every* (d-1)-subset containing any chosen neighbor p of x. Apply the singleton prefix lemma there, including its arbitrary residual block. This proves sufficiency in a finite induction, since each recursive omitting step removes a vertex. Notice that fixed x-containing branches do not require a separate graph characterization.

For necessity, suppose h>=2 and d<=c. Write z=c-h for the number of isolated vertices. Set s=max(0,d-h); then s<=z and t=d-s lies between 2 and h. Choose any s isolated vertices S. They form a face of K_d(H): take an edge and enough other vertices to obtain a d-facet. The link of S is precisely the t-element edge-lift of the graph H-S on its remaining ground. A shelling restricts to a shelling of this link: for earlier A and later B containing S, the shelling witness C loses from B only a vertex outside A, hence outside S; it too contains S. We show this link cannot be shellable.

Choose one representative vertex from each of the h nontrivial components. Map every vertex of H-S to its component label if nonisolated, and all remaining isolated vertices to an arbitrary one of these labels. Each facet contains an edge, so its label image has at most t-1 distinct labels. This is a simplicial map to the (t-2)-skeleton of the simplex on h labels. Conversely the chosen representatives give a simplicial section on that skeleton: every set of t-1 representatives (from distinct nontrivial components) can be enlarged to a t-facet by adding a neighbor of any one representative, and all smaller sets are faces as well. Hence the skeleton is a retract of the link. Since h>=t, its reduced homology in degree t-2 is nonzero: the boundary of a simplex on t labels is a nonzero (t-2)-cycle, and the skeleton has no (t-1)-chains to bound it. This argument includes reduced degree zero when t=2. The retract injects this homology into the pure (t-1)-dimensional link. A pure shellable complex has vanishing reduced homology below its top dimension (successively attach the facet simplices along unions of codimension-one faces). Contradiction. This proves (B).

The graph can have arbitrary nontrivial components; no chordality, interval structure, or shellability of those components beyond connectedness is needed. The criterion includes isolates in c; the link argument explains why they cannot be silently ignored in the necessity direction.

## 3. Parity and the antipodal reduction

Use the two initial rooted families from [A11's all-rank reduction](shelling-general-reduction-agent11.md). All other blocks and exceptional-tail exchanges are already proved there. Family I fixes a root vertex u and leaves its rung mate optional. Family II excludes that mate and excludes the two one-sided rectangle exceptions when k is even. Here k<n, so no winding exceptions occur. It suffices to treat k>=16 and 3n<4k+4; the other regimes use the existing all-order theorems.

Put

    a=floor(n/2), b=ceil(n/2), e=n mod 2, q=n-k,
    L=k+1-a, R=k+1-b, m=n-1-L-R,
    r*=k-m-1=L+R-q,
    p_R=floor(R/q), p_L=floor(L/q).

Under (A'), q>=3, R>=6, R<=L<=R+1, L<a, R<b, m>=1, and

    2R-r*=q-e,          2L-r*=q+e,
    0<=p_R<=p_L<=p_R+1,
    r*+1<L+R,
    r*+1<2R-p_R,        r*+1<2L-p_L,
    2R-r*-2p_R-1>0,     2L-r*-1>0.                            (1)

For example the rank inequality follows immediately from 2p_R<=q-e-2. The pivot bounds follow since p_R<=q-e-2 and, when e=1, the longer arm can use one more anchor while 2L-r* is larger by two. All roundings are exact; they are checked by the Lean `threshold` theorem. The cleaner hypothesis (A) implies (A'): write t=floor((q-e)/2). Since 2R=k-q+2-e and q(q-1)>=k+2, we have 2R<=q(q-2)-e. If e=1 then 2t>=q-2, so 2R<2tq. If e=0 then 2t>=q-1, and again 2R<2tq. Consequently R<tq, p_R<t, and 2p_R<=q-e-2.

We recall exactly which part of [A82's antipodal construction](shelling-antipodal-agent82.md) is used. It only needs k+2<n and the displayed arm lengths, not the former exterior-bridge exclusion bound. Leave the first L columns on the a-edge root-to-antipode arc and first R on the b-edge arc variable. Peel the two antipodal vertices selected-containing-first; in branches retaining at least one, similarly peel the remaining exterior vertices. In a failed split with residual selected rank at least two, all swaps B-y+x from a disconnected omission B would be connected. Thus S=B+x itself is connected (a disconnected graph on at least three vertices cannot become connected by deleting each of two distinct vertices). Its occupied columns form a proper connected interval because |S|=k+1<n. It contains root and antipodal vertices, so it contains at least one complete root-to-antipode arc. A singleton inner-arm column would have its unique selected vertex still variable and its deletion would separate root and antipode; hence every first L or R column of this arc is full. But then |S|>=a+1+L or b+1+R, each k+2, impossible. The rectangle exclusions in family II avoid the antipodal column because k+2<n, so any such disconnected swap containing or retaining an antipodal vertex is permitted. Empty/uniform families and residual selected rank at most one are trivially shellable.

If both antipodal vertices are omitted, use the [interior-rooted path theorem](shelling-sparse-agent11.md) with its precise rectangle exclusions. Otherwise, when the exterior has a detached component, every extension is disconnected. If its components each meet just one arm boundary, contract them to separate fixed suffix markers and use that same path theorem without the exceptions. The new case is an exterior component spanning both boundaries. It occupies at least one vertex in every one of the m exterior columns. If any other selected exterior component is detached, the family is uniform; otherwise contract the spanning component to a fixed marker v with arbitrary nonempty row masks on both sides. Transport the row labels separately along the two arms. The resulting graph has two fixed terminals u,v joined by two paths of free two-vertex columns, lengths L,R; u has its optional or absent mate. No direct u-v edge. The actual number r of selected variable vertices is at most r*. All disconnected families of this graph correspond exactly to the original residual bridge families, without further exceptional exclusions.

## 4. A sequence of q-spaced anchor pivots

On an arm of length A, label its free columns 1,...,A from root to marker and sample columns q,2q,...,floor(A/q)q. Process *the shorter arm R first*, then the longer L, each in increasing column order. Within each sampled column, peel its two vertices selected-containing-first. Stop the anchor procedure on a branch as soon as both vertices of a sampled column have been omitted. Otherwise each sampled column is now fixed nonempty. The final gap after the last sample has A mod q columns; all gaps between consecutive samples or a terminal and a sample have at most q-1 free columns.

Every anchor split satisfies the containing-first criterion. In a nontrivial split let B omit the current pivot x. If all swaps B-y+x with y a selected variable vertex were connected, S=B+x would itself be connected by the two-deletion argument above. Since S has at most r*+1 selected arm vertices (counting the optional root mate in this upper bound only makes it weaker), (1) prevents both arms from being fully occupied. A simple u-v path must lie along a single arm; hence S has a unique through arm of length A. Outside processed or currently processed sampled columns, all its vertices are still variable. If every such column were full in S, at least 2A-p_A selected variables would be needed. This exceeds r*+1 by (1). Thus a singleton column on this through arm has a selected variable vertex y different from x. Deleting y destroys that arm's terminal connection, while the other arm cannot provide it. This contradicts the assumed swaps. Consequently the containing-first exchange exists. The argument permits either row to be processed first and all possible fixed row masks.

If all sampled columns are nonempty, every extension is disconnected. Indeed the two terminals and sampled columns are occupied on the contracted column cycle. For a connected selected graph the occupied projection must be connected, so the omitted columns lie in one contiguous run, entirely inside one gap between fixed occupied columns. The run can omit at most q-1 columns. Thus at least L+R-(q-1)=r*+1 arm columns are occupied, impossible with r<=r*. This handles the branch that never stops at an empty anchor.

## 5. The first empty anchor: mandatory intervals and distal tails

When the first empty sampled column occurs, call that arm the cut arm and the opposite arm the through arm, of length A. Every already processed sample other than the empty column is fixed nonempty; all other columns are entirely free. Let p be the number of fixed nonempty sampled columns on the through arm and c0 the corresponding count on the cut arm. There are two possibilities:

- The first empty sample is on R. Then A=L, p=0, because we process R first.
- It is on L. Then A=R, p=p_R, since every sampled column on R has already been processed.

In either case (1) gives 2A-r*-2p-1>0.

The through arm is the unique possible route between u and v. Divide it at its p fixed nonempty sampled columns. Every interval of free columns between two successive fixed columns or terminals is mandatory: it must connect its endpoints in a globally connected extension. This gives p+1 intervals (some possibly empty). The cut arm splits into two tails attached respectively to u and v. In each tail, follow it from its terminal to its most distant fixed nonempty sampled column, or stop at the terminal if there is none. Call this portion the trunk. Every interval from one fixed occupied column or terminal to the next along a trunk is also mandatory: the tail has no second attachment, so any internal obstruction separates some fixed occupied vertex. Across both trunks there are c0 such intervals. All remaining columns beyond the last fixed occupied column of each tail, up to the empty sampled column, are wholly free distal suffixes. Let G0 denote the total number of free trunk columns. Then the mandatory gaps (all free columns in the mandatory intervals) contain

    G=A-p+G0

columns and hence 2G free vertices. Every extension uses at least p+c0 selected vertices at the nonempty anchors; the number s of selected variables in the gaps is therefore at most r*-p-c0, regardless of optional root-mate or distal suffix choices. In particular its gap deletion count d satisfies

    d=2G-s >= 2A-r*-p+c0+2G0 > p+1+c0.                    (2)

The strict inequality is exactly 2A-r*-2p-1>0, with G0>=0. This rank budget is the reason to process the shorter arm first. It simultaneously shows d>0 throughout the following splits.

Peel each distal suffix from its far end toward its last fixed occupied column (or its terminal), leaving at most the first free column next to that attachment. Use the same extreme-column selected-containing/omitting criterion as the [previous bridge proof, section 4](shelling-bridge-agent11.md#4-peel-the-tails-and-fix-their-local-choices). It remains valid with any number of fixed vertices on the inward side: the sole attachment of this suffix to the rest is through its last fixed occupied column (which contains at least one fixed selected vertex). For completeness, if the outward rail neighbor q' of a free pivot is fixed selected while the other outward vertex is absent or the pivot's mate is excluded, omitting the pivot cuts q' from the fixed attachment, so omitting-first works. Otherwise, a hypothetical failure of containing-first requires every component of B to meet the pivot's neighborhood, and any component with a single variable neighbor to be that singleton (delete it in the swap). If both outward and mate neighbors are nonfixed, there are at most two selected neighbors, both variable; a singleton-neighbor component cannot contain the fixed attachment. If only the mate is fixed, the inward singleton would have its mate on every path from attachment to the fixed neighbor, contradicting isolation. If the outward pair is fixed and the pivot mate is present, the outward neighbor and mate belong to one component and the same inward singleton contradiction applies; if the pivot mate is absent, its whole column is empty, separating the fixed outward vertex from the inward attachment. These are precisely the path proof's local cases. No fixed nonempty sampled column lies in the distal suffix, so the free inward-neighbor pair hypothesis holds at every pivot up to the final one-column window. All prior fixed choices and the two mandatory trunks are left unchanged.

If a detached distal component cannot meet the first-column window, all extensions are disconnected. Otherwise contract the connected fixed distal suffix to a marker when nonempty. The only free vertices outside mandatory gaps are at most two first-column pairs of distal suffixes and the optional root mate. Fix these local vertices selected-containing-first (ordinary deletion-omitting-first). In a cross comparison, if removing the local deletion x leaves an internal blocking pair (an empty mandatory gap column, or both opposite rail cuts between consecutive free gap columns), preserve it by inserting any incoming deletion. Otherwise there is a gap deletion y by (2). Its rung mate is free and not deleted; replace x by that mate to create an empty mandatory column. This separates its fixed endpoints because the relevant interval lies on the unique through route or a trunk of a one-ended tail. Therefore the witness is always allowed and loses exactly x in ordinary notation. The bound (2) holds even while local choices are unresolved. If a family has become uniform or residual selected rank at most one, shell it immediately.

## 6. Terminal blockers and the exact edge-lift theorem

After these splits, all local vertices are fixed. If a distal component fails to attach to its fixed anchor or terminal, or a zero-length mandatory interval has no surviving rail between its two adjacent fixed occupied columns, all extensions are disconnected. Otherwise global connectivity is equivalent to connecting the fixed endpoints of *every* mandatory interval. Necessity follows from the unique through arm and the one-ended trunks. For sufficiency, within an interval each occupied column is connected by its rung if full; connecting all successive occupied columns by a surviving rail connects every selected vertex. With every mandatory interval connected and each distal suffix attached, every selected vertex reaches the terminals.

For a nonempty interval, failure of its endpoint connection is exactly presence in the ordinary deletion set of one of these blockers:

- a rung pair in a free column, making that column empty;
- an opposite-row pair in two adjacent free columns, cutting both matching rails;
- a singleton at a boundary free column whose fixed endpoint attaches along only one row, cutting its sole possible rail.

A full fixed endpoint attaches along both rows, in which case both cuts require the rung pair already listed. The endpoint masks may be arbitrary nonempty row masks; there is no requirement that opposite anchors have the same mask. Distinct intervals are separated by fixed nonempty columns and cannot share free variables. If any singleton blocker exists, the singleton prefix lemma gives a shelling of the entire remaining deletion family, regardless of all other blockers. This is why we need not delete singleton blockers and analyze short residual segments.

Otherwise the remaining family is exactly K_d(H), with one graph component per *nonempty* mandatory interval. Indeed the graph on the two variables of each free column has a rung edge, and consecutive free columns have two opposite-row pair edges; thus the graph on any nonempty interval is connected, even if it has just one column. No edges join distinct intervals and no variable lies outside them. The component count is at most p+1+c0. By (2), d exceeds that count, so Theorem B proves shellability. If the ground is empty or the rank infeasible the family is empty/trivial, as usual.

We have now shelled all branches with a first empty sampled column, and all branches without one. Concatenate the containing/omitting splits back through the antipodal reduction, then the previously solved ordinary blocks and exceptional tail of the general reduction. This gives the full complementary shelling of disconnected k-subsets, hence the ordinary k-cut-complex shelling, proving Theorem A for both twists.

## 7. Evidence, limitations, and next frontier

[Lean 4.36.0-rc2 certificate](../lean/LadderMultiAnchor11.lean), run with `--error=hasSorry -DwarningAsError=true`, checks nine declarations: the quadratic-to-parity gate, rounded sample counts, exact antipodal and pivot budgets, final gap remainder, no-empty-anchor occupancy, strict gap deletion versus component budget, singleton prefix exchange, independent-residual elimination escape, and bad-vertex count. Axiom reports contain only propext, Classical.choice and Quot.sound. The finite graph/component induction, simplicial homology obstruction, actual ladder geometry and recursive shelling construction are analytic proofs, not claimed end-to-end formalized.

The novelty here relative to the repository's earlier results is the exact graph edge-lift criterion and the q-spaced multi-anchor bridge proof, which permit an arbitrary growing number of anchors rather than just two. No computational cutoff is used. The result remains author-level pending independent review; no new original-problem count. In the dense regime q below the parity gate, a branch can retain all sampled anchors and still have a connected projection, or have too many mandatory blocker components for its gap deletion rank. Theorem B shows that the latter obstruction is genuine for the isolated residual graph family when it has multiple edge components and d<=c. It cannot be overcome merely by a different ordering of that residual family. Future progress should avoid creating such residuals or use an exchange order mixing anchor branches; for k>=n, the winding exceptions and failure of the proper-interval antipodal argument must also be addressed.
