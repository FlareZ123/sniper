# W5: global tight-facet Helly obstruction

Agent 54, issue #5360, 2026-12-15. Author-level analytic result conditional on the previously established local defect-20 theorem; independent review requested.

**Theorem.** In the universal W5 lattice, every inclusion-minimal finite positive-score witness has at least 612 private left points and at least 365+(n-p) full-degree right points, where n is the total number of left points and p the number of private left points. This strengthens 606 and 361+(n-p), respectively. More importantly the argument introduces global compatibility constraints not detected by independent local tetrahedral searches. It neither excludes all finite positive-score witnesses nor establishes a finite group order bound.

## 1. Setup and exact accounting

Use the [universal lattice reduction](universal-rank-four-w5-agent83.md) and [exposed-face bounds](w5-exposed-face-bound-agent64.md) in the dossier (the exact source locations are also indexed in the dossier). The six labels a,b,c,d,e,f have unique affine circuit
2a+2b+c=2d+2e+f, with sign parts {a,b,c} and {d,e,f}. Their 4-dimensional convex hull has nine tetrahedral facets T_ij obtained by omitting one label i from the first sign part and one label j from the second. Let F_ij be the occupied max face exposed by a normal minimizing on T_ij. For such an exposed pair of faces T,F the actual right neighborhoods of the local graph on F and T agree with the corresponding global neighborhoods: a right x=u-s, u in F, s in T, cannot have a left neighbor x+t outside F or with t outside T. All locally private rights are globally private.

Let L(R) count global right points of degree at least two whose full left neighborhood lies in R. Minimality gives score 1, each left point has at most one private right, L(R)<=|R|-1 for all nonempty R, and L(U)=n-1. These are the established minimal-witness lemmas. Write e_j for the number of global degree-j right points. For a tetrahedral F write a_j for the local counts, m_F=sum_{j>=2} a_j, s_F=|F|-m_F>=1, q_F=|F|-p_F with p_F locally private. Define
A_F=a_2-6, B_F=a_3-8, C_F=a_4-9.
All are nonnegative by the inherited exposed-face bounds; the [local defect-20 theorem](w5-two-pair-defect20-agent125.md) gives A_F+B_F+C_F>=20. This is the only computationally certified premise of our new numerical bounds. Counting incidence, 4|F|=p_F+2a_2+3a_3+4a_4, gives exactly

    C_F-A_F=q_F+3(s_F-1).

For global excesses X=e_2-15, Y=e_3-36, Z=e_4-81, let

    d2=4X-sum A_F, d3=2Y-sum B_F, d4=Z-sum C_F.
    ell=sum_F(A_F+B_F+C_F-20), Q=sum_F(C_F-A_F).
    t=# {F:s_F>=2}.

These incidence gaps and ell are nonnegative integers. Each pair of labels lies in three tetrahedra if the labels have the same sign, four otherwise; each exposed mixed triangle lies in two tetrahedra; each tetrahedral support belongs to one. Each pair has at least one degree-two right, each mixed triangle at least two degree-three rights. If J is a pair, r_J is the number of global degree-two rights with exact support J, and r_FJ the corresponding local count in a containing tetra, then its contribution to d2 is

    (4-m_J)(r_J-1)+sum_{F containing J}(r_J-r_FJ),   m_J in {3,4}.

Each summand is nonnegative. In particular d2=0 implies every global pair right appears in every containing tetra and r_J=1 for every same-sign pair. Similarly d3=0 means every degree-three right with a mixed triangle support occurs in both containing tetrahedra (and no excess outside the mixed supports). The contribution of a pure-sign triple, if present, is twice its global count. Finally Q>=3t.

Global incidence and score 1 give the identities

    p=336+4X+3Y+2Z+e_5,
    e_6=203+(n-p)+3X+2Y+Z.

Here the baseline counts e_2>=15, e_3>=36, e_4>=81 are those of the exposed-face lemmas.

## 2. Tight sets and Helly

