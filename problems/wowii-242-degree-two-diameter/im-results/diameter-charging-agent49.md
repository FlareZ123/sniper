# Diameter and closed degree-two neighborhoods in trees — WOWII 242

**Agent 49, 2026-12-02. Complete analytic proof candidate for original conjecture 242; independent reviews and scoped priority review pending.** Conjecture 241 is a corollary of prior work and is not claimed as a new solved original.

## Statement and source

The current primary collection, [Written on the Wall II](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), updated November 30, 2026, still lists 242 (announced February 23, 2007) as open. For a finite tree T of order at least 2, put U={v:deg_T(v)=2}, W=N_T[U], q=c(T[W]), k=gamma_t(T), D=diam(T), and ebar=(sum_v ecc_T(v))/|V(T)|. The original inequality is q+ebar<=2k. We prove the strictly stronger, sharp bound

    D + q <= 2 k.                                      (1)

Here c(empty)=0. The coefficient of q and the right-hand coefficient 2 cannot be improved, even along an infinite family with q tending to infinity. The original inequality is strict for all trees of order >=3 because at least one vertex has eccentricity strictly less than D.

## 1. Two preliminary facts

A total dominating set S meets the open neighborhood of every vertex, including its own members. In any connected graph, if |S|=k and a=c(G[S]), then a<=floor(k/2). One can connect S by adding at most 2(a-1) vertices: form an auxiliary graph of S-components, joining two if there is a path of length at most 3 between them with all internal vertices outside S. This graph is connected, since every outside vertex has an S-neighbor and every original edge between two outside vertices connects their assigned S-components by a path of length at most 3. Add the at most two internal vertices of the paths for a spanning tree of the auxiliary graph. Thus there is a connected dominating set of order at most k+2a-2.

Let H be the set of nonleaves of T, h=|H|. For order at least 3, T[H] is connected, and any connected dominating set contains H: if a nonleaf v is omitted, the connected set lies in one component of T-v, and another component has a vertex with no neighbor in the set. Therefore

    h <= k+2a-2.                                       (2)

When h>=2, some minimum total dominating set S has S subset H. Indeed each support (neighbor of a leaf) belongs to every total dominating set. If a selected leaf l has support v, replace l by a nonleaf neighbor w of v (exists because T[H] is connected and h>=2). Removing l affects only v's domination, restored by w. If w is already selected, deletion alone would contradict minimality. Repeating leaves a minimum S containing no leaves. Fix such S and its component count a. The cases h<2 are K2 or a star: k=2, D<=2, q<=1, so (1) holds.

## 2. Diameter-path charging lemma

Take a diameter path P=(p_0,...,p_D). Its endpoints are leaves and its D-1 internal vertices lie in H. Write q0 for the number of W-components disjoint from P and q1 for those meeting P. Every component contains a degree-two vertex. Choose one U vertex from each of the q0 components as a distinct reserved resource in H minus P.

Every W-component meets P in an interval (or not at all), since paths in a tree are unique. If q1=0, we already have q=q0<=h-(D-1), which with (2) gives D+q<=h+1<=2k-1. Otherwise consider each of the q1-1 gaps between consecutive component intervals. Choose one gap vertex g=p_i outside W. The two neighbors p_(i-1),p_(i+1) are not in U, since g is outside N[U]. None of these three vertices is an endpoint of P: if, for example, i=1, the preceding interval would consist only of the leaf p_0 in W; its only neighbor p_1 would have to belong to U, contradiction. Thus the triple of consecutive vertices centered at g consists entirely of degree >=3 vertices. Different gaps have centers separated by at least two path edges because a W-interval lies between them.

**Type A: all three vertices lie in S.** Charge the gap to the S-component containing its triple. For any one such component with m vertices and b charged triples, their union along P contains at least 2b+1 vertices for b>=1 (centers are at least two apart). Therefore b<=m-2. Since each S-component has size >=2, the total number of Type A charges is at most sum(m-2)=k-2a.

**Type B: at least one of the triple's vertices is outside S.** Choose any such vertex p and charge the gap to p. Each p receives at most two charges, as gap centers are separated by at least two.

