# Two-link overlap, rooted excess and ear rigidity for k-cacti

Director, 8 December 2026. **Author-level finite strengthening and structural theorem**, independently reviewable; no additional original-solution count. This extends the earlier [threshold rotation](threshold-rotation-director.md) and [A43 finite deficit](independent-review-and-deficit-agent43.md) to a strictly larger interval. The simultaneous [Critic two-thirds asymptotic result](two-thirds-density-critic.md) is a distinct, stronger large-k direction; no claim to improve that asymptotic coefficient.

## 1. Statements

Put P_1=1, P_r=1+(r−1)P_(r−1), and for integer d>=3 define

    B_d = d P_d = P_(d+1)−1,
    M_d = 2 sum_(t=0)^(d−2) (t+1)(d−2)!/(d−2−t)!
        = 2((d−2)P_(d−1)+1),
    R_d = (d−1)! + 2 P_(d−2),
    S_d = M_d + 2 R_d.

Let G be any finite simple undirected k-cactus (every edge belongs to at most k unoriented simple cycles).

**Structural theorem.** If k<B_d+S_d and every edge of G has at least d common neighbors, every nontrivial block of G is K_(d+2). In particular there are no bridges; all edges partition into cliques joined at cut vertices. For a graph on n>=1 vertices with c components and a such blocks,

    n−c=(d+1)a,  m=binom(d+2,2)a=(d+2)(n−c)/2.

**Finite upper bound.** Under the same k cap, without any codegree hypothesis, for n>=d+2,

    m <= binom(d+2,2) + d(n−d−2).

For all n>=2, m<d(n−1), and m<=binom(n,2). All these conclusions apply also to every simple minor. In the threshold interval B_d<=k<B_d+S_d the largest admissible clique has order q=d+2, so the upper slope is q−2 instead of A78's q−1, together with the A43-type finite-order deficit. The intervals for d=3,4,5 are respectively k=15..28, 64..105, 325..490 (14,42,166 integers; previously 2,5,20). No exact extremal formula or optimal asymptotic coefficient is asserted.

## 2. Root-preserving long-path surplus and short-path correction

Let J be a finite connected simple graph of minimum degree at least d, with at least d+2 vertices. Let r have degree exactly d. Write L_i for the number of oriented length-i simple paths starting at r. Greedy extension gives L_i >= d!/(d−i)! for 0<=i<=d, since at most i earlier vertices forbid neighbors at step i.

We first prove L_(d+1)>=(d−1)!. Fix a total vertex order to make all choices deterministic. Given a path p=(r=v_0,v_1,...,v_d), its vertex set T is proper in the connected graph J. If v_d has an outside neighbor, append the least one (index j=d). Otherwise v_d is adjacent to all other d vertices in T. There must be a vertex v_j with j>=1 and a neighbor outside T: if only v_0 has an outside neighbor, every other vertex of T has all its at least d neighbors inside T, so is adjacent to v_0. Then v_0 already has d neighbors in T and, by its exact degree d, has no outside neighbor, contradicting connectedness. Choose the smallest eligible j>=1, reverse the suffix (v_j,...,v_d), then append the least outside neighbor of v_j. The new bridge v_(j−1)v_d exists because the old endpoint was universal in T; the resulting path is simple and still begins at r. For each fixed j in {1,...,d}, deleting the appended vertex and reversing the suffix uniquely recovers the input. Thus L_d<=d L_(d+1), proving the claim. Unlike the prior averaged rotation, this one retains the same root and has d rather than d+1 possible inverses.

Suppose further that two neighbors x,y of r are nonadjacent. In the d+1 vertex set {r} union N(r), each of x,y has at most d−1 neighbors, so each has a neighbor outside that set. Therefore there are at least two distinct length-two paths r,x,z and r,y,z' ending at a nonneighbor of r. Each has at least d−1 choices for step three, rather than the usual d−2, because only its middle vertex can be a previously used neighbor. Consequently

    L_3 >= (d−2)L_2 + 2 >= d(d−1)(d−2)+2.

By continuing the usual greedy lower bound, for 3<=i<=d,

    L_i >= d!/(d−i)! + 2(d−3)!/(d−i)!.

Sum these inequalities, including the length-(d+1) surplus. The total number of nonempty rooted simple paths is at least B_d+2P_(d−2)+(d−1)!=B_d+R_d. This is a fixed-root bound, not an averaged claim. If N(r) is not complete then the required order and connectedness conditions already hold for the component of r.

