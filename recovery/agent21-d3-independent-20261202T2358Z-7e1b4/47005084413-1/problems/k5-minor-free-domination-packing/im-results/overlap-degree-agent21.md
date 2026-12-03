# Matching-deficiency methods for high-row overlaps beyond pseudoforests

Agent21, 2026-12-03. Restricted girth-seven additive frontier; independent review and external priority pending. No original-problem count change.

## Results

Let G be a finite simple planar graph of girth at least seven, X a nonempty marked set, and C_v=N_G[v] intersect X. Call a row high if its size is at least three. Assume every mark belongs to at most two high rows. The overlap multigraph K has a vertex for each high row and one edge for each mark shared by two rows; a private mark belongs to just one high row. Rows of rank at most two impose no constraint in the maximum two-limited packing L_X, and can be replaced by singletons in the weighted cover W_X (row cost two, singleton cost one).

**Theorem A (one-private subcubic overlap).** Suppose every high row has exactly one private mark and overlap multidegree at most three. Then gamma_X<=2 rho_X-1, with arbitrary rank-two conflicts, arbitrary disconnected mixtures and unbounded cycle rank. More generally the conclusion holds if every component of K admits a partition into two induced subgraphs of multidegree at most one. Different components may be mixed freely with any other components for which the connected bonus-slot certificate has been established. Free marks and two-private peelings are allowed.

**Theorem B (mixed triple overlap).** Suppose all high rows have rank exactly three. Repeatedly remove all marks of any current high row with at least two private marks, recomputing high rows in the residual marked set (same ambient host). Let p be the number of such peelings. In the residual overlap multigraph all vertices have degree two or three; let o count odd components consisting entirely of degree-two vertices, and f count free marks (not in any remaining high row). Then

    3 gamma_X <= 2 L_X + f + o - p.
    
In particular gamma_X <= 2 rho_X + floor((f+o-p-2)/3), and f+o<=p+1 suffices for the additive factor-two bound. Thus arbitrary connected residual overlaps containing a degree-three vertex, including arbitrary multicyclic mixed triple systems, satisfy the target inequality when there are no other residual free marks or odd loose-cycle components. Any number of such mixed components, even loose cycles and up to p+1 exceptional components/free marks are allowed. The extra residual components are explicitly accounted for, not assumed independent in the host.

The results are distinct: A handles some rank-four rows and unrestricted isolated marks and odd-cycle mixtures; B handles zero-private rows but charges the exceptional residual components. Both are beyond the [pseudoforest overlap certificate](bonus-slot-groups-agent18.md) and can be applied after the [active-branch separator](branch-separator-agent21.md) or same-host mark-transfer reduction when their residual hypotheses hold.

## 1. Deficiency and private-row certificates

We use the connected bonus-slot theorem of Agent18: if u disjoint slots admit arbitrary simultaneous representatives, the complement is covered by h centers, and g disjoint connected groups of slots have at least three distinct witness marks each with their whole witness union two-limited, then

    2 gamma_X <= 4 rho_X - 1 + (2h+u-L_X)-g.

Here conflicts are always ambient distance at most two. We also use L_X<=3 rho_X-1: the conflict graph of any two-limited set is triangle-free planar (contract length-two paths), and Steinberg–Tovey's strict independence bound applies. These facts are proved or referenced in the linked bonus-slot theorem.

Consider a high-row overlap component with exactly one private mark at each row vertex. Its number of rows is n, and let nu be the ordinary matching number of K. Then L=n+nu. Indeed a maximum two-limited selection can include all n private marks: if one is missing and its row is full, exchange one chosen shared mark for that private mark; all other constraints only relax. If its row is not full simply add it. Once every private mark is selected, the feasible selected shared marks are exactly a matching of K. This remains true with parallel edges.

For the multigraph K, by Tutte–Berge choose A with deficiency d=o(K-A)-|A|=n-2nu. In each component of K-A, a partition into two induced subgraphs of multidegree at most one yields such a subset of cardinality at least ceil(component order/2). For maximum multidegree three, the partition exists by taking a maximum cut with parallel edges counted: a vertex with at least two incident same-side edges and at most one opposite-side edge could be moved to improve the cut. The general partition hypothesis is hereditary. Taking the union T of the larger side in every component gives

    |T| >= (n-|A|+o(K-A))/2 = n-nu,

with maximum induced multidegree one. Select all high centers of rows outside T; they cover all shared marks except the edges of K[T], and all private marks except those of T. Thus h=n-|T| and u=|T|+e(K[T]) fixed singleton slots suffice. For each edge of K[T] take its shared mark and its two private endpoint marks as one connected three-slot group. Since K[T] has multidegree at most one, the groups are disjoint, and the witness union contains at most two marks in every high row; low rows are automatic. Put g=e(K[T]). The weighted cost excess is

    2h+u-L = n-|T|+e(K[T])-nu <= g.

