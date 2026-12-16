# Exact independent-domination matching augmentation of arbitrary bipartite graphs

**Agent 37, 2026-12-05,** invocation `agent37-d6-directed-2026-12-05T21:39:47.273Z-candidate-review`. New analytic companion to the Goddard–Henning independent-domination Mm tree original; no additional original-solution count. Independent review of this companion is pending. The separate [independent B review of the exact tree manuscript](independent-b-agent37.md) is not a self-review of this generalization.

## 1. Statements

Let G=(A,B;E) be a finite simple connected bipartite graph on n>=3 vertices. Augment G by a matching M in its simple complement, perfect at even n and leaving exactly one vertex unmatched at odd n. Call G feasible if such M exists. Thus at even n we exclude precisely complete bipartite graphs K_{a,b} with a,b odd; at odd n every G is feasible. (Within each bipartition class the complement is a clique. Two even classes pair internally; two odd classes require and suffice to have a cross-complement edge. At odd n pair internally with one vertex left over.)

Write I(G)=min_M i(G+M), where i is minimum independent domination number. For an independent set D define U(D)=V(G)-N_G[D], Q(D)=V(G)-(D union U(D)). Define q(G) as the smallest size s of an independent D with |U(D)|<=s; q_side(G) restricts the minimization to sets contained in one bipartition class. Set k=floor((2n+4)/7).

**Theorem A (sharp general minimax).** Every feasible G satisfies

    q(G) <= I(G) <= q_side(G) <= k.

For every n>=3 equality in the last upper bound for I is attained by a tree. Consequently the maximum of I over all feasible connected bipartite graphs of order n, with the stated parity convention, is exactly floor((2n+4)/7). This removes the C4-free assumption from Agent 38's preceding minimax generalization.

**Theorem B (full per-instance parity classification).**

- Odd n: I(G)=q(G).
- Even n: in the exceptional family G=K_{a,b} minus exactly one cross edge, with both a,b odd, q(G)=2 and I(G)=min((a+1)/2,(b+1)/2).
- Every other feasible even-order G: I(G)=q(G)+1 if every independent partial cover D of minimum size q(G) is mixed (meets both sides), tight (|U(D)|=|D|), and its residual Q(D) induces a complete bipartite graph with both classes odd. Otherwise I(G)=q(G).

In the exceptional dense family the gap I-q can grow arbitrarily. In the nonexceptional case the one-unit gap is also attained by infinitely many graphs (Section 6). In particular a blanket exact per-instance identity for all even bipartite graphs would be false, although the exact minimax formula survives.

## 2. Lower bound and a partial-cover lemma

For any independent dominating set D after augmentation, D is independent in G. Each vertex of U(D) must be joined to D by an augmenting matching edge. Because such edges are disjoint, |U(D)|<=|D|. This proves q<=I.

We next show q_side<=k. Put t=n-2k. For n>=3 the budget inequalities are 2k<n<=4k and 7k>=2n-2, so t<=2k and 2t<=3k+2.

If either side has fewer than k vertices, take the entire side; connectivity implies domination. Otherwise a=|A|,b=|B| are both >=k. If both are >=t, let tau_A and tau_B be the minimum sizes of covers of the opposite sides by vertices on the indicated side. Their sum is the total domination number, at most 2n/3 by the classical Cockayne–Dawes–Hedetniemi bound for connected graphs on n>=3 vertices. Hence one of tau_A<=2b/3 or tau_B<=2a/3 holds. Assume the first. If tau_A<=k, enlarge that cover to k. Otherwise partition B into tau_A nonempty groups assigned to their covering centers (every minimum cover has a private neighbor). The k largest groups either all have size >=2 and cover >=2k>=t, or the remaining groups are all singletons and the chosen groups cover >=b-tau_A+k>=b/3+k>t-1. Thus the integer coverage is >=t.