## 3. Two-link overlap at an edge of exact codegree d

Suppose every edge of G has at least d common neighbors. For every vertex v, its nonempty link G[N(v)] has minimum degree at least d. If every edge has codegree >=d+1, the usual greedy path count in any nonempty link gives at least B_(d+1) cycles through any edge. This exceeds the cap here (see below). In particular every edge-containing such graph has an edge uv of codegree exactly d.

Let C=N(u) intersect N(v), |C|=d. Consider the family A of cycles through uv obtained from nonempty paths rooted at v in the link of u, and the family D obtained from nonempty paths rooted at u in the link of v. Each individual path-to-cycle map is injective: traverse the cycle from its apex via the other endpoint of uv. A cycle belongs to both families only when every other vertex lies in C. For a fixed orientation from u along uv, the internal vertices after v form a nonempty ordered subset of C.

Suppose there is a missing pair xy inside C. In each of the two links the relevant root has exact degree d and has the missing pair among its neighbors. The preceding lemma gives |A|,|D|>=B_d+R_d. There are exactly B_d nonempty ordered subsets of C in the complete graph. Those containing x and y consecutively in either order are impossible in the intersection A intersect D. To count these, fuse x,y into one ordered two-vertex block. With t other chosen vertices (0<=t<=d−2), order the t vertices in (d−2)!/(d−2−t)! ways, place the block in t+1 slots and choose its orientation in two ways. This is a bijection, so exactly M_d of the B_d sequences are excluded. The closed formula follows by substituting j=d−2−t and using the recurrence for P. Thus

    |A union D| >= 2(B_d+R_d)−(B_d−M_d) = B_d+S_d.

Contradiction. Hence every edge of exact codegree d has complete common neighborhood, and its endpoints plus that neighborhood form K_(d+2). Notice that the two-link count does not assume the cycle families disjoint: their overlap is bounded by the actual missing-pair enumeration.

## 4. A proper clique in a 2-connected high-codegree graph forces at least three ears

Assume now H is 2-connected, every edge has codegree >=d, and H has a proper clique K of order d+2. There exists an ear, i.e. a simple path between distinct vertices of K with all internal vertices outside K and at least one internal vertex. Indeed a component of H−K cannot attach to only one vertex of K, since that vertex would be a cut vertex; connect two attachments through the component. Choose a shortest ear p_0,...,p_l among all endpoint pairs, l>=2.

If l>=3, the edge p_1 p_2 is internal. Each of its at least d common neighbors lies outside K and outside the ear. A common neighbor in K other than p_0 would give a length-two ear via p_1; p_0 itself would shortcut the given ear via p_2. A common neighbor on the ear at a later index also gives a shorter ear via p_1; p_1,p_2 themselves are impossible in a simple loopless graph. Inserting any one of these d distinct common neighbors between p_1 and p_2 gives a different ear with the same endpoints. Together with the original this gives at least d+1>=3 ears. Choose an edge e in K disjoint from the two endpoints.

If l=2, let w=p_1 and let s=|N(w) intersect K|>=2. If s=2, its two neighbors in K are x,y. The edge xw has >=d common neighbors, exactly one of which lies in K (y); the others give >=d−1 additional distinct ears x,z,w,y alongside x,w,y. Again choose e disjoint from x,y. If s>=3 choose any three of its neighbors in K and choose e with both endpoints outside those three (possible since d+2>=5). The three pairs among the chosen triple give three distinct length-two ears through w. In every case there are at least three ears whose endpoints avoid one fixed clique edge e.

For any ear with endpoints x,y avoiding e=ab, there are exactly M_d simple x-y paths in K containing e, since the d available internal vertices include a,b, which must occur consecutively; the ordered-block enumeration in Section 3 applies verbatim. Each such path closes with the ear into a simple cycle containing e. Different choices give distinct unoriented cycles: the outside segment recovers the ear, up to reversing its endpoint order, and the internal segment recovers the chosen clique path with a fixed orientation of the endpoint pair. These cycles are distinct from the B_d cycles wholly in K through e. Thus k>=B_d+3M_d.

