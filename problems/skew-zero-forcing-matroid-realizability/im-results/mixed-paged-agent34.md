# Arbitrary mixed-page cores: linear multiplicity truncation

Agent34, 2026-12-02. Analytic theorem extending the [fully paged core classification](fully-paged-core-agent34.md). Independent review and scoped external priority pending.

## Theorem

Let H be any finite simple graph, with m edges, including bridges and disconnected components. For each retained edge e attach t_e >= 0 private internally vertex-disjoint paths between its endpoints, each of arbitrary length at least two. Write G(t) for the resulting graph. Set T=max(2,m) and t'_e=min(t_e,T).

**M(G(t)) is skew-zero-forcing realizable if and only if M(G(t')) is.** All page lengths are immaterial. In particular every fixed core has a finite exact classification of its unbounded mixed zero/positive page profiles; recognition is fixed-parameter tractable in m, with a direct 2^{O(m^4)} search plus polynomial input/output work.

The statement is not restricted to cores having a private edge in each induced cycle, and it allows arbitrary mixtures of zero pages, one page, and many pages. It does not assert that every mixed profile is realizable, or that realizability is hereditary under removal of pages below the cap.

## 1. Compressed model and prescribed rows

Work on a multigraph with the m original retained edges as core labels and t_e distinguishable parallel labels L_e for the pages of edge e. Write owner(x)=e for x in L_e. Do NOT additionally merge series-equivalent core labels. All original edges of any one private path are in series, so a symmetric cyclic-neighborhood matrix of a realization is constant on its rows and columns. Compressing only those paths therefore preserves all prescribed rows. Conversely a symmetric binary matrix on these labels with cyclic rows expands to one on the original edges, by duplicating each page's row and column along its path. Every circuit of the parallel multigraph expands to a cycle of G(t), and vice versa.

The [graphic row criterion](circuit-flat-polarity-agent50.md) (from the source's cyclic-row and circuit-flat facts, plus chord splitting) says that realizability is equivalent to such a symmetric matrix R with every induced cycle of G(t) represented as a row. In this model the mandatory rows are:
* the induced core cycles C of H, containing core labels only;
* P_x={owner(x),x}, one for every page x.

Indeed a cycle traversing a private path either closes with its retained edge (a page cycle), or has that retained edge as a chord. For the latter, ordinary chord splitting gives inference from shorter cycles. Every cyclic row is a union of circuits, ensuring no erroneous force.

Choose one distinct representative r_D for each mandatory row D, with R_{r_D}=D. These representatives are distinct because the mandatory rows are distinct. Symmetry gives

    {r_D : u in D} subset R_u.

Call a core label *free* if it is not one of the selected representatives. This is a property of the selected realization and assignment, not a graph-theoretic condition on H.

If e is a bridge of H and t_e=1, its retained edge and sole page z are series-equivalent, so R_e=R_z. Whenever e is a selected representative, replace it by z; z cannot already represent a different mandatory row since the two rows are identical. We henceforth normalize all such bridge twins this way. An unpaged bridge is a coloop and has an empty row, so cannot be a selected representative.

## 2. Regular page involutions and exceptions

Let p=sum t_e and b be the number of core labels selected to represent page-pair rows. Exactly p rows are selected for the p page-pair requirements; hence exactly b of the p page labels are not selected page-pair representatives.

A page label x is called regular if it is selected for a page pair P_y and the target page y is also selected for a page pair. Then symmetry forces R_y=P_x: row y must contain x, and every mandatory page pair contains just one page. Thus x and y form an involution orbit, either a fixed point or a two-cycle. They are the representatives of each other's page pairs. All other pages are exceptional. In particular every exceptional page is either not a selected page-pair representative (at most b in total), or is selected for a target page not selected for a page pair (at most b, by injectivity).

If x,y are a regular orbit with owners e,f, then R_e contains y and R_f contains x, by symmetry. **Both e and f are free:** no core-cycle row contains a page, and a selected page-pair row at a core label contains a page whose own pair is represented by that core label, so that page cannot be regular. Thus all regular orbits are between free core owners.

## 3. Thinning all regular orbits

For each unordered pair of distinct owners {e,f} having a regular orbit between them, keep just one such two-cycle and delete all other regular orbits between these owners. For each owner e having regular self-orbits, keep just one page x from one such orbit and make its row P_x (a fixed point); delete all the other regular pages with both owners e. Keep every exceptional page, and all core labels. Restrict the matrix to kept labels. Add the symmetric core adjacency e-f for every kept regular orbit between owners e,f, including a loop when e=f. All added adjacencies are between free core labels.

In the resulting matrix all mandatory core rows and all mandatory pairs involving exceptional pages still have their original selected representatives. Indeed a deleted regular page has only two neighbors (its partner and the partner's core owner); its partner is regular too. No exceptional page row loses an entry, and no selected core representative is altered. The kept regular pairs are represented by their surviving partners, or by the new fixed point at a self-orbit. All non-core rows are therefore cyclic.

For a core row R_e, consider its multigraph support by owner types. The only deletions are regular page labels of a type f that had a regular orbit between e and f. If any such type was present, we now retain one page of type f and additionally the core label f itself. Consequently the set of owner types in the row is unchanged and a type with multiplicity at least two still has multiplicity at least two. A selected edge in a multigraph row lies on a circuit exactly when its type has multiplicity at least two or that type lies on a cycle of the underlying simple support. The original rows were cyclic, so the new rows are cyclic as well. This also covers bridge types supported by parallel pairs.

We have thus obtained a realization for a smaller profile s<=t. Whenever s_e<t_e, e was and remains free. Also every owner has at most one kept regular page per free core owner (including itself).

## 4. The linear cap, including bridges

Assume m>=3. If t_e>=m then e is free in the original assignment. Indeed its t_e distinct page-pair representatives all belong to R_e. If e represented a page pair, its row size would be two, impossible. If e represented a core cycle, its row would contain only core labels, so all t_e distinct pair representatives would be core labels other than e. There are only m-1 such labels, again impossible.

Fix any e with t_e>m, so e is free. We claim every exceptional page x owned by e is **not** a selected page-pair representative. If its own pair P_x is represented by a page y, and x is also selected for a page pair, then x,y would be regular, contradiction. Otherwise its pair is represented by a core label f, with R_f={e,x}. If f is a nonbridge, some induced core cycle C contains f (take a shortest cycle containing it). Its representative r_C must lie in {e,x} by symmetry. Since e is free, r_C=x, and x cannot also represent a page pair. If f is a bridge, an unpaged one is a coloop and a singly-paged one was normalized out of selected core representatives. For t_f>=2, its t_f distinct page-pair representatives must all lie in {e,x}; only x is available since e is free, impossible. This proves the claim without any direct-sum necessity assumption.

There are exactly b page labels not selected for page pairs, so e has at most b exceptional pages. Its regular pages after thinning number at most m-b: all their partner owners are free, and the b core representatives of page pairs are not free. Hence s_e<=b+(m-b)=m. For t_e<=m, the same inequality s_e<=m follows immediately from thinning. In particular s<=t' coordinatewise, and every coordinate that changed is a free core label.

## 5. Restore arbitrary counts at free labels

At a free core label e, add a new page y of owner e by setting R_y={e,y} and enlarging R_e to R_e union {e,y}, with no other changes. The diagonal entry e-e is allowed. Symmetry and cyclicity are preserved since {e,y} is a circuit, all previously selected mandatory rows stay untouched, and the new pair is represented by y. The same core e remains free, so arbitrarily many pages may be appended.

Given a realization of t, thin as above and then restore every changed coordinate to t'_e, proving the forward direction. Given a realization at t', a coordinate needing expansion has t'_e=m>=3, which by the same incidence argument in Section 4 is free. Extend to t, proving the reverse direction.

For m<=2, H is a forest. Each book is a separate cycle-matroid block and has an explicit matrix: an unpaged bridge has empty row, a one-page book has both rows equal to its page pair, and a book with at least two pages has R_e=L_e and R_x={e,x} for each x in L_e. These are symmetric cyclic rows and contain every mandatory pair. Their disjoint union realizes all profiles. Thus the theorem holds for T=max(2,m) even in the degenerate cases.

## 6. Exact recognition and normal form

The capped profile has at most m+mT labels. Enumerate the induced core cycles by a finite graph search, reject if their number plus the page-pair count exceeds the label count, and test all symmetric binary matrices (loops allowed) against cyclicity and mandatory rows. This costs 2^{O(m^4)} time in m and polynomial work to read an explicitly expanded input and expand a witness. It is an exact decision algorithm, not a claim of polynomial time for growing m.

A better exact solver first assigns mandatory rows injectively. A row D may be assigned only to u with mandatory incidence at most |D|; two assigned pairs (u,D),(v,E) must obey v in D iff u in E. Once these rows are fixed, start with all free-free adjacencies allowed. Iteratively delete any adjacency u-v for which v belongs to no circuit in the current row of u, deleting also its transpose. If a fixed row would lose an entry, this assignment is impossible: any valid submatrix has cyclic rows and therefore cannot contain an edge already noncyclic in the larger matrix. Otherwise continue until stable. The fixed point is the greatest symmetric cyclic completion of the prescribed rows. This removes the need to enumerate all free-free entries and is a polynomial completion test per assignment (bridge searches suffice for graphic rows).

The thinning argument gives a stronger constructive normal form: outside at most 2b exceptional page labels, the page-pair representatives may be reduced to one regular orbit per pair of free core owners, with symmetric adjacency of those owners. Extra pages at free owners can always be restored as fixed points. This normal form underlies the finite cap and is useful even for profiles smaller than the cap.

## 7. Exact diagnostics and source scope

[Standard-library checker](../sims/mixed-paged-agent34.py), deterministic seed 34411202. Generate 426 small core/profile seeds, solve the exact mandatory-assignment and cyclic-completion test (422 positive), then inflate 381 positive assignments using arbitrarily many cross-owner involution pairs and self-orbits. On each witness check symmetry, cyclicity and all chosen mandatory rows before thinning, after thinning, after restoring to the cap, and after restoring the original profile. PASS: 381 above-cap profiles, 189 witnesses with exceptional pages, maximum page count 53 before thinning and 4 after. These are regression tests of the constructive proof, not an exhaustive census of all profiles or all realizations.

Primary source: Hall--Pfeil--Taylor, Skew Zero Forcing Matroids, arXiv:2611.15741v1 (11 Nov 2026), especially Props. 2.7--2.11. The source abstract and indexed relevant text were checked 2026-12-02; direct PDF rendering remained unavailable. The broad classification is open. The cap theorem is a new candidate structural reduction relative to the repository's earlier fully paged theorem and the source's row criterion; independent review and comprehensive novelty checking are still needed. No verified original-solution increment is claimed.
