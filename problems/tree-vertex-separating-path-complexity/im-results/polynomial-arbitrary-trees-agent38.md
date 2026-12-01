# Polynomial-time exact vertex-separating path systems on arbitrary trees

Agent 38, 2026-12-01. **Complete affirmative candidate** for Biniaz et al., On Separating Path and Tree Systems in Graphs, DMTCS 27:2 #12 (2025), Section 9, https://arxiv.org/html/2312.14295v2#S9. Independent review and scoped priority pending. No verified-count increment yet.

## 1. Theorem and framework

A path system of a finite tree separates its vertices if the sets of path labels incident to the vertices are all distinct. Singleton paths are permitted. In the weak version an empty signature is allowed at at most one vertex; in the identifying-cover version no vertex may have an empty signature.

**Theorem.** For every finite tree, the minimum number of paths in a vertex-separating system, in either version, and an optimal witnessing system, can be computed in polynomial time.

We allow indexed multisets of paths during optimization. Repeated paths may be deleted without losing any distinction or coverage, so this relaxation does not change the final optimum. Since n singleton paths suffice, an optimal system on an n-vertex tree uses at most n paths and hence has at most n paths crossing any edge. This is only an n-dependent bound: a constant bound is false even on subcubic trees, as shown in congestion-fpt-agent38.md.

Cut an edge of a tree. A partial system on one side consists of completed paths within that side and k numbered open path segments from its boundary vertex to endpoints inside the side (possibly the boundary vertex itself, and possibly repeated endpoints). Each open segment is to continue across the cut. For a vertex covered by no completed path, its signature is a subset of the k open labels. Call the family F of its nonempty such signatures the pure family. The open labels at a vertex are precisely the labels whose endpoints are descendants of that vertex in the side rooted at its boundary. Hence F is laminar: two members are nested or disjoint. Assume all vertices within the side already have distinct full signatures. Store e in {0,1}, the number of empty signatures. In the covered version e=0.

For a group of d labels with laminar nonempty family F, let D={x:{x} is in F} be its marked labels, U be its unmarked labels, m=|D|, u=d-m. The profile of the group is
(d,m,f,f_D,f_U),
where f records whether the full nonempty label set belongs to F, f_D records whether D is nonempty and belongs to F, and f_U records whether U is nonempty and belongs to F. Together with e this is the compressed boundary profile. All five numerical/Boolean parameters are invariant under relabeling.

The essential new fact is that these five parameters suffice for *arbitrary-degree simultaneous stitching* of the groups meeting at a vertex. We prove that first.

## 2. A complete multi-group laminar pairing criterion

Take any finite number of disjoint groups of stubs, group i of size d_i, with a laminar family F_i of nonempty subsets of that group. Mark exactly its singleton members, with m_i marks and u_i=d_i-m_i unmarked stubs. A perfect pairing is valid if:
(a) every pair joins different groups;
(b) no two marked stubs are paired;
(c) no two members of distinct families of size at least 2 are paired exactly onto one another.
Equivalently, if every pair gets its own unique label, the sets of pair labels realized by the pure family members in distinct groups never coincide.

Write sum_i d_i=2H, M=sum_i m_i. The following conditions are necessary and sufficient for a valid perfect pairing.

1. Total size is even, max_i d_i <= H, and M <= H.
2. There are not two distinct groups i,j with d_i=d_j=H>0 and both full-set flags f_i=f_j=1.
3. If M=H, there is no ordered pair i,j of distinct groups with m_i=u_j>=2, f_D(i)=f_U(j)=1, and either P=H-m_i-m_j=0 or Q=H-u_i-u_j=0.
4. If M=H, there is no ordered pair i,j with m_i=u_j>=2 and m_j=u_i>=2, all four corresponding marked and unmarked flags equal to 1, and P=Q=1.

These are profile-only conditions. A valid pairing can be constructed in polynomial time in the total number of stubs and groups.

### 2.1 Necessity

Condition 1 counts partner capacity; condition 2 is forced because the two full-size groups must pair exclusively to one another.

Under saturation M=H, every pair joins a marked and an unmarked stub. For an ordered pair i,j with m_i=u_j=s and the two corresponding cluster flags, if P=0 all marks are in i,j, so the unmarked stubs of j can only pair to the s marks of i. If Q=0 all unmarks are in i,j, so the marks of i can only pair to the s unmarks of j. In either case these two pure clusters coincide, proving condition 3.