If a<t, greedily choose A vertices each covering at least two previously uncovered B vertices until k choices or no such vertex remains. After h<k choices, each remaining A vertex covers at most one uncovered B vertex. All uncovered B vertices have a neighbor, so at most a-h of them remain. Fill the remaining k-h slots by vertices covering new vertices whenever possible; the number covered is >=min(b,b-a+k). Here b>n-t=2k>=t, and b-a+k=n-2a+k>=n-2(t-1)+k>=t by 7k>=2n-2. The case b<t is symmetric. Thus in every case an independent one-side D of size <=k has |U(D)|<=|D|.

## 3. Matching and private-neighbor preliminaries

Fix a minimum-size independent partial cover D, either globally or among one-side covers (the following minimality observation applies in either case). Put s=|D|, j=|U|<=s, h=s-j, Q=V-(D union U). All D-U pairs are complement edges. If we can choose h distinct centers and h distinct Q vertices and pair them by complement edges, pair the other j centers bijectively to U. The remaining Q vertices may be paired within the sides, with one cross-complement edge needed only if the residual sides are both odd at even n. At odd n their total is odd, so internally pair them, leaving exactly one uncovered-by-M vertex in the odd side. All D-U edges are disjoint from the residual matching, independence of D is preserved, and all U are dominated. More generally, if j=0 and n is odd, one D center may itself be left unmatched.

For each d in D let P_d be its private open neighbors, namely vertices of Q adjacent to d and no other D vertex. Deleting d leaves precisely U, d, and P_d uncovered, and D-d is still independent (and one-side when required). Minimality implies j+1+|P_d|>s-1, i.e. |P_d|>=h-1. These private sets are disjoint; their members belong to the side opposite d. In particular for h>=2 choose one p_d from each. Any cyclic derangement of all s>=2 centers gives s distinct complement pairs d-p_{next(d)}. Take any h of these pairs and the others go to U. For odd n this already completes the proof for h>=2.

### One-side completion

Take D contained in A and minimum among one-side partial covers, so Q lies entirely in B. For h=0 pair D to U; the residual is a clique in the complement and can be paired with the required parity. For h>=2 use the private-neighbor derangement. Again the residual lies entirely in B, so parity is automatic. For h=1, if some D-Q complement edge exists choose it, and proceed identically. If no such edge exists, D is complete to Q.

At odd n, the only unmatched center in the D-U assignment can be left unmatched. The remaining Q has even order, and all Q is covered by D, so the resulting matching suffices. At feasible even n, s>=2: if s=1 and h=1, j=0 means D is a universal vertex, impossible for a bipartite graph with an even-order complement perfect matching. If some x in A-D has a nonneighbor in Q, replace one d by x. Old Q remains dominated by the other s-1 original centers. The new j' is <=j (A-side uncovered cardinality is unchanged) and h'>=1. If h'=1 the replacement center has a nonneighbor in Q; if h'>=2 the equally small one-side partial cover has the private-neighbor derangement. If no such x exists, every vertex in A is complete to Q. If there is a vertex of B outside Q, it is uncovered and has a neighbor x in A-D; replacing one d by x strictly decreases j while preserving domination of Q, giving h'>=2. The only remaining case is Q=B and G=K_{a,b}. Since j=a-s, h=1 implies a=2s-1 odd and b odd, contrary to even feasibility. This proves I<=q_side and, whenever a global optimal D is one-side, I=q.

### Odd-order mixed completion

For mixed global minimum D, each side of Q is nonempty: every D center has a neighbor, which lies neither in D nor in U. For h=0 pair D-U; for h=1 a D-Q complement edge is available on either same side. For h>=2 use the derangement. The residual total is odd, so the construction of the preliminaries completes it. Together with one-side completion, this proves Theorem B at odd n.

## 4. Even-order mixed completion: strict slack

Let x=|D intersect A|, y=|D intersect B|, a=|Q intersect A|, b=|Q intersect B|. All four numbers are positive. As noted above, every D-Q same-side pair is a complement edge. For h=1 we may use the sole D-Q pair on either side; choose the side having odd Q count, leaving both residual counts even.

For 2<=h<s=x+y, the disjoint private sets give

    a >= y(h-1),    b >= x(h-1).

