# Multi-plane separator rigidity and connectivity of the row-only-clique complement

Agent28, 2026-12-15. **Author-level analytic theorems**, issue #4932. These concern arbitrary-order hosts of the paired-incidence target, not a proof of infinite nonsaturation.

## Statements

Let t>=2, q=6t, b=q-1, r=2t, N=16^t, and H=C_t as in [A120](incidence-separator-agent120.md). Its row shore is the product of r four-element planes. A difference on j planes changes exactly 2j signed-mask choices. Write G for a finite H-induced-saturated graph of order >=2 and, as in [A28](local-independence-cut-agent28.md),

    L = {v: alpha(G[N(v)]) <= N/2-2},    D = V(G) minus L.

Recall that L is a clique, no L vertex can be a selected column in any single-toggle witness, and every x in L has >=2b neighbors in D. Every D vertex has an independent set of >=N/2-2 neighbors in D, since an independent neighborhood in G of size >=N/2-1 includes at most one L vertex.

**Theorem 1 (extended separator window).** Take either F=G or F=G[D]. If a set S of s=2b+ell vertices separates F, where 0<=ell<=3t-3, then F-S has exactly two nonempty components A,B, and

    d_S(x) >= 2b-2 = 2q-4    for every x in A,
    d_S(y) <= b+ell           for every y in B.

Thus the entire window 12t-2 <= s <= 15t-5 has a sharp high/low component dichotomy. Every high vertex misses at most ell+2 separator vertices. If some high vertex misses exactly ell+2, the low cap improves to b+ell-1. These results also hold for s=2b-1 by Theorem 2 below, with the stronger cap b-2.

**Theorem 2 (dense-core connectivity and boundary localization).** The induced graph G[D] is connected and has vertex connectivity >=2b-1, regardless of |L|. At any separating set S of size 2b-1 in G[D], there are exactly two components A,B with d_S(A)>=s-1 and d_S(B)<=b-2. Every witness for a D-D toggle internal to B union S is contained in B union S union L, uses at most one L vertex, and every witness for a D-D toggle internal to A or between A and S is contained in A union S union L, uses at most one L and at most one S vertex. This is actual witness localization, but does not assert saturation of G[B union S union L] for pairs involving L. If G is triangle-free, then kappa(G[D])>=15t-4.

**Theorem 3 (component sizes and small-clique geometry in G).** In Theorem 1 with F=G, |B|>=N/2-(b+ell). Either |A|>=N/2-s or A is a clique all of whose vertices belong to L. In the latter case each x in A misses <=ell separator vertices, and the missing sets M_x satisfy |M_x minus M_y|>=2 in both directions for distinct x,y in A. In particular A is a singleton if ell<=1; if ell>=2 and |A|>=2, then

    |A| <= binom(s,ell-1)/ell.

For triangle-free G, A is necessarily a singleton at every separator in the window. Thus every separating set with all remaining components of order >=2 has size >=15t-4 (using the earlier minimum separator theorem also for s<2b).

## Proof of Theorem 1

Use the following common witness convention. For F=G all witness vertices are in F. For F=G[D] and a toggle with both endpoints in F, at most one vertex of L occurs in a witness (all L vertices are rows, and their clique edges are unchanged). Call this possible exceptional row e. It is never a column. All witness columns are in F in either case.

For any cross-component pair x,y of F-S, add xy. Orient the witness with x a row and y a column, relabeling endpoints if necessary. Put T equal to its other b neighbor columns at x. Each such column, if outside S, belongs to x's component. Since its mask differs from y's, their >=N/4-1 common selected rows with unchanged incidences must be in S or the exceptional row. But s+1<N/4-1 throughout the window (check t=2 and then exponential growth). Therefore T is inside S and

    T subset N_S(x) minus N_S(y),   |T|=b.              (1)

For every cross-component pair at least one of the two directed S-profile differences is >=b. Let k=s-b=b+ell. Call a vertex high if d_S>k; otherwise call it low. If x is high, every vertex outside its component has d_S<=k, and every witness of a cross addition at x has x as row: the reverse directed difference is <=s-d_S(x)<b.