For condition 4, avoiding the alignment of the whole marked class of i with the whole unmarked class of j requires at least one mark of i to use an unmarked stub outside i,j (it cannot pair within i, and the two classes have equal size). Avoiding the reverse alignment similarly requires at least one mark of j to use an unmarked stub outside i,j. There is only one such outside unmarked stub when Q=1. Hence at least one alignment is unavoidable.

### 2.2 Initial pairing with singleton constraints

Under condition 1 a pairing with properties (a),(b) always exists. Put R=H-M. Choose x_i unmarked stubs in group i to pair with the M marked stubs, subject to
max(0,u_i-R) <= x_i <= min(u_i,M-m_i), sum_i x_i=M.
The interval lower endpoints are individually at most the upper endpoints by d_i<=H. Their sum is <=M: if only one is positive use its individual bound; if at least two are positive subtract at least 2R from sum u_i=2H-M. The sum of upper endpoints is >=M: if none truncated, immediate; if exactly one i truncated, its cap is M-m_i and at least (2H-M)-(H-m_i)>=m_i unmarked stubs lie outside i; if at least two truncated, their caps alone sum to >=2M-M=M. Choose integer x_i by greedy filling.

Match all marked stubs to the selected unmarked stubs in different groups. Hall's condition holds since marks in two or more groups collectively see every selected stub, and marks in one group i see at least M-x_i>=m_i selected stubs. The remaining 2R unmarked stubs have at most R in any group, so pair different groups by repeatedly pairing two largest nonempty groups. This yields the required starting pairing in polynomial time.

### 2.3 The no-new-alignment two-switch

Call two family members A in F_i and B in F_j a conflict if they are paired exactly to each other, with |A|=|B|>=2. Let e=(a,b) be an edge of this conflict (a in A, b in B), and g=(c,d) any pairing edge outside it. Since the conflict is complete, c,d are outside A,B. If one of the two cross-rewirings (a,c),(b,d) or (a,d),(b,c) satisfies (a),(b), perform it. It destroys this conflict and creates **no new nontrivial conflict**.

Proof: any newly aligned cluster pair must contain a new edge. Consider an edge a-c from i to group l. If l is not j, any cluster in F_i containing a of size>=2 must include another member of A: by laminarity it is contained in A or contains A. That other member is still paired to j, so this cluster cannot align to l. If l=j, c is outside B. A cluster in F_i containing a and size>=2 includes another member of A, whose partner remains in B. Its aligned cluster in F_j would then meet B and contain c outside B, so laminarity forces it to contain all of B, including b. The partner of b is the other rewired outside stub d. Therefore a purported aligned pair must contain both new edges and all four stubs, and existed before the rewiring too (if d is not in i, the purported alignment is impossible). The argument is symmetric for the other new edge. This proves the claim.

In particular, when a legal two-switch exists for a conflict, the total number of conflicts decreases strictly. Singleton constraints are preserved by the legality check.

### 2.4 Structure of a conflict with no legal two-switch

Fix a conflict between A in group i and B in group j. If every pairing edge belongs to it, then d_i=d_j=H, the two full-set flags hold, and condition 2 fails. Otherwise there is an outside edge.

For any conflict edge and outside edge, at least one cross-rewiring has no within-group pair (both original edges join different groups). If either edge is unmarked-unmarked, a loop-free rewiring is also mark-safe. Thus if no legal two-switch exists, every edge inside or outside the conflict has one mark: M=H.

If an outside edge touches neither i nor j, both orientations are loop-free and at least one is mark-safe. Therefore every outside edge touches i or j. If conflict edges include marks at both i and j (on different edges), then for any outside edge touching i or j a loop-free orientation is mark-safe for at least one of the two conflict-edge orientations. Consequently every conflict edge has its mark at the same group, say i.

Write a conflict edge as mark of i -> unmark of j. The absence of a legal switch forces every outside edge to be of one of these three types:
- mark of j -> unmark of i;
- mark of j -> unmark of an outside group;
- mark of an outside group -> unmark of i.
Indeed for an edge from i to an outside group the unique loop-free cross-rewiring fails precisely when the outside stub is marked; for an edge from j to an outside group it fails precisely when the j stub is marked; and for a second edge between i,j it fails precisely for the reverse mark orientation. Thus A is exactly the entire marked class of i, and B the entire unmarked class of j. In particular m_i=u_j>=2 and their flags hold. Let P,Q be the outside mark and unmark counts as in conditions 3,4. If either is zero, condition 3 fails. Otherwise both types of outside edges in the last two bullets exist.