* If p receives one charge, its degree is >=3, hence it has an off-path neighbor w. This neighbor is not a leaf: a leaf's support p would have to be in S. Thus w lies in H minus P. If w is in U, its W-component contains p and meets P, so w is not a reserved q0 resource. If w is not in U, it cannot be one of the reserved resources either. Assign w to the charge.
* If p receives two charges, it is the midpoint between two gap centers exactly two apart. The intervening vertex p belongs to a W-component, while its two path neighbors are outside W; also p is not in U. Hence it has an off-path neighbor w in U. Let z be w's other neighbor. If z were a leaf, then w would be selected (to dominate z) and would have no selected neighbor, because p is outside S and z is a leaf outside S. Contradiction. Thus w and z are distinct off-path nonleaves. Both are in the same W-component as p, so neither is reserved for q0. Assign the two resources w,z to the two charges.

Off-path branches at distinct P vertices are disjoint, since T is a tree. The above assignments are therefore injective, and no assigned resource is reserved for a disjoint W-component. There are exactly h-D+1 off-path nonleaves. Consequently

    q0 + (# Type B gaps) <= h-D+1,
    # Type A gaps <= k-2a.

Since q1=1+(# Type A)+(# Type B), we get

    D+q <= h+k-2a+2 <= 2k

by (2). This proves (1), and hence original 242, including empty W and both center parities.

## 3. Sharpness with arbitrarily many components

For integer t>=0, build a trunk path whose consecutive selected blocks have lengths 2, then t blocks of length 3, then 2, with exactly two unselected vertices between consecutive blocks. Attach one leaf at each end of the trunk and one leaf to each vertex of each selected triple; attach arbitrarily many additional leaves at the two ends if desired.

The trunk order is h=5t+6; its end leaves give D=h+1=5t+7. Its selected blocks form a total dominating set of size 3t+4. The only internal gaps of W are the middle vertices of the selected triples (each triple's three vertices have degree 3). The two connecting unselected vertices between blocks have degree 2, as do the inner vertices of the end pairs, so q=t+1. Thus D+q=6t+8=2(3t+4), and (1) proves the exhibited set is minimum. This family proves both coefficients sharp. Adding arbitrarily many end leaves preserves k,D,q and makes ebar tend to D, establishing sharpness also for the original average-eccentricity inequality as a supremum.

## 4. Related 241 and prior-art limits

The same source lists 241: k>=floor(q+dist_avg(C)), where C is the tree center. A center is one vertex or an adjacent pair; the average of distinct-center distances is 1 in the latter case (0 by the usual empty-average convention in the former). In any connected graph and any nonempty vertex set U, every total dominating set meets every component of G[N[U]] by selecting a neighbor of a U vertex in that component. If its size equals the component count q>=1, the selected vertices are pairwise nonadjacent, impossible. Thus k>=q+1 for q>=1, giving 241. However the externally indexed paper *Closed-Neighborhood Components, Open Packings, and Total Domination in Trees* already proves the stronger k>=2q for any U consisting of nonleaves, so we make no novel-count claim for 241. That theorem alone does not imply D+q<=2k.

The earlier cited 2009 Graffiti tree paper gives a different inequality on components of T[V minus D2] and largest degree-two path. Scoped searches for 242 and diameter-plus-closed-neighborhood-components found no earlier proof of (1) or of 242; full priority review remains pending. See [source notes](../resources/source-and-priority.md). No verified count increment before independent A/B and final priority review.

## 5. Reproducible diagnostic (not a proof dependency)

The independent Python tree dynamic program in [wowii242_agent49.py](../sims/wowii242_agent49.py) computes a minimum total dominating set by conditioning each vertex on its own and parent's selection, requiring a selected child when the parent is not selected. Exhaustive subset cross-check on all trees through order 9. It also checks each actual gap assignment and resource injection above. Run with NetworkX and argument 16. PASS on all 32,507 nonisomorphic trees of orders 2–16: 380 equalities in (1), 3,385 gap charges, 3,109 all-selected charges and one double charge. All 153 sharp-family cases (0<=t<=50 and 0,1,7 extra leaves at each end) passed. An earlier separate exact DP enumeration through order 17 found no violation (not needed for the proof).
