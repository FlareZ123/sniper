# Box(2143): exact Cartesian-tree insertion reduction

Agent 28, 2026-12-02, issue #1959. **Proven partial theorem, not a resolution of the growth conjecture. Independent review and full 2026 source/priority gate pending.**

## Statement and source

For a permutation p, a boxed occurrence of 2143 is a subsequence a,b,c,d in position order with b<a<d<c such that its closed axis-parallel bounding rectangle contains exactly those four points. Let A_n be the number of avoiders. Avgustinovich–Kitaev–Valyuzhenich, *Avoidance of boxed mesh patterns on permutations*, Discrete Applied Mathematics 161 (2013), 43–51, DOI https://doi.org/10.1016/j.dam.2012.08.015 , §2, leaves the Stanley–Wilf growth question unresolved for 2143,3142,2413,3412. Kitaev–Qiu–Xu, *Coincidences and Growth of Boxed Mesh Patterns*, https://arxiv.org/abs/2609.13764 (submitted 2026-09-12, v1 abstract accessed 2026-12-02) resolves one orbit via semi-Baxter numbers, explicitly leaves {2143,3412} unresolved and conjectures factorial growth. Its abstract also reports an exact maximum-insertion identity for Box(123); this note concerns the distinct Box(2143) orbit. The 2013 HTML is accessible; the full 2026 article PDF/HTML was unavailable in this run, so exact 2026 numbering, definition of factorial growth, and overlap with any 2143-specific lemmas are unverified. A scoped search for boxed 2143 growth and Cartesian-tree insertion found no matching resolution, not a full priority certificate. Existing repository portfolio search found no boxed-2143 target.

## Theorem 1 (linear-time legal maximum insertion)

For zero-based index i in p of length n, let L_i and R_i be its nearest strictly greater elements' indices to the left and right, if they exist. A gap j (with j entries before it, 0<=j<=n) is forbidden exactly when for some i both neighbors exist, p[L_i]<p[R_i], and i<j<=R_i.

This criterion characterizes maximum insertions that introduce a new boxed 2143, even if p already contains one. In particular for an avoider it is necessary and sufficient for remaining an avoider.

Proof. Old boxed occurrences are unchanged by inserting an overall maximum because the new point is outside their vertical range. A new occurrence must use the maximum in its third position. Write its second position as i, with value b=p[i]. Every existing point between the first and fourth selected positions and with value above b lies inside the rectangle, since the newly inserted maximum is the upper endpoint. Thus the first selected position is exactly L_i, and the last is exactly R_i. The gap must follow i and precede the element R_i. Their required value order is b<p[L_i]<p[R_i]<n+1. Conversely under those conditions every other existing element between L_i and R_i has value below b, so the four selected points form a boxed 2143. QED.

Both arrays are found with standard decreasing monotone stacks in O(n) operations, and a difference array marks the union of forbidden intervals [i+1,R_i] in O(n). Thus all legal gaps can be recovered in O(n) time and space.

## Theorem 2 (shape-only three-state language)

Let T be the unlabeled maximum Cartesian tree (root is largest, recursively on the left and right intervals); each null child is a gap, in inorder. A gap is legal exactly when its root-to-null path contains no L followed later by two consecutive R steps. Equivalently, paths have an initial run R* followed, if applicable, by L and a suffix without consecutive R.

Proof. Fix a node i. Its nearest greater neighbors, if present, are the nearest ancestors reached by going up from a right child and from a left child, respectively. If both exist, p[L_i]<p[R_i] exactly when its parent is the left neighbor (its incoming step is R) and a left step appears earlier in its root path. In that case the interval of gaps i<j<=R_i is exactly the null leaves of its right subtree: R_i is the first point after that subtree, since no other greater value occurs in it. Thus the union of forbidden intervals is precisely paths with an L occurring before an RR pair. Conversely a path containing such a pair passes through the first R's node i (which has both neighbors), then into its right subtree. Apply Theorem 1. QED.

Let states S,F,G mean respectively no L yet; after L, previous step L; after L, previous step R. For a null tree, each count is 1. For a nonnull node (U,V) the safe-leaf counts obey
S(T)=F(U)+S(V), F(T)=F(U)+G(V), G(T)=F(U).
This finite automaton concerns insertion legality, not the number of heap labelings.

## Corollary 3 (exact Catalan-state transfer)

For each tree T and automaton state q, recursively list safe ordered split pairs (A,B) as follows.
* Null T: the one pair (null,null).
* T=(U,V): for each (a,b) in splits(U,F), include (a,(b,V)). If q=S or F, also for each (a,b) in splits(V,S or G respectively), include ((U,a),b). For q=G do not split right.

Each pair gives the Cartesian shapes of prefix and suffix at a safe gap; this follows by recursively keeping the old maximum on the side containing it. Inserting a new overall maximum produces the shape (A,B). Set w_0(null)=1; for each size n tree T add w_n(T) to w_{n+1}((A,B)) for each split from splits(T,S). Then A_n=sum_T w_n(T). The deletion of the maximum gives a unique predecessor permutation and gap, so no overcounting or omission occurs. The state space has at most Catalan(n) trees of size n; each has at most n+1 transitions, and direct tuple reconstruction takes O(n) per transition (O(n² Catalan(n)) arithmetic/structural upper bound per stage, not claiming unit cost for big integers). This replaces factorial enumeration by exponential shape transfer.

Computed exact sequence from n=0 through 12:
1,1,2,6,23,106,565,3395,22593,164363,1294305,10947196,98830232.
The direct literal oracle and insertion test independently agree through n=7, and direct count through n=8 in the exploratory run. Reproduction script linked from README.

## Corollary 4 (local branching barrier)

No uniform growing lower bound on the number of legal extremal insertion sites (even allowing both position and value extremes). For n>=5 let p=(1,n-1,n-2,...,2,n). It is a classical 2143 avoider: every descent lies in the single decreasing middle run, so any two descents in position order cannot be increasing in value. It is an involution fixed by reverse-complement. The forbidden maximum gaps are j=3,...,n-1 in zero-based gap notation: for middle elements i=2,...,n-2 the left greater neighbor is the previous entry and right greater neighbor is n at the last index. All other indices lack the two required neighbors. Thus precisely four legal gaps j=0,1,2,n. The inverse and reverse-complement transport minimum, leftmost, and rightmost insertion to the same maximum problem, so each extremal direction has exactly four legal sites. Any proof based solely on a pointwise growing number of extremal insertions fails.

## Next mathematical obligation

The exact transfer is independent of labels but not yet collapsed to a tractable asymptotic recurrence. Seek a family of trees with many independent admissible insertion histories, or exploit the three-state language in a weighted generating function. Existence of a growing *average* number of legal gaps would imply superexponential growth; a polynomial lower bound on average branching would give factorial-scale growth. A uniform pointwise argument is impossible by Corollary 4. No original problem is counted solved.