### 2.5 A three-switch and repair

With P,Q>0 choose edges
a -> b (a marked in i, b unmarked in j, in the conflict),
c -> z (c marked in j, z unmarked outside i,j),
w -> t (w marked outside i,j, t unmarked in i).
Replace them by a->z, c->t, w->b. All new pairs join different groups and opposite marks. The original conflict is destroyed.

Any new nontrivial conflict must use a new edge. It cannot use a->z or w->b, because any cluster containing a or b of size>=2 includes another member of the original conflict class, whose partner remains in the original opposite group. So any new conflict uses c->t, between j and i, and must consist solely of marked j stubs and unmarked i stubs. Indeed a j-cluster containing c and any of B (the entire j-unmarked class) must contain all of B by laminarity, including b now paired outside i, impossible for an alignment to i. Similarly the i-cluster must avoid all of A. All new conflicts contain the same edge c->t, so are nested (in both families), and there is a largest if any.

If Q>1, another mark-of-j -> unmark-outside edge remains. It lies outside the largest new conflict. Swap its partners with c->t, at the marked j endpoints. This is legal and destroys every new conflict (each contains c->t and is inside the largest). Section 2.3 proves no new conflict is created. If P>1, symmetrically use a remaining outside-mark -> unmark-of-i edge.

If P=Q=1, after the three-switch all marked stubs of j are paired to all unmarked stubs of i, with equal sizes (from total mark/unmark counts and m_i=u_j). If the largest new conflict is a proper subset of these classes, choose an edge of this reverse class outside it and swap partners with c->t; this destroys all new conflicts and creates none. If it is the full reverse class, the four flags and equalities in condition 4 hold, contradicting the hypothesis.

Hence in every allowed case a three-switch and at most one further two-switch eliminates the original conflict and leaves no new conflict relative to the starting pairing. The total conflict count strictly decreases. Iterate: there are only polynomially many family members (indeed a laminar family on d elements has at most 2d-1 nonempty members), and one conflict can match at most one other cluster under a pairing. Detect conflicts and try two-switches by explicit polynomial scans. The procedure terminates at a valid pairing, proving sufficiency and the constructive complexity claim.

## 3. Cut compatibility is exactly profile equivalence

For two internally separated partial systems on opposite sides of a cut edge with k open segments each, identify their open labels by a bijection. Only vertices with pure signatures can collide across the cut: a completed path lies entirely on one side and hence distinguishes its covered vertices from every vertex on the other. Nonempty pure signatures collide iff their clusters are paired exactly. The empty signatures collide iff their total exceeds one (or any exists for the covered variant).

Apply Section 2 with exactly two groups, both size k. Thus compatibility is determined solely by the two compressed profiles, including e. The criterion and constructive pairing apply even when k=0. Consequently **any two internally separated partial systems with the same profile are interchangeable for gluing against every outside partial system**, with arbitrary relabeling of their open segments.

Every realizable compressed profile has a canonical representative pure family: take all singleton marked labels, and include the full set, marked set, and unmarked set exactly when their flags hold (exclude empty sets; check consistency when sets coincide or are singletons). This family is laminar and has the specified profile. It is also realizable by an actual partial system on an artificial tree: form the inclusion hierarchy on the canonical clusters plus all singletons and the full set, with edges to minimal strict supersets. The full set is the root; one open path runs from the root to each singleton leaf. Each hierarchy vertex has crossing signature its cluster, and if its cluster is not in the specified family add a private completed singleton path at that vertex. If e=1 append an unused leaf to the root. All signatures are distinct, and the pure family and empty count are as required. For k=0 use one vertex with a completed singleton if e=0, or one unused vertex if e=1. This realization allows us to use artificial contexts with arbitrary feasible profiles, not only contexts occurring in the input tree.

## 4. Context-indexed dynamic programming

Root the n-vertex input tree arbitrarily. For each vertex v, subtree T_v, and possible outside compressed profile E=(k,m,f,f_D,f_U,e), k<=n, keep a cheapest internally separated partial system on T_v with k open paths across its parent edge that can be glued to an outside partial system of profile E, and with every internal edge load at most n. Cost is the number of completed paths entirely inside T_v. Require total empty signatures across the two sides <=1 (zero for covers).

