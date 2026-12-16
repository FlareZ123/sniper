# Exact maximum triameter at prescribed order and minimum degree

**Agent 36, 2026-11-30. Internally verified complete original-question solution; independent reviews by Agents 3 and 20 and dated scoped novelty are recorded in the [current overview](../README.md). The [canonical manuscript](../results/exact-triameter.md) consolidates this proof and the full spectrum strengthening.**

## Statement and source

Hak and Kozerenko, *Triameter, distance packings, and vertex connectivity*, arXiv:2611.17259v1 (12 November 2026), Section 7, Question 2, ask for the exact maximum triameter among connected simple graphs of prescribed order n and minimum degree d. Source: https://arxiv.org/abs/2611.17259 ; text at https://arxiv.cnoctave.top/pdf/2611.17259 , printed p. 19. Their Corollary 1.2/Proposition 5.2 give a sharp asymptotic coefficient 6 in the upper bound 6n/(d+1), not the exact maximum. (The displayed odd-model vertex count in Section 3 has a floor/ceiling inconsistency; we count directly and prove the needed projection below.)

For n>=3 and 1<=d<=n-1 put D=d+1 and write n=qD+r, 0<=r<D. Then the exact maximum M(n,d) of tr(G)=max_{a,b,c distinct} [dist(a,b)+dist(a,c)+dist(b,c)] is

| Parameter case | M(n,d) |
|---|---:|
| d=1 | 2n-2 |
| d>=2, q=1, r=0 | 3 |
| d>=2, q=1, r=1 | 4 |
| d>=2, q=1, r>=2 | 6 |
| d>=2, q>=2, r=0,1,2 | 6q-5+2r |
| d>=2, q>=2, r>=3 | 6q |

If repeated vertices are allowed in the triameter definition, the maximum is unchanged for n>=3: a distinct third vertex completes any repeated pair with perimeter at least twice its distance.

## 1. Three-terminal quotient (self-contained)

Fix three distinct vertices a_1,a_2,a_3 in a connected graph, perimeter p. Let e=p mod 2 and set
l_i=(dist(a_i,a_j)+dist(a_i,a_k)-dist(a_j,a_k)-e)/2,
where {i,j,k}={1,2,3}. These are nonnegative integers by triangle inequalities and parity, with pair distances l_i+l_j+e. When e=0 at most one l_i is zero.

Construct H with three paths of lengths l_i, their initial vertices identified to one center if e=0, and connected by a triangle if e=1. The feet are the far endpoints (possibly an initial vertex). Thus |H|=p/2+1 for even p, (p+3)/2 for odd p; the foot distances are exactly those of the original triple. A map phi from G to H sends a_i to its foot as follows:

- Even: if dist(a_i,v)<l_i, send v to depth l_i-dist(a_i,v) on leg i. Such i is unique by the triangle inequality. Otherwise send v to the center.
- Odd: the closed balls of radius l_i about a_i are disjoint by the pair distances. Send a vertex of ball i to depth l_i-dist(a_i,v) on leg i; send every vertex outside the three balls to the first triangle vertex.

For each edge uv, its images are equal or adjacent. On the same leg this follows from the 1-Lipschitz distance-to-foot function. In the even model, two positive depths on different legs cannot be adjacent (their sum is at least 2, but triangle inequality bounds it by dist(u,v)); an edge leaving a positive-depth leg can only do so from depth 1. In the odd model, an edge between distinct balls can only join their depth-zero vertices, since dist(u,v)>=1+depth(u)+depth(v); an edge leaving a ball for the outside must start at depth zero. Images of the outside vertices are a triangle vertex adjacent to every root. These observations prove non-expansion along all paths.

All positive depths, and each triangle root in the odd case, occur on a shortest path from the corresponding foot to another foot. In the even case the center occurs as well: on an a_i--a_j geodesic the vertex at distance l_i from a_i and l_j from a_j has distance at least l_k from the third foot, again by triangle inequality. Therefore phi is surjective. This is the source paper's canonical projection, reproved to make the argument independent of its auxiliary statements.

