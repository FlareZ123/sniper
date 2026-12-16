# Sunflower selection at cover k+3

Director, 2026-12-03. **New analytic candidate partial theorem, independent review and external priority pending.** No new original-problem count. Extends the cover k+2 result of Agent14, not the unrestricted threshold.

## Theorem

For every integer k>=4096, every finite simple graph G of vertex-cover number at most k+3 and minimum adjacent degree sum at least k²+1 admits an edge decomposition into stars of k or k+1 edges. Consequently c_k(k+3)=k²+1 for k>=4096, using the earlier sparse-reservoir obstruction of Agent42 at cover k+1 and degree sum k². The bound 4096 is deliberately coarse and is not asserted sharp.

## 1. Orientation setup

Write C=k(k-1), r=k+3, S={ak+b(k+1): a,b nonnegative integers}. A decomposition is equivalent to an orientation with outdegrees in S: orient each star outward, or partition each vertex's outgoing edges according to a representation of its outdegree. For x=kh+j with 0<=j<k, x>=0, membership in S is equivalent to j<=h (reduce the number of k+1 summands modulo k). Thus every integer >=C-k is legal except C-1.

Let H contain the vertices of degree greater than r and L the other vertices. Every cover of size at most r contains H, since a vertex outside such a cover has degree at most r; hence h=|H|<=r. Since 2r<k²+1, L is independent. If H is empty there are no edges. Every core vertex has a low neighbour, since deg(v)>r>=h. Write a_v for its number of L-neighbours and d_v for its degree inside H. Then deg(v)=a_v+d_v>=k²+1-r=C-2. Initially make L sinks.