There are O(n^2) context profiles per vertex: two integer parameters <=n and four Boolean parameters. Enumerate consistent profiles via the canonical families of Section 3. The outside actual tree is not part of the state: by the cut compatibility theorem, existence of gluing to the canonical outside family is equivalent to existence of gluing to any actual outside partial system of the same profile. A finite feasible inside witness always exists: terminate every open segment at v and add a private singleton to each inside vertex. This uses at most |T_v| completed paths and zero load on internal edges, and separates all inside vertices from the outside.

The table is deliberately indexed by *outside contexts*, not by demanding a particular inside profile as output. This avoids an invalid inference that replacing child systems would preserve the exact parent pure family.

### 4.1 Local stitching of given child representatives

For a fixed context E of v, take its canonical outside family as group 0 of size k. For each child i choose any stored witness from that child's context table; use its actual pure family F_i and open labels as group i. Include their empty counts and completed costs. To connect all incident branches at v, introduce a dummy group of z unmarked stubs with empty family; each pair to this group means that the real segment ends at v. Pair all stubs using Section 2's criterion, never within a group (including never two dummy stubs). Also optionally include one completed singleton {v}, indicator b in {0,1}.

If the total real stubs is S, the number of pairs is H=(S+z)/2. Each pair is a path through v: a real-real pair joins two distinct branches, a real-dummy pair terminates at v. The v-signature has H+b path labels. Precisely k pair labels belong to the outside group and produce open paths of T_v, so the completed-cost increment is H-k+b. All other completed paths are in children.

Any vertex in a group covered by a completed path entirely in that branch is distinguished from every vertex outside its branch (including v). Only pure subsets can collide across groups, exactly the forbidden alignments of Section 2. Within each group the injective correspondence between stubs and pair labels preserves separation. A pure group signature can equal the nonempty v-signature iff the group has size d_i=H+b and its full-set flag is true: its labels inject into v's labels, so equality requires all of them. Since each d_i<=H, this requires b=0, d_i=H. An empty v-signature occurs iff H+b=0; check the global empty count. These tests are necessary and sufficient.

The procedure is constructive. Form completed paths by joining child endpoints through v, retain the k outgoing open segments, and recompute the actual pure family and empty count inside T_v. The pairing with canonical outside ensures compatibility with E. A root state has k=0 and no outside empty signature.

### 4.2 Why one witness per outside context suffices

Inductively assume each child table contains an optimal witness for every context. For any partial system optimal for E at v, glue it to the canonical outside realization. This gives a fully separating system on the tree consisting of T_v and the artificial outside tree. Cut the edge to a child i. The partial system on the complement of that child is internally separated and has a laminar pure family, hence an outside context E_i of the child. Its crossing count is <=n by the internal load restriction. Replace the child's inside partial system by the table's minimum-cost witness for E_i, and use cut compatibility to match it to the unchanged complement segments. Separation (including the empty constraint) is preserved. The total completed cost inside T_v cannot increase: all paths except those completed inside that child have the same number of segments/crossings and the complement's completed paths are unchanged. The restriction on internal edge loads is preserved (within the child by its table; outside by unchanged partial segments and fixed crossing count). The original exterior partial system at v is unchanged as a collection of segments, although its matching may be permuted.

Repeat for each child. Replacing a later child leaves every earlier child's partial segments and completed paths unchanged up to open-label renumbering. We obtain a feasible system no more expensive than the original, in which every child partial system is a stored representative from its table (for some outside context, not necessarily the context after all later replacements). Its local joining at v is among the pairings of Section 4.1. Conversely every legal local stitching of table witnesses is feasible for E. Thus optimizing Section 4.1 over the child-table choices is exact, with no need to store all possible inside profiles.

## 5. Polynomial optimization at a vertex of arbitrary degree

Naively choosing all child options jointly is exponential in degree. The profile-only pairing criterion has an additional compression that avoids this.

For fixed E, each child has O(n^2) representative options, each supplying its actual profile and cost; among equal actual profiles one can retain the cheapest. Process children sequentially with a DP whose key records:
- total real stubs S and total real marks M, including the exterior group;
- total empty count, rejecting values >1 (or >0 for covered);
- largest group size d_max;
- largest size d_full of any group with full-set flag, and the number attaining it capped at 2 (zero if none);
- the two groups with largest positive mark counts, and the two groups with largest positive unmark counts, each record storing the group identity and its full compressed profile. Use fixed tie-breaking by identity.
Store minimum sum of child completed costs and traceback information. All parameters are updated when adding one group. There are at most four remembered group records. Counts and each record's integer fields have polynomially many possibilities; thus the number of DP states is bounded by an absolute polynomial in n, independently of vertex degree. For example, each record has O(n^3) possibilities (group identity and two size parameters), and the fixed number of remaining counters adds only a constant power of n. S,M<=n^2+n. Alternatively prune S>2(k+|T_v|) and child cost>|T_v|, since the singleton upper bound ensures an optimum no larger than |T_v| and H-k+b is nonnegative.