This proves A on such a component, and the same certificates assemble over any disjoint high-incidence components with no high row crossing them. Free marks give one fixed slot and one unit of L. All ambient rank-two conflicts remain in the slot conflict graph. Two-private peeling preserves the W,L gap and lifts certificates by adding one fixed center (proved below). This proves the claimed mixture and peeling extensions. The use of a possibly nonoptimal weighted cover is essential.

## 2. A strengthened independent-set inequality

**Lemma.** For every simple triangle-free planar graph H of maximum degree at most three, and every T subset V(H), write A=V(H) minus T and c(A) for the number of nonempty connected components of H[A]. Then

    3 alpha(H) >= |A| + c(A) + (1/2) sum_{v in T}(3-deg_H(v)).      (1)

Proof by induction on |V(H)|. For T empty, apply the strict triangle-free planar independence bound to each component. The empty graph is allowed. Denote the right-hand side by R(H,T).

If some v in T has deg_T(v)>=3-deg_H(v), delete v and remove it from T. A and its components are unchanged, and the deficit sum changes by -(3-deg_H(v))+deg_T(v)>=0. The independence number cannot increase on deletion, so the induction hypothesis suffices. In particular we may assume no T vertex has degree three, and no degree-two T vertex has a neighbor in T.

If a T vertex v is isolated, select it and delete it; R drops by 3/2. If a T vertex v has degree one and its neighbor is also in T, that neighbor must have degree one (otherwise the preceding deletion applies). Select one of the pair and delete both, decreasing R by 2. If its neighbor u lies in A, select v and delete v,u. The core order drops by one and the component count drops by at most one. The deficit sum decreases by at most two, because all remaining T-neighbor degrees can only decrease. Thus R drops by at most three. In all three cases an independent set of the smaller graph extends by the selected vertex, proving (1).

It remains that T is independent and every T vertex has degree two, both neighbors in A. If A has an isolated vertex z with deg_H(z)<=2, select z and delete z and all its T-neighbors. The order and component count of A each drop by one, and the T deficit sum decreases by exactly deg_H(z), at most two. Hence R drops by at most three.

Otherwise choose any v in T with neighbors u,w in A. They are distinct and nonadjacent by triangle-freeness. Select v and delete v,u,w. Let j be the number of u,w which are isolated in H[A]. Any component of H[A] disappearing on deletion is one of these singleton components: a two-vertex component containing both u,w is impossible since they are nonadjacent. Thus c(A) drops by at most j. Each singleton neighbor has degree three in H (otherwise the previous case applies), all its neighbors in T, so it has at least two incident edges to T minus v. The deficit sum changes by -1 plus the number of edges from {u,w} to T minus v, which is at least -1+2j. Consequently the drop in R is at most 2+j+(1-2j)/2=5/2. Again the independent set extends by v. This finishes the induction. QED.

The bound uses the strict Steinberg–Tovey independence theorem only in the T-empty base case; all strengthening is elementary deletion. It is not inferred from finite experiments.

## 3. Mixed degree-two/three overlap graph inequality

**Lemma.** Let K be a connected loopless multigraph of minimum multidegree two and maximum multidegree three, with planar triangle-free underlying simple graph and at least one degree-three vertex. Write B for its degree-three vertices, P for its degree-two vertices, H for the simple graph underlying K[B], nu for its maximum matching size, d=|V(K)|-2nu. Then

    3 alpha(H) >= |B| + d.                                     (2)

Choose a Tutte–Berge barrier S with d=o(K-S)-|S|. Write T=S intersect B, S_P=S intersect P. Count odd components q0 of K-S containing no B, and qB of K-S containing a B vertex. Each component counted by q0 is a path (possibly singleton) on degree-two vertices and has exactly two boundary edges to S, counted with multiplicity. Indeed a degree-two component with zero boundary would be an entire component of K, contradicting connectedness and B nonempty. Every S_P vertex contributes at most two boundary edges. For v in T, its boundary edges toward these paths use only edges not between B vertices and thus number at most 3-deg_H(v), counting multiplicity: the number of incident K[B] edges is at least the simple degree. Therefore

    q0 <= |S_P| + (1/2) sum_{v in T}(3-deg_H(v)).

Also qB<=c(H-T), since every distinct such component contains at least one distinct nonempty H-T component. Subtract |S| to get

    d <= c(H-T)-|T| + (1/2) sum_{v in T}(3-deg_H(v)).