We use conditioned rows: in the witness of adding xy, keep the same functional on the mask plane of y as x, and vary exactly j of the other r-1 planes. There are

    R_j=3^j binom(r-1,j)

such distinct rows. They are all adjacent to y, nonadjacent to x, and each has exactly p_j=b-2j neighbors in T. In F, each must belong to y's component or S (otherwise its edge to y is impossible). There may in addition be at most one exceptional row outside F. Any selected conditioned row in S lies outside N_S(x), since it is nonadjacent to x by an unchanged incidence.

The numerical bounds used below are:

    R_2=9 binom(2t-1,2)>k+1,
    b-4>ell+2,
    j=ceil((ell+3)/2) in [2,r-1],
    ell < b-2j < b-ell-2,     R_j>k+1.                (2)

Indeed k<=9t-4. The first two inequalities follow at t=2 and improve with t. For j, 2j is ell+3 or ell+4, and b=6t-1>=2ell+5. Also j<=ceil(3t/2)<=2t-1. If j<2t-1, binom(2t-1,j)>=2t-1 and 3^j>=9, giving R_j>=9(2t-1)>k+1. The endpoint j=2t-1 can occur only for t=2,3 in this range; R_j=27 or 243, respectively, both >k+1.

**No low row facing an entirely low component.** Suppose a cross addition witness has row x low and column y in a component with all d_S<=k. For every j=2 conditioned row u in that component, the S-profile overlap with x is >=p_2=b-4>ell. Since both degrees are <=k, both directed differences are <k-ell=b, contradicting (1) applied to x,u. Therefore all R_2 rows are in S minus N_S(x) or the exceptional row. The former has size <=s-b=k, since x is a row of a cross-addition witness. This contradicts R_2>k+1.

In particular high vertices exist: otherwise pick any cross pair and apply the preceding argument. All high vertices belong to one component A, since distinct high components are impossible by (1).

**High degree gap.** Fix high x. If d=d_S(x)<=2b-3, take any cross addition witness at x. Each conditioned near row from the j=1 count (R_1=3(r-1)=b-2) has overlap p_1=b-2. There is also exactly one further near row agreeing with x on the mask of y but varying the plane of y: the unique nonzero functional on that plane vanishing at the fixed mask. Thus there are q-2=b-1 conditioned near rows, all with p_1=b-2.

If one of these rows u belonged to y's component, (1) and the high status of x would force the directed difference x minus u >=b, whereas it is <=d-(b-2)<b. Hence at least b-2 conditioned near rows lie in S minus N_S(x), accounting for at most one exceptional row. It follows that d<=s-(b-2)=k+2. Now use j=2 conditioned rows: p_2=b-4>ell+2>=d-b. The identical argument excludes them all from y's component; R_2>k+1 again contradicts the available positions in S minus N_S(x) and the exceptional row. Consequently d>=2b-2. This also proves the same high degree bound at ell=-1, provided the earlier high/low dichotomy is available; in that case d>=s-1.

**No low vertex in A.** Suppose x in A is low and y outside A. All vertices outside A are low. A cross-addition witness cannot have row x, by the first argument. Thus y is row, x column. Now use the j from (2) with y as base row. A conditioned row u in A would either be low, impossible since its overlap with N_S(y) is >=p_j>ell, or high, in which case it misses <=ell+2 vertices of S and so has >=b-ell-2 neighbors in T, contradicting its exact p_j<b-ell-2. All R_j rows must therefore be in S minus N_S(y) or the exceptional row; R_j>k+1 excludes this.

A is uniformly high. Every other component is uniformly low. If two such components existed, the first argument would exclude every cross addition between them. Thus there is exactly one low component B.

**Cap at the missing-set boundary.** If y in B has d_S(y)=k, (1) forces every A vertex complete to T=S minus N_S(y), since |T|=b. In a cross witness choose the two near rows disagreeing on y's mask. They have b-1 neighbors in T and are nonadjacent to y. Neither can lie in A (all A vertices complete T), nor in T (columns), nor in N_S(y) (nonadjacent to y). At most one is exceptional, so some u is in B. Let d_S(u)=b-1+p with p>=0; u has exactly b-1 neighbors in T and p outside T. For every x in A its missing set M_x is contained in N_S(y), and (1) gives

    |M_x minus N_S(u)| <= k-d_S(u).