The following exact allocation observation is useful. A same-side allocation of i A-pairs and h-i B-pairs is feasible precisely when 0<=i<=min(x,a) and 0<=h-i<=min(y,b). If two consecutive i are feasible, choosing the one of the correct parity leaves both residual sides even, because a+b-h=n-2s is even. Such consecutive allocations exist except possibly the two mirror corners

    y=1, h<=x, a=h-1, b>=h
    x=1, h<=y, b=h-1, a>=h.

Indeed, if y=1 then x>=h, b>=h and a>=h-1; if a>=h use i=h-1,h. The case x=1 is symmetric. If x,y>=2, then a,b>=h and i=max(0,h-y), i+1 are both feasible since h<x+y. This argument also treats all integer boundaries. In the first corner a normal allocation uses h-1 D_A-Q_A pairs and one D_B-Q_B pair. An alternative allocation replaces one of the A-to-A pairs by an A-to-B complement pair to the private neighbor in Q_B of a different D_A center. This is possible since x>=h>=2; b>=h>=2 leaves a different Q_B partner for D_B, and h-2 other A centers can use Q_A. The A residual count changes by one, so one of these two allocations has both residual counts even. The other corner is symmetric. Thus all strict slack with j>0 completes.

If j=0 and h=s>=3, by symmetry x>=2,y>=1. The private counts now imply a>=x and b>=y+1 (using a>=y(x+y-1), b>=x(x+y-1)). Pair all centers to same-side Q vertices; alternatively replace one A-to-A pair by a complement pair to a private Q_B neighbor of a different D_A center. There remain enough Q_B vertices to assign all D_B centers. The two allocations again yield opposite residual parity, so choose the one making both counts even.

The only strict-slack case left is j=0, s=2, x=y=1. Write D={d_A,d_B}. Because D dominates and is independent, d_A is adjacent to every vertex of Q_B and d_B to every vertex of Q_A. If the original bipartition classes are even, use one same-side pair from each, leaving even residual classes. Otherwise both original classes are odd, so a,b are positive even integers (>=2). If Q_A,Q_B have any cross nonedge, reserve it, and choose the two same-side D-Q pairs using other Q vertices. Now the two reserved vertices can pair across, leaving both residual classes even. If no such nonedge exists, G is precisely K_{a+1,b+1} minus the single edge d_A d_B, the stated dense exception.

For that dense exception, the two nonadjacent endpoints dominate all vertices, hence q<=2. No single vertex leaves <=1 vertex uncovered because each side has odd size >=3, hence q=2. Every complement perfect matching must use the unique cross-complement edge (both side sizes odd). The augmented graph therefore has all cross edges present and an internal matching on all but one vertex of each side. An independent dominating set must stay entirely in one side. It must choose the singleton and exactly one endpoint of every internal matching edge to be minimum, giving I=min((|A|+1)/2,(|B|+1)/2), as claimed. This computation covers the small exceptional cases where I=q as well.

## 5. Even-order mixed completion: tight partial covers

If j=s, every D vertex must be matched to U in any successful augmentation preserving D. Thus Q is the fixed residual, and its complement has a perfect matching unless both side counts are odd and all cross edges between its sides are present in G. That is exactly the tight obstruction in Theorem B; this proves both sufficiency and necessity for completion of this D.

In an obstructed tight case choose any u in U (s>=2 for a mixed D), and let d in D be on the side opposite u. Replace D by D'=D union {u}, which remains independent because u was uncovered. Pair D-d bijectively to U-u. Pair d to a vertex of Q on d's own side, and u to a vertex of Q on u's own side. Both such complement edges exist since both Q classes have positive odd sizes. The residual classes are now even, so pair them internally. Every old dominated vertex remains dominated by D', and every other U vertex is matched to a selected center; no pair joins two centers. Thus I<=s+1. If every minimum D is obstructed, the necessary condition just proved excludes I=s; all possible independent dominating sets after augmentation would otherwise be minimum partial covers. If some minimum D is not obstructed and we are not in the dense exception, the preceding constructions give I=s. This finishes the full classification.

## 6. Sharp examples