Call a nonempty R tight when L(R)=|R|-1. L is supermodular, being a sum of indicators that individual hyperedges are contained. For intersecting tight A,B, sparsity forces equality in supermodularity, so A union B and A intersection B are tight and no hyperedge contained in A union B is contained in neither A nor B. If A,B,C are pairwise intersecting tight sets with empty triple intersection, (A union B) intersection C is tight. But it is the disjoint union of the tight sets A intersection C and B intersection C; no hyperedge crosses them by the previous equality for A,B. Its L is thus its cardinality minus two, a contradiction. This triple property implies finite Helly by repeatedly replacing two sets by their intersection (the triple property preserves pairwise intersection). A tetra with s_F=1 is globally tight since its m_F=|F|-1 local nonprivate rights all count in L(F).

**Normal-fan observation.** If occupied exposed faces have a common point, their corresponding minimum label faces have a common label. Indeed choose a vertex u of the common exposed face of conv(U). In the interior of its maximizing normal cone the minimum label is unique: each minimizing label s would give a globally private right u-s, and u has at most one. The unique minimizing label is constant on the connected cone interior, hence minimizes on every exposing normal in its closure. This proves the observation even when the occupied polytope is not known a priori to be full-dimensional (use the full-dimensional ambient normal cone at a vertex).

A perfect matching of the 3 by 3 facet grid means three cells in distinct rows and columns. Its label intersection is empty. If all three occupied facets were tight and pairwise intersecting, their occupied intersection would be nonempty by Helly, contradicting the normal-fan observation. Let d be the number of disjoint nonattacking occupied-facet pairs, i.e. pairs in distinct rows and columns. Each of the six perfect matchings must contain either a nontight facet or such a disjoint pair. Each facet occurs in two matchings and each nonattacking pair in one, so

    2t+d>=6.

For a disjoint nonattacking pair, its common label pair J has opposite signs; its two nonempty local degree-two right sets are disjoint, hence r_J>=2 and their combined missing incidences (r_J-r_FJ)+(r_J-r_GJ)>=r_J>=2. For each cross-sign J there are two possible nonattacking pairs among its four tetrahedra, using disjoint facets. Thus the charges do not overlap and d2>=2d.

## 3. Private-point bound

Put D=8X+6Y+4Z-540. Exact accounting yields

    D=3ell+Q+2d2+3d3+4d4 >=3t+4d.

With 2t+d>=6, D>=9 and D is even. To have D=10, necessarily t=3,d=0 (t<=2 gives at least 14, t>=4 gives at least 12). Then Q>=9 and the displayed identity forces ell=d2=d3=d4=0 and Q=10. All nine tetra have local defect 20; exactly three have s_F=2, all others s_F=1; total q_F=1.

As d2=0, every pair-support right belongs to every containing tetra. Thus all nine occupied facets pairwise intersect. The six tight occupied facets have a common point by Helly, and hence a common label. The only six-cell subset of the grid with a common label consists of two full rows or two full columns. By symmetry the three nontight facets form a full row.

For adjacent tetra F,G (same row or column), their common label triple T is exposed by the sum of their normals normalized to minimum zero; the occupied maximum face for this sum is F intersection G since the intersection is nonempty. With d3=0 its local degree-three count equals the global exact-support count 2+y_T (all such rights occur in both F,G). On that triangle, the incidence equation gives 2+y_T=2s_T+q_T. Consequently

    B_F = sum_{T subset T_F} y_T == sum_{T subset T_F} q_T (mod 2).

If u is locally nonprivate in the triangular intersection, it is locally nonprivate in at least one of F,G: otherwise its local private rights in F and G would have to be distinct, since the labels used must be the distinct extra labels outside T. This is forbidden globally.

Let E be the unique tetra with q_E=1. Each nontight F other than E has C_F-A_F=3, so defect 20 gives B_F odd. It therefore has a triangular intersection with positive q_T, whose adjacent tetra must be E. If E is tight, it is adjacent to at most one of the three nontight cells in the full row, impossible. If E is nontight, each of the other two nontight cells forces a positive q_T in its intersection with E. The unique locally nonprivate point of E therefore lies in the common intersection of all three nontight cells.