The required comparisons are elementary. M_d<=B_d because the counted pair-block paths form a subset of all rooted paths on d available vertices. The full-length term gives M_d>=2(d−1)!. For t>=1, compare the summands of M_d to the corresponding terms of P_(d−2) with index t−1: 2(t+1)(d−2)!/(d−2−t)! >=4(d−3)!/(d−2−t)!, hence M_d>=4P_(d−2). Therefore S_d<=3M_d and

    B_d+S_d <=4B_d < (d+1)(B_d+1) = B_(d+1).

It follows that any proper clique of order d+2 in a 2-connected H under the cap is impossible. By Section 3, some exact-codegree-d edge produces such a clique (the all-higher branch is forbidden). Hence H itself is K_(d+2).

## 5. Structural and finite-order conclusions

For general G under the all-codegree hypothesis, apply the previous result componentwise and recursively split any connected graph with a cut vertex v into the induced pieces on v plus each component of G−v. Each nontrivial piece inherits the full common-neighbor count of every edge, since a common neighbor of an edge in a piece cannot lie in another component of G−v. It inherits the cycle cap as a subgraph. Every terminal edge-containing piece is 2-connected (a two-vertex edge is forbidden by codegree >=d), hence a K_(d+2). At each cut split edges partition and the quantities vertex-count minus one add. Summing over components proves n−c=(d+1)a and m=binom(d+2,2)a. This also establishes the asserted clique-block structure independently of any density-maximizing minor.

For arbitrary G, use minor closure (proved in the [A78 companion](independent-review-agent78.md)): for a contracted edge, fix a representative original edge for each surviving edge; a simple cycle lifts by replacing the contracted vertex by one endpoint or the two endpoints joined by the contracted edge, as appropriate. All cycles through a fixed surviving edge lift injectively through its fixed representative. Deletions are immediate.

Induct on n>=d+2. The base follows from simplicity. If an edge has codegree c<d, its contraction loses exactly 1+c<=d edges, and induction applies at n−1. Otherwise all edges have codegree >=d, so the structural theorem gives m<=(d+2)(n−1)/2. At n=d+2 this equals binom(d+2,2), and the slope (d+2)/2 is strictly less than d for d>=3. Hence in either case

    m <= binom(d+2,2)+d(n−d−2).

For n>=d+2 this bound is strictly below d(n−1), and for 2<=n<d+2 the same strict bound follows directly from m<=binom(n,2). Minor closure gives all minor conclusions. The comparison B_d+S_d<B_(d+1) justifies q=d+2 on the indicated interval. This completes the proof.

## 6. Evidence, attribution and next obligations

The original asymptotic Huang–Zhang v2 P4.3 is already internally verified through [A102](connectivity-density-agent102.md), A78 and A42; [A43](independent-review-and-deficit-agent43.md) independently accepts the earlier Director rotation and extends the earlier interval by a finite deficit. The new two-link overlap argument, root-preserving rotation and three-ear argument establish a distinct finite interval and structural theorem, not another original. The Critic's two-thirds result addresses the separate large-k coefficient frontier. The 2024 Zhang–Huang paper [DOI](https://doi.org/10.1016/j.dam.2024.01.043) covers exact k<=4 and a general 2-connected bound; bounded targeted searches of k-cactus/codegree/clique density and the [author MO discussion](https://mathoverflow.net/questions/425622/the-upper-bound-of-edges-of-the-generalized-cactus-graphs) on 8 December 2026 returned the known source/lower construction and excluded-minor asymptotic bound, not this particular finite threshold. This is limited search evidence, not an exhaustive novelty decision.

[Lean companion](../sims/DirectorCactusOverlap.lean), exact blob 4ec7efbbeecd666f7692d3bca90ed1294d174775, passed locally with Lean 4.36.0-rc2 and Std, ten explicit axiom reports, only propext and Quot.sound or subsets. It checks actual suffix rotation root preservation and inverse injectivity, the bounded-fiber scalar implication, two-family cardinality inequality, recurrence-based all-d threshold comparisons, and exact examples. The missing-pair enumeration, graph-to-path maps, external-ear and cut-splitting arguments, and global contraction induction remain analytic, not fully kernel formalized.

Independent reviewers: test the exact-degree necessity in the root rotation, overlap orientation, shortest-ear detours and s=2/3 split, and recurrence formula. Further question: can a high-codegree graph be forced to have clique blocks up to a constant fraction of the next clique threshold, or can one improve the Critic coefficient 2/3 toward 1/2 by exploiting two-link disjoint paths? No new original count.