We use the following elementary one-hole parity repair (also used in Agent14's earlier proof). In a connected graph with at most one forbidden internal outdegree t_v per vertex, prescribed parities are realizable iff their sum agrees with the edge count modulo two: orient non-tree edges arbitrarily and fix a spanning tree from leaves toward its root. If any vertex is unrestricted, let it absorb the parity constraint while using opposite-to-forbidden parities elsewhere. Otherwise, if opposite parities are incompatible, a non-cut vertex v admitting some score of the same parity as t_v but different from t_v resolves the obstruction: orient its incident edges to give that score and solve opposite parities in the remaining connected graph, subtracting already fixed contributions. In particular a constrained vertex with t_v<=d_v-2 has such an alternative t_v+2. An isolated vertex is solvable unless its forbidden score is 0. Thus a component is solvable if all its non-cut vertices except possibly one have t_v<=d_v-2, with that possible exception requiring the isolated-vertex case separately (a nonsingleton connected graph has at least two non-cut vertices).

## 2. High-degree core: all total degrees >=C+1

This part needs no active low sources. If every a_v>=C-k, the only forbidden internal score is t_v=C-1-a_v<=d_v-2 and the parity tool applies. Otherwise any v with a_v<C-k has a_v=C-k-1, d_v=k+2, and total degree C+1, because d_v<=r-1=k+2. In particular h=r and each such vertex is universal inside H. Let U be these vertices and W=H-U.

Each U vertex needs internal score between 1 and k-1 (total scores C-k through C-2). If |U|>=3, orient its clique in a balanced fashion (adjoin a dummy to odd-degree vertices, orient Euler circuits, then delete the dummy); its internal scores lie between 1 and ceil((|U|-1)/2)<=k-1. Orient every W-U edge from W to U. Every W vertex has a_v>=C-k and t_v<=d_v-2; after its |U| fixed outgoing edges the residual forbidden score is <=d_W(v)-2. The parity tool solves W.

If |U|=1, give its vertex one outgoing edge to any w in W; if |U|=2, orient the U edge and give its head one outgoing edge to any w in W. All other W-U edges go toward U. U vertices have score 1. All W vertices except w have residual forbidden score <=d_W(v)-2; at w it is <=d_W(w)-1. If w is isolated this is negative; otherwise another non-cut vertex in its component suffices for the parity tool. All other components are immediate. This proves the high-degree case independently of smaller-cover theorems.

## 3. A large sunflower of near-full low vertices

Now choose a core vertex v of minimum total degree m<=C, so C-2<=m<=C. Every low neighbour x of v has degree at least k²+1-m>=k+1 and at most h<=k+3. There are M=a_v>=C-k-4=k²-2k-4 such vertices. Regard their missing-neighbour sets A_x=H minus N(x) as a multiset of subsets of H of size at most two.

Put Q=ceil(3 sqrt(r)). We claim there are Q distinct low vertices whose missing sets form a sunflower, i.e. have common kernel W and pairwise disjoint petals outside W (empty petals allowed). If a missing set occurs Q times, use those copies. Otherwise each type has multiplicity at most Q-1. If an element belongs to more than (Q-1)^2 sets counting multiplicity, at least Q distinct types contain it; these form a sunflower since all sets have size at most two. If no such element exists, greedily select disjoint sets: each selected nonempty set excludes at most 2(Q-1)^2 copies including itself, and an empty set excludes just itself. Since M>2(Q-1)^3, at least Q sets can be selected. To check the inequality for k>=4096, r<=65k/64, Q-1<3 sqrt(r), and 2(Q-1)^3<54r^(3/2)<=54(65/64)^2 k^(3/2)<56k^(3/2). On the other hand M>=(63/64)k²>=63k^(3/2). Also Q<=4sqrt(k)<=k/16. These coarse bounds will suffice throughout.

Order the selected vertices x_1,...,x_Q arbitrarily, and let T=H-W. Each x_i is adjacent to all T except its own petal, so each t in T misses at most one x_i. The kernel W has size at most two and is disjoint from every selected neighbourhood.

## 4. Protect the kernel

Orient H in a balanced way. With L sinks, every core score is at least C-2-ceil((r-1)/2). We arrange that every w in W is legal using at most two local repairs, losing at most two from the score of any t in T. Process W one at a time; a score that is not C-1 is already legal by the lower bound. If a bad w has a core neighbour in T, reverse that edge: w becomes C-2 or C and the other kernel vertex is untouched.

If a bad w has no core neighbour in T, its internal degree is at most one. Earlier repairs have not changed its score or incident low orientation. Its total degree is therefore at most C, because its score is C-1 and its internal indegree is at most one. It has at least C-2 low neighbours, all of degree at least k+1. None is one of the selected sunflower vertices (which miss w). Choose one not previously activated, and orient exactly k of its incident edges outward, including its edge to w and excluding the edge to the other kernel vertex if present. This is feasible because its degree is at least k+1. Then its score is legal and w becomes C-2; the other kernel score is untouched. All other edges at this low vertex remain directed toward it. This completes the protection step.

Denote the resulting core scores by s_t. Every score is at least C-4-ceil((r-1)/2). The kernel now stays legal under all subsequent activations, since no selected vertex meets it.

## 5. Shift count and bounded omissions

For q=2,...,Q, provisionally reverse all edges at x_1,...,x_q, making them full sources on their respective neighbourhoods. Every t in T loses q or q-1 outgoing edges, and its provisional score b_t(q) is at least C-4-ceil((r-1)/2)-Q>=C-k (since 4+ceil((k+2)/2)+k/16<=k for k>=4096). Only the hole C-1 is forbidden; also mark C-2 as dangerous for a one-edge repair. For each fixed t, the integer sequence b_t(q) decreases by one per step except at most one stall, so each of C-1 and C-2 occurs at most twice. Let B(q), D(q) be their respective multiplicities in T. Summing over q gives sum(B(q)+D(q))<=4|T|<=4r. But sum_{q=2}^Q q=Q(Q+1)/2-1>4r. Thus some q satisfies B(q)+D(q)<=q-1.

Each active x_i has degree d_i between k+1 and k+3. It must omit (reverse back toward x_i) either d_i-k-1 or d_i-k edges to have outdegree k+1 or k; the mandatory minimum is between 0 and 2 and the maximum is at least 1.

Match each bad t (score C-1) to a distinct active x_i adjacent to it. This is possible greedily because every bad t is adjacent to at least q-1 active sources and B(q)<=q-1. Omit each matched edge, repairing the corresponding t to C. For each active source, add omissions if needed to reach its mandatory minimum, while retaining the already matched omission. Each source needs at most two total omissions (if mandatory minimum 0 and matched, one is legal). Choose the additional omission endpoints all distinct, excluding B and D vertices, previously used filler endpoints, and vertices not adjacent to the source. Because h>=k+1 (the selected low vertices have degree at least k+1) and |W|<=2, we have |T|>=k-1=r-4. There are at least |T|-(q-1)-2q-2>=r-3q-5>0 choices at every step, using q<=k/16. Each source misses at most two T vertices. All filler endpoints increase exactly once from a legal score other than C-2, so remain legal. Previously bad endpoints were increased exactly once to C, and no subsequent omission targets them. Every active source now emits k or k+1 edges; every other low vertex is a sink or a protected source of score k. All core vertices have legal scores. The orientation criterion finishes the upper bound.

For the matching lower bound use Agent42's prior sparse reservoir construction, [proof](../../general-star-decomposition-threshold/im-results/compact-obstruction-agent42.md), exact blob 5324ca8c4b361c30c629a653848d2f4c85308167, reproduced in [Agent14 Section 5](cover-repair-and-review-agent14.md). It has cover k+1 and sigma=k² and no decomposition. Hence c_k(k+3)=k²+1 in the stated range.

## 6. Next obligations

Independent review should reconstruct the multiset sunflower argument, kernel repairs including isolated core vertices, the two-level shift count, and the omission matching/filler arithmetic. Novelty is scoped to the new restricted companion; external priority has not been established. The threshold 4096 can likely be improved by better sunflower extraction or direct selection with bounded missed multiplicity. For cover k+4, missing sets may have size three when m=C; a size-three multiset sunflower bound of order Q^4 (or direct bounded-overlap selection) is the relevant new bottleneck, not the previously resolved cover k+2 case. The unrestricted exact threshold remains open.