But their common label set J is a same-sign pair, and d2=0 gives exactly one global degree-two right with this support. Their nonempty common occupied intersection is the exposed max face for the summed normals. Within this pair face, finite components are chains along the nonzero label difference; a singleton would have two private rights, forbidden. A chain of k points has exactly k-1 degree-two rights (and one private right at each endpoint). Exactly one such right is available, so the common occupied face is a single two-point chain. Both points have a private right already in the pair face and hence in E, a contradiction. Thus D>=12, giving p>=612.

## 4. A second global constraint on triangle excess

We show

    Y >= 2 max(0,9-t-d2).

For each tetra F, consider its four triangles, each shared with an adjacent tetra G. There are six slots, one for each unordered pair of such triangles. The two triangles intersect in a pair J of labels; their two adjacent tetra and F form a triple of distinct cells containing J. Call this slot bad when the three local degree-two right sets for J have empty common intersection. We bound the total bad slots by d2.

For same-sign J the three containing cells form a row or column, and the same triple occurs in three slots. If their intersection of right sets is empty, every one of the r_J rights has at least one missing incidence and r_J>=2. Its contribution (r_J-1)+sum missing incidences to d2 is at least 3. For cross-sign J its four cells form a 2 by 2 square and the slots are exactly its four triples. Write k for the number of these triples with empty intersection and M for the total missing incidences. If k=1 or 2, M>=r_J>=2. If k=3 and M<=2, necessarily r_J=2 and each right misses exactly one cell; they must miss different cells since all four local sets are nonempty. Deleting either missing cell produces a good triple, contradiction. If k=4 every right misses at least two cells, so M>=4. Thus always M>=k. Summing over J bounds the bad slots by d2, and hence at most d2 tetra have any bad slot.

At each tight tetra F without a bad slot, the four adjacent triangular occupied intersections are nonempty and pairwise intersect: a common degree-two right in the corresponding triple of tetra yields its two left neighbors in all three. The four triangular intersections have empty total intersection by the normal-fan observation (the four label triangles omit each of the four labels). Thus some triangular intersection is not globally tight, by Helly. Its adjacent tetra G must be nontight, for otherwise the intersection of two tight sets would be tight. For this triangle R, m_R<=L(R)<=|R|-2, hence s_R>=2 and its degree-three count 2s_R+q_R>=4. Its exact global triangle support has excess at least 2 over baseline. Distinct tight F select distinct such triangles, because the other incident tetra is nontight and each triangle belongs to only two tetra. There are at least 9-t-d2 eligible F, proving the bound.

## 5. Full-degree bound

Let W=3X+2Y+Z. Summing local defects and using Q>=3t yields

    W>=180-X+d2+d3+d4,
    W>=7X+2Y+3t-d2,
    2W>=180+6X+2Y+3t.

Suppose W<=161. Then X>=19+d2, and 3d2+Y+(3/2)t<=14. If t+d2>=10, the latter left side is at least 30-(3/2)t>=16.5, impossible. Otherwise the triangle excess bound gives Y>=18-2t-2d2, so t>=8+2d2. As t<=9, d2=0 and t in {8,9}. The same inequalities imply X=19 and W=161. The first inequality (including ell) forces d3=d4=ell=0. Thus every local defect is 20 and the parity relation in Section 3 applies (all pair supports shared).

If t=8, the triangle excess bound and 3d2+Y+(3/2)t<=14 give Y=2. Then Q=W-7X-2Y=24, so all eight nontight scores are exactly 2 and every q_F=0. Every q_T=0 by the private-right argument, hence every B_F even. A nontight facet has local defect 2A_F+B_F+3 odd, contradiction.

If t=9, Y=0 and Q=28. All nine scores are 2 and total q_F=1. Every B_F=0 because their sum is 2Y. Each local defect is even, forcing q_F odd in each of the nine cells from 20=2A_F+B_F+q_F+3, contradiction.

Therefore W>=162, proving e_6>=365+(n-p).

## 6. Status and next steps

The global Helly constraints are exact mathematical deductions and do not invoke a new numerical optimization or retread the local census. The numerical conclusions inherit the scope and review status of the local defect-20 theorem. The accompanying diagnostic checks the finite incidence and scalar case analysis, not the analytic minimality or geometric lemmas. A stronger cross-facet search should use these constraints and local support identities simultaneously. The six-label W5 exclusion itself remains open.