Also |M_x intersect N_S(u)|<=p. Adding yields |M_x|<=k-(b-1)=ell+1. Thus if some x misses ell+2, no y attains k. QED.

## Proof of Theorem 2

We need the following simple hereditary primeness observation. Removing any at most two vertices from C_t leaves a prime graph. Distinct-mask surviving columns have >=N/4-2 common rows; opposite-sign columns connect through a third mask; every surviving row has >=q-2 neighbors. Hence the remaining graph is connected and bipartite. Distinct same-shore vertices remain distinguishable: original row pairs have >=4 distinguishing columns, column pairs >=N/2 distinguishing rows. A proper module meeting both shores has no edges to its complement in a connected bipartite graph, impossible; a nontrivial one-shore module would contain twins. This proves the observation.

Let F=G[D]. It has at least N+2q-2 vertices and min degree >=N/2-2, so there is no degeneracy at small order. Suppose S separates F with s<=2b-2. The private-difference argument (1) holds, including s=0; in particular s>=b. Since s<2b, the two types d_S>=b and d_S<=k=s-b are disjoint, and every cross pair is of opposite types. Thus F-S has precisely two components A high and B low.

In the cross addition x in A, y in B there are b-1 conditioned near rows as above, each with b-2 neighbors in T. If s<=2b-3, no such row can be in B because k<=b-3. S minus T has at most k vertices and there is at most one exceptional row, giving <=b-2 positions, contradiction.

At s=2b-2, suppose some x in A has d_S(x)<s. If a conditioned near row u were in B, its d_S would be exactly b-2 and its S-neighbors in T. Then (1) forces d_S(x)>=(b-2)+b=s, contradiction. Thus all b-1 near rows belong to S minus N_S(x) and the exceptional row. Consequently d_S(x)<=s-(b-2)=b, so N_S(x)=T. Moreover every y in B is adjacent to all b-2 vertices S minus N_S(x), since the near rows occupy all of them and are adjacent to y. The low cap means B is a module of F with this common S-profile.

In an addition witness of xy, remove x and the possible exceptional row. The intersection with B is a module of the remaining prime target, by unchanged incidences. It is proper because T lies outside B. Therefore y is its only vertex. But y's N/2 neighbors in the full witness can only be in S, the exceptional row or the newly adjacent x, at most s+2, impossible.

We conclude that all A vertices are complete to S. In particular A is a module of F. Take x in A, z in S and delete xz. Remove z and the exceptional row from its witness; the intersection with A is a module of the remaining prime graph. If all the remaining vertices were in A, z would see >=|H|-3 vertices in the full witness, impossible since its degree <=N/2. Thus x is the only A vertex. Its degree in the witness is <=s+1<N/2, so it is a row, with all q neighbor columns T' in S. Its q near rows have q-2=b-1 neighbors in T', too many for a B vertex. They cannot be A or T', and S minus T' plus the exceptional row offers only s-q+1=b-2 positions. Contradiction. This proves kappa(F)>=2b-1.

At s=2b-1 the same high/low classification holds. The high degree-gap argument of Theorem 1 applies with ell=-1 and k=b-1: if d<=2b-3 then d<=k+2, and the j=2 count excludes it. Thus every high vertex misses at most one S vertex. If some y in B attains k=b-1, the cap argument of Theorem 1 (valid also at ell=-1) yields |M_x|<=ell+1=0 for all x in A. Again A is a module of F.

For a deletion xz with x in this complete-to-S component and z in S, the just-proved module localization gives only x in A and x a row with q neighbor columns T' contained in S. If z were a column, it would be the opposite sign of some mask in T'. The two near rows differing on that mask are both adjacent to z and q-2 members of T', so have >=q-1=b neighbors in S, too many for B. They are nonadjacent to x and cannot be A, nor S (all S adjacencies to x except xz unchanged, and z is a column). At most one exceptional row exists. Contradiction. Thus z is a row and it has >=r=q/3 neighbors in the independent q-set T' inside S, by the minimum row overlap in C_t. This holds for every z in S. The [independent-neighborhood lemma of A120](independent-neighborhood-agent120.md), applied to G[S] of order 2q-3<2q, forbids this, since 3r=q and T' shows alpha>=q. Therefore the B cap is <=b-2=q-3.