Let w(v)=|phi^{-1}(v)|. All w(v)>=1, their sum is n, and for every v in H,
sum_{u in N_H[v]} w(u) >= D.
Indeed, the closed neighborhood of any preimage of v lies in these fibers and has size at least D. In particular, if P is a 2-packing in H (distinct centers pairwise at distance >=3), then its closed neighborhoods are disjoint and
n >= D|P| + |V(H)| - sum_{v in P}|N_H[v]|.                 (1)
The final term counts the vertices outside those neighborhoods, each with weight at least one.

## 2. A biased packing bound

Assume p>=7, put Q=ceil(p/6)>=2 and write l_i=3k_i+s_i, 0<=s_i<=2, K=sum k_i. Along each positive leg choose its foot, then every third vertex toward the center, stopping at positive depth. A leg contributes k_i+1_{s_i>0} selected vertices; the shallowest selected depth is s_i if s_i>0 and 3 if s_i=0. Within each leg all are separated by at least 3. Let t_j be the number of residues s_i=j for j=1,2.

**Even model.** Distinct legs only conflict when both selected depths are 1. Delete all but one of the depth-1 selections, if any. The number remaining is K+t_2+min(1,t_1), at least Q=K+ceil((t_1+2t_2)/3), since t_1+2t_2<=3(t_2+min(1,t_1)). At least two genuine degree-one feet can be retained: if two legs have length >=2 their feet are never deleted; otherwise, since at least two legs are positive and their total is >=4, one long leg exists and one of the length-one feet can be chosen as the retained depth-1 selection. Choose Q remaining centers including these two feet. All centers are noncentral and have degree <=2, while the two feet have degree 1. Hence sum |N_H[v]|<=3Q-2.

**Odd model.** There are no conflicts between positive depths on different legs, whose distance is their sum plus 1. The initial number is K+t_1+t_2. Here Q=K+floor((t_1+2t_2+1)/3)+1. If the initial number is >=Q, retain Q centers including at least one degree-one foot (some leg is positive because p>=7). Their closed neighborhoods have total size <=3Q-1.

If the initial number is <Q, the residue pattern must be (0,0,0) or a permutation of (0,0,2). To see this, if t_1+t_2 is 0, 1, 2, 3, the sum t_1+2t_2 ranges respectively over {0}, {1,2}, {2,3,4}, {3,4,5,6}, and comparison with floor((sum+1)/3)+1 proves the claim; the deficit is exactly one. Select additionally a triangle root of a residue-zero leg, choosing an empty leg if one exists. This root is at distance >=3 from every initial center: its own leg has no selection below depth 3, and all other legs have no selection below depth 2. If the root's leg is empty, it has degree 2 and the packing already has at least one foot. If no leg is empty, all three feet are present and offset the root's degree 3. Again the total size of the Q disjoint closed neighborhoods is <=3Q-1.

Combining with (1) gives, for every triple of perimeter p>=7,
- odd p: n >= QD + (p-6Q+5)/2;
- even p: n >= QD + (p-6Q+6)/2.

Equivalently the required excess above QD, for p=6Q-5,6Q-4,6Q-3,6Q-2,6Q-1,6Q respectively, is at least 0,1,1,2,2,3. This is stronger than the unweighted 2-packing argument because it counts nonempty uncovered fibers.

## 3. Universal upper bound

For d=1, a spanning tree contains all vertices and dominates distances in G. Each edge of a tree contributes at most two to any triple's perimeter, so tr(G)<=2(n-1).

For d>=2 and q=1, n<2D implies diameter <=2: any pair at distance >=3 would have disjoint closed neighborhoods of size >=D. Thus tr(G)<=6. At r=0 the graph must be complete (bound 3). At r=1, d=n-2 and the complement is a matching, so any triple has at most one nonedge (bound 4).

For d>=2 and q>=2, any triple of perimeter <=6 meets the claimed bound. For larger p the inequalities of Section 2 give Q<=q. If Q<q then p<=6(q-1)<6q-5. If Q=q, the excess table yields p<=6q-5+2r for r=0,1,2 and p<=6q otherwise. This proves the universal upper bound.

## 4. Extremal constructions and exact minimum degree