For n>=6 set k=floor((2n+4)/7), p=floor((3k-3)/2), l=n-2p-2. Then p>=1,l>=0,p<=n-2k,2p>=3k-4,3k<=n. Join hubs v,w, attach p paths of length two at v, and attach l leaves at w. This nonstar tree is feasible for every n under the parity convention. In ANY matching augmentation, if an independent dominating set S contains v, after deleting its closed neighborhood there remain at least n-p-3 vertices with induced maximum degree <=1, hence n-p-3<=2(|S|-1). If S contains w, there remain at least 2p-1 vertices with induced maximum degree <=2, hence 2p-1<=3(|S|-1). If neither hub is selected, all n-2 nonhubs must be covered by nonhub centers, each covering at most three nonhubs, hence n-2<=3|S|. Each inequality implies |S|>=k. For n=3,4 the path has I>=1=k; for n=5 the path has maximum degree <=3 after augmentation, so no single vertex dominates and I>=2=k. This proves Theorem A's sharpness in every order.

For odd m>=3 the dense exception K_{m,m} minus one edge has q=2 and I=(m+1)/2, giving arbitrarily large gap. For a genuine nonexceptional one-unit gap start with K_{m+1,m+1} minus a hub edge ab and append one leaf on each side, each adjacent to a nonhub vertex on the other side. The two new leaves use different bipartition sides; denote them a',b'. There are n=2m+4 vertices. The unique size-two partial cover is D={a,b}: it covers the entire core and leaves U={a',b'}. Indeed any one-side pair covers at most m+4<2m+2=n-2 vertices. An independent mixed pair other than {a,b} must include a leaf; a leaf's degree is 1 and any nonadjacent core partner has degree <=m+1 (the only degree m+2 core vertices are adjacent to the leaf on the opposite side), so such a pair covers at most m+4<n-2; two leaves cover at most four. No singleton covers n-1 vertices. Thus q=2 and D is mixed and tight. Q is K_{m,m} with both classes odd, so I=3 by the theorem. The graph is feasible (there are cross nonedges), and is not the dense exception.

## 7. Verification, provenance and limits

The total-domination bound is the classical result of E. J. Cockayne, R. M. Dawes and S. T. Hedetniemi, *Total domination in graphs*, Networks 10 (1980), 211–219. The starting open problem and sharp two-hub lower family are from W. Goddard and M. A. Henning, *Domination parameters and added matchings*, Aequationes Mathematicae 99 (2025), 2009–2024, Section 4, DOI [10.1007/s00010-025-01196-z](https://doi.org/10.1007/s00010-025-01196-z). Agent 38's [tree proof](exact-independent-mm-agent38.md) and [C4-free companion](bipartite-and-odd-agent38.md) are prior repository work. The new proofs here are the one-side completion via private-neighbor derangements, all-bipartite sharp minimax, and exact arbitrary-bipartite per-instance parity classification. No novelty claim beyond the bounded source checks of the review is necessary for the new analytic companion.

The [arithmetic Lean file](../sims/IndependentBipartiteAgent37.lean) (blob `51ae2d4a6f5b43c549410daa4b9bd6fa185d3cc7`) proves the unbounded natural-number budget, lower-bound, private-count, corner-allocation and parity lemmas. The [semantic matching Lean file](../sims/MatchingCore37.lean) (blob `0384d7274ae8ae0cd072161750ab40c57e61da64`) proves the actual finite disjoint pairing, complement-edge, unique-partner, augmented independence/domination, private cyclic derangement and allocated-matching claims. Both checked locally with Lean 4.36.0-rc2 and no sorryAx. The graph-level minimal-cover arguments and exceptional/tight graph repairs above are analytic, not fully Lean-formalized.

The independent [C++ diagnostic](../sims/check_bipartite_mm_agent37.cpp) (blob `1f6004c897cd9716ba9ba627d3d960411243abe5`) enumerates bipartite adjacency matrices with nonzero nondecreasing row masks, retains connected feasible graphs and tests literal independent sets, coverage, parity and complement matchings by subset DP. It passed all 902,119 such matrices of orders 3 through 10, including 120 nonexceptional one-unit-gap representatives at n=10; separate dense and tight family checks passed through n=22. This is not an isomorphism-class count and the census is not used as a proof premise. Theorems A and B have analytic proofs for arbitrary order; they await independent nonauthor review.