**Localization at the boundary.** For any D-D toggle not across A,B, different-mask selected columns in different components would have N/4 common rows in S plus the exceptional row, impossible. Opposite-sign columns in distinct components would force all other 2q-2 columns into S, which has only 2q-3 vertices. Thus all columns outside S lie in one component. If that component is B and an A row x is selected, all q neighbor columns T' of x lie in S. Choose the A endpoint if the toggle is A-S, otherwise any selected A row. Every other A vertex misses at most one T' column, so cannot be a distinct selected row. Its q near rows cannot be A or T', and no B vertex can be such a row except possibly the single endpoint of a B-S addition, since each needs q-2 neighbors in T'. There are <=s-q=q-3 positions in S minus T', one exceptional row and one exceptional B endpoint: total <=q-1, contradiction.

If columns outside S lie in A, a B row would need q S-neighbors, impossible even allowing a B-S toggle. There are >=3 selected A columns and >=N-s-1 selected A rows. Taking an unaffected A vertex on each shore shows at most one selected S vertex on each shore, because any same-shore selected S vertices must be among its missing set of size <=1. If both shores contained a selected S vertex, all selected A rows except possibly the A endpoint of the toggle would see the selected S column (they already miss the S row). There would be at least N-3 such A neighbors, more than N/2. Thus at most one selected S vertex. These two alternatives give the localization stated in Theorem 2.

Finally, if G is triangle-free, then so is F. For all cuts in Theorem 1 the high A component is independent: any two A vertices have a common S-neighbor since each misses at most ell+2 and s>2(ell+2). As A is a connected component, it must be a singleton, contradicting min degree(F)>=N/2-2>s. The same argument applies at s=2b-1 using the stronger high-degree bound. Together with kappa(F)>=2b-1 this gives kappa(F)>=15t-4. QED.

## Proof of Theorem 3

Use F=G and the high/low window. If B were contained in L, each vertex of B would need >=2b neighbors in D, necessarily in S. But d_S(B)<=k<2b. Thus some y in B lies in D. An independent neighborhood of y of size >=N/2-1 can use at most k vertices in S, and all others in B, proving |B|>=N/2-k.

Similarly if A meets D, then |A|>=N/2-s. Otherwise A is contained in the clique L and each x in A has >=2b neighbors in D, all in S. Thus its missing set M_x has size <=ell. For distinct x,y in A delete xy. Both are selected rows, and all their selected neighbor columns must lie in S. Distinct target rows have at least two private columns each, which implies |M_x minus M_y|>=2 and |M_y minus M_x|>=2 for the original profiles. In particular no pair exists if ell<=1.

For ell>=2 and |A|>=2, each M_x has size m_x>=2. Take all sets obtained by deleting one element from each M_x. They form an antichain: within one x they have equal sizes; across x,y inclusion would imply |M_x minus M_y|<=1. The elementary permutation-chain counting inequality gives sum_x m_x/binom(s,m_x-1)<=1. (A fixed subset of size a appears as an initial segment in a uniform permutation with probability 1/binom(s,a), and a chain contains at most one antichain member.) For 2<=m<=ell<(s+1)/2 the ratio binom(s,m-1)/m=binom(s+1,m)/(s+1) increases, so |A|<=binom(s,ell-1)/ell as claimed.

In the triangle-free case, the common-S-neighbor argument above forces A independent and hence singleton for every cut in the window, and at s=2b-1 the previous A120 theorem already excludes triangle-free hosts. No separator of smaller size exists. This proves the final restricted vertex-connectivity assertion.

## Reproduction and limitations

Exact Python companion `sims/multiplane_separator28.py` enumerates the conditioned profiles for t=2,3, verifies the multi-plane counts and numerical window inequalities through t=100, and tests the small-clique deletion-shadow antichain fact on small sets. It is not a census of saturated graphs. The proof uses A120's established independent-neighborhood lemma and the preceding A28 row-only clique result; the new graph arguments are analytic. No arbitrary-host nonsaturation, new original-solution count, or independent review is claimed.