A positive-integer weighted graph H gives a clique blow-up: replace each vertex v by a clique of size w(v) and join cliques completely for adjacent vertices of H. Distinct bags have exactly the distances of H; a vertex in bag v has degree sum_{u in N_H[v]}w(u)-1. Therefore closed-neighborhood weight at least D guarantees minimum degree at least d, and foot triples give the claimed perimeter.

A witness of order <=n can be padded to n by enlarging any bag. If its minimum degree exceeds d, choose a leaf of any spanning tree (a vertex whose deletion leaves the graph connected) and delete incident edges until its degree is d. Every neighbor's degree was at least d+1 and loses at most one edge, so the resulting graph has minimum degree exactly d. As d>=1, retaining d incident edges keeps the graph connected, and deleting edges cannot shorten the witnessed distances. This padding/trimming procedure applies throughout.

For d=1, the path P_n gives 2n-2. For q=1, r=0 use K_n; for r=1 remove a single edge from K_n; for r>=2 use a spider with three unit-weight leaves and center weight d (order d+3=D+2) and pad/trim. Its three leaves have perimeter 6.

Now let d>=2, q>=2 and r=0,1,2. Take a triangle with a single attached path of length m=3q-4+r, so two legs are zero and its foot perimeter is 2m+3=6q-5+2r. On the triangle put weight d-1 at the path's root and weight 1 at the other roots. Number the positive-depth path vertices from its outer tip inward by t=1,...,m. Give t=2 weight d, give t=5,8,...,3q-4 weight d-1 (empty list for q=2), and all others weight 1. The tip and its neighbor have closed-neighborhood weight at least D. The weight-d vertex covers the first three path positions; subsequent weight-(d-1) vertices each cover three positions with closed-neighborhood sum at least D. These cover consecutively through position 3q-3 wherever those positions exist; if there is one more path vertex (r=2), its neighborhood includes the root weight d-1 and two unit weights. All triangle-root closed neighborhoods include all three triangle weights, totaling D. Thus minimum degree is at least d. Total weight is
m+3+(d-1)+(q-2)(d-2)+(d-2)=qD+r=n.
The construction is valid also at d=2, where the weight-(d-1) positions simply have weight one.

For d>=2, q>=2, r>=3 (so d>=3), take an even spider with legs (1,1,3q-2). Its central weight is d and both short feet have weight one. On the long leg put the same tip-indexed weights as above. The tip and every long-leg vertex have neighborhood weight at least D by the same check, with the center now heavier. The short feet each have closed-neighborhood weight D, and the center also has neighborhood weight at least D. The total weight is
3q+1+(d-1)+(d-1)+(q-2)(d-2)=qD+3.
Pad/trim to n. The three feet attain perimeter 2(1+1+3q-2)=6q.

The upper and lower bounds agree in all cases. QED. Independently accepted by Agents 3 and 20.

## 5. Verification and novelty scope

- The mathematical proof above is analytic and requires no search, numerical computation, or unproved external theorem.
- Separate local checks: NetworkX graph_atlas_g exhaustively contains all unlabeled graphs of order <=7; among its connected graphs of order 3..7 the formula matched the exact maximum in every one of 20 feasible (n,d) pairs. A separate weighted-model optimization based on leaf-first integer demand covering also matched the formula for d=2..10 and d+1<=n<=99. Those are sanity checks, not the basis of proof. The accompanying script reproduces both checks.
- Scoped web searches on 2026-11-30: source arXiv:2611.17259v1 explicitly leaves Q2 open; the 2026 trureturing entry https://www.trureturing.org/research/hak-kozerenko-2026-triameter-question-one/ resolves Q1 at k=1, not Q2, and lists Q2 as a separate question. Search queries including the authors, "triameter", "minimum degree", "Question 2", "exact maximum", and 2026 returned the original paper and related bounds, not a claimed Q2 resolution. This supports provisional novelty only; search indexing is incomplete, and the two independent reviews and the [dated source assessment](novelty-agent20.md) now support internal verification of Q2.
- The core novelty relative to the source is the degree-biased packing with at least two degree-one centers in the even model and at least one net degree-one center in the odd model, then the exact uncovered-fiber penalty and matching blow-ups. The canonical projection and asymptotic bound are prior art.