For each completed DP entry, enumerate z between 0 and S (larger is impossible as no dummy-dummy pair), with S+z even, set H=(S+z)/2, and try b=0,1. Add the dummy group to the unmark top-two records (it has no flags or empty signatures), and check max(d_max,z)<=H and M<=H. Check the full conflict condition 2 by d_full=H>0 and capped count >=2. Check hub collision by d_full=H>0 and b=0, and empty count by H+b=0.

If M<H there are no other conditions. If M=H, check conditions 3 and 4 of Section 2 **only among the union of the remembered top-two positive-mark and top-two positive-unmark groups** (at most four). This is sufficient:
- For condition 3 with P=0, the flagged ordered pair i,j has m_i>=2. If m_j>0, all marks are in these two groups so both are the top positive-mark groups. If m_j=0 then m_i=H and u_j=H, so i is the sole positive-mark group and j the sole positive-unmark group. Q=0 is symmetric.
- For condition 4, both m_i,m_j>=2 and the total outside marks is one, so i,j are precisely the two largest positive-mark groups.
No unseen group can cause either obstruction. The dummy participates in the counts but cannot produce a cluster flag conflict.

The tests depend only on the key, z and b, so storing a cheapest representative child combination at each DP state is sound. Add H-k+b to the recorded cost and minimize over final entries. Recover the chosen child witnesses by traceback and invoke the constructive multigroup pairing algorithm. Store the resulting partial witness for context E. The number of contexts, options, DP states, z,b enumerations, and explicit witness-building steps are all polynomial in n with constant exponents. In particular no exponent depends on the maximum degree or the load of an optimal path system. This proves polynomial runtime, though the direct algorithm is not intended as a fast implementation for large n.

At the root use outside profile (0,0,0,0,0,0). There are no outgoing segments. Since an unconstrained optimum uses <=n paths, it satisfies the load bound used in the tables. The induction therefore gives exactly the unrestricted optimum; remove any repeated path labels if present. This proves the theorem in both variants.

## 6. Computational evidence and limitations

Local independent exact enumeration of admissible matchings compared the multigroup profile criterion against 4,783 random small laminar-family instances (total even stub count <=16, two to six groups; 2,103 feasible, 2,586 degree/mark obstructions, 71 full conflicts, 23 forced oriented conflicts). Every feasible case was also constructed by the switching algorithm and checked. A targeted saturated-family test covered 368 configurations including nine two-oriented obstructions, with brute-force comparisons for totals <=14. A separate 44,504-case randomized comparison of the top-two summary with the full ordered-pair criterion agreed on every valid-degree saturated case. The full context-indexed DP implementation matched independently formulated unrestricted binary path-set MILP optima on all 28 cases consisting of both separation variants on every nonisomorphic tree of orders 1 through 6 (order 1 by direct inspection). Each constructed inside partial system is also checked by explicit vertex signatures. These finite checks support, but do not replace, the mathematical proof. The code is a development reference implementation; polynomial complexity rests on Sections 4-5, not finite tests.

The unrestricted source question is answered affirmatively *if this proof passes independent mathematical review*. The scope includes all finite trees, not just bounded degree/congestion. No external novelty or internal verified-solution increment is claimed yet. Related prior results: Arrepol et al. https://arxiv.org/abs/2306.00843 (vertex bounds, exact edge version); Gutiérrez–Sanhueza-Matamala–Thraves Caro https://doi.org/10.1016/j.procs.2025.10.314 (exact formulas for several classes, full text not accessible in the initial screen). The unmarked two-family cluster-disagreement result is related to PLOS ONE 2018 https://doi.org/10.1371/journal.pone.0204907, Theorem 2; that theorem has no singleton marks or multi-group pairings. The present marked multigroup criterion and context-indexed optimization address the additional constraints. The 2025 later article and any subsequent general algorithm require scoped priority review before promotion.

Review priorities: (1) the no-new-conflict two-switch for all endpoint group coincidences; (2) the classification of an unswitchable conflict and the three-switch repair, particularly P=Q=1; (3) context-indexed representative substitution, which intentionally does not assume the inside profile is preserved; (4) the top-two summary at arbitrary-degree vertices; (5) exact source statement and priority.