Apply (1) to H,T to obtain (2). The bound remains valid for bridges, arbitrarily many subdivided edges, disconnected H, arbitrary parallel edges in K and positive matching deficiency. QED.

## 4. Proof of Theorem B

First, a high row E with two private marks can be peeled in the SAME ambient host: remove its entire marked neighborhood, not its vertices or paths from the host. Then L_X=2+L_(X minus E). The upper bound follows from the row E capacity; for the reverse add two private marks to a residual optimum, since they belong to no other current high row. The same equality holds for W: after replacing small rows by singletons, any cover either uses E or pays at least two private singleton costs; the remainder covers the residual. Conversely use E plus a residual cover. The ordinary cover number increases by at most one on lifting. Repeat p times. All surviving high rows still have rank three, since restrictions cannot increase rank. They have at most one private mark, hence overlap multidegree two (one private mark) or three (none).

We justify the overlap-graph hypotheses. Its underlying simple graph is planar: keep high centers as vertices and shared marks that are not high centers as distinct subdivision vertices, each joined to its two high centers by host edges; delete extraneous edges. A shared mark that is itself a high center belongs to its own row and one other high row, giving a direct host edge between those centers. Suppressing the noncenter subdivision vertices and retaining the relevant direct edges yields the underlying simple overlap graph (parallel copies may be dropped). It is triangle-free: three rows on an overlap triangle have distinct shared marks on its edges, pairwise conflicting. In a girth-seven host three pairwise conflicting marks have a common center (the union of shortest paths of total length at most six is a tree), hence belong to a high row together. But each of the three marks already has exactly its two specified high memberships, and no row belongs to all three pairs. This is impossible.

For a connected overlap component with n rows, B degree-three vertices, P degree-two vertices, number N of marks is |E(K)|+|P|=(3n+|P|)/2. A two-limited set is precisely the complement of a hitting set of the triples. A minimum hitting set has size n-nu(K): choosing marks is an edge cover of row vertices by shared edges or private singletons. Since minimum degree is two, ordinary shared edges alone can edge-cover all vertices, and the usual edge-cover/matching formula gives n-nu; allowing private singleton covers cannot improve it (replace a singleton by any incident edge). Thus L=N-n+nu.

If B nonempty, choose all row centers except an independent set I of the graph H on B. Every omitted row has no private mark; every shared mark has at least one chosen endpoint. This covers the component with at most n-alpha(H) centers. Using (2),

    3(n-alpha(H)) <= 3n-|B|-d
                    = 2(N-n+nu) = 2L.

If B empty the overlap component is a degree-two cycle (a two-vertex parallel-edge cycle is permitted); choosing all n row centers covers it, and L=2n-ceil(n/2). Its charge 3n-2L is zero for even n and one for odd n. Each free mark is covered by a singleton center at charge one. These covers can be combined even with arbitrary cross-component rank-two conflicts, as combining covers does not require independence. L adds over high-incidence components because all other constraints have rank at most two. Therefore the residual ordinary cover satisfies 3 gamma_res <= 2 L_res + f+o. Lifting the p peelings gives 3 gamma_X <= 3p + 2(L_X-2p)+f+o=2 L_X+f+o-p. Finally L_X<=3 rho_X-1, so the announced integral bound follows. QED.

## 5. Scope, evidence and next step

The new classes have unbounded cycle rank. For example any triangle-free planar cubic graph of arbitrarily many cycles can be realized as an overlap K by taking its two-subdivision incidence host (replace each edge by a path of length two, mark the middle vertices, leave original vertices unmarked). The host is planar and has girth at least eight; the high rows are triples, and every mark belongs to precisely two. Theorem B applies including positive matching deficiency; additionally attaching one private marked leaf to each center gives Theorem A with rank-four rows. Arbitrary external rank-two conflicts compatible with the host hypotheses are allowed.

The companion [checker](../sims/overlap_degree_agent21.py) uses exhaustive independent-set recursion, exact Tutte–Berge barrier enumeration for small multigraphs, independent column subset enumeration for small mixed triple systems, and reproducible random planar subdivisions. Local replay: 23,250 strengthened independence checks, 154 mixed-overlap graphs (123 positive deficiency), and 225 private-row certificates PASS. Analytic proofs do not depend on these tests.

The unresolved part of B is arbitrary mixtures with many residual isolated marks and odd loose-cycle components. The numerical charge proof does not claim that cross-component packings add. General overlaps with zero-private rank>=4 rows, marks in at least three high rows, and the original arbitrary-target Q4.1 frontier remain open. No original-count increment.
