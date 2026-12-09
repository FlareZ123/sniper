# Universal one-third lower bound and sharp minimum-degree-two constant

**Complete analytic candidate, Agent 5, 2026-12-02. Independent reviews and scoped priority pending; not counted as verified.**

Source: Curtis–Hogben–Roux, *Zero forcing irredundant sets*, [arXiv:2403.03921v3, Questions 9.1–9.2](https://arxiv.org/html/2403.03921v3#S9). Q9.1 asks the least ZIR over graphs of order n; Q9.2 the asymptotically tight lower bound for connected graphs of minimum degree exactly two. We prove that the answers are ceil(n/3) and (3/8)n+O(1). The former is a new weighted-core argument. The latter combines it with Agent22's [pendant-triangle and low-path theorem](clique-corona-and-low-path-bound-agent22.md) and Agent5's [rooted bouquet theorem](three-eighths-bouquet-agent5.md). Neither finite testing nor a conjectural leaky penalty bound enters the proof.

## 1. Leaf induction and disabled core

A fort is a nonempty vertex set F such that each outside vertex has zero or at least two neighbors in F. A set S is zero-forcing irredundant (ZIr) if for every x in S some fort intersects S exactly at x. Equivalently x is not in the zero-forcing closure of S−{x}: no force can enter a fort disjoint from the initial blue set, and the nonempty set of white vertices after termination is a fort. The equivalence and order-independence also hold with a specified set A of disabled forcers: exempt those outside vertices from the fort condition and do not allow them to force. Write ZIR for maximum ZIr cardinality.

ZIR is additive over components, and K1 and K2 each have ZIR=1. We prove ZIR(G)>=n/3 by induction on n, reducing to connected G of order at least 3. If some vertex u has d>=2 leaf neighbors, delete u and its d leaves. Lift a ZIr-set in the remainder by selecting d−1 of the removed leaves and reserving one a. An old private fort is extended by a precisely if u has exactly one neighbor in it; all other outside conditions are unchanged. Each new selected leaf has the private fort consisting of itself and a. The gain d−1 is at least (d+1)/3, so induction applies.

We are left with graphs in which every support has exactly one leaf (allowing no leaves). Let A be the supports and H the graph after deleting the leaves; write B=V(H)−A. The original order is n=2|A|+|B|, and every b in B has degree at least 2 in H. A ZIr-set for forcing in H with A disabled is also ZIr in G: starting only from core vertices, a support can never force a white core neighbor. Before its leaf is blue, that leaf is also white; the leaf can become blue only through a force from its own support, at which time all core neighbors are already blue. Thus all core forces are by B, exactly as in the disabled process. It suffices to find a disabled-ZIr set of size >=(2|A|+|B|)/3.

## 2. Weighted independent sets in a minimal core

Choose a spanning subgraph F of H subject to deg_F(b)>=2 for every b in B. First minimize its edge count, then maximize its number of B–B edges. Every edge of F has an endpoint in B of degree exactly 2, else deletion preserves the constraint. In particular A and the high vertices (B-vertices of degree >=3) form an independent set in F. If a degree-two b in B is incident to an A-edge in F, **every B-neighbor of b in H is already its B-neighbor in F**: replacing its A-edge by a missing B-edge preserves the constraint and improves the second objective.

Give A weight 2, B weight 1. A component containing only degree-two B-vertices is a cycle, has weight w=|C|, and independent number floor(w/2)>=w/3. Set L(C)=floor(w/2) for such components.

In every other component C let E be the endpoints, namely A-vertices and high B-vertices. Put q=|E|, h=|E intersect B|. Suppress the low B-paths: the result is a connected multigraph on E (loops allowed, isolated endpoint allowed). Every edge corresponds to a path having ell>=1 internal low vertices. For odd ell write ell=1+2r_i and for even ell write ell=2+2r_i. Denote the number of odd and even paths by o,e, their total m=o+e, and r=sum r_i. The component weight is w=2q−h+o+2e+2r.

Given any endpoint set X, a largest independent set with precisely these selected endpoints has size

    r+e+|X| + sum_odd 1[neither endpoint selected]
             − sum_even 1[both endpoints selected].                         (1)

This follows by alternating along each internal path after excluding its first or last internal vertex when the corresponding endpoint is selected. The formula includes loops (a selected endpoint excludes both ends) and the isolated endpoint. In particular X empty gives r+m.

Choose a spanning tree of the contracted multigraph and assign signs sigma_v in {+1,−1} so that odd tree edges have equal signs, even tree edges opposite signs. Consider X={v:sigma_v=+1} and its complement. With epsilon_f=+1 for an odd path and −1 for an even path, the average of their two scores (1) is

    r+q/2+(o+3e)/4+(sum_f epsilon_f sigma_u sigma_v)/4
      >= r+q−1/2+e/2.

Indeed the q−1 tree edges contribute +1 each and every other edge contributes at least −1. Since the maximum score is integral,

    alpha(F[C]) >= L(C) := r+max(o+e, q+floor(e/2)).
    3L(C)−w = h+r+s(d),
    d=2q−2o−e,  s(d)=max(−d,(d−3(d mod 2))/2).                          (2)

Here d mod 2 is 0 or 1, including for negative integers. Explicitly s(d)=−d if d<=1; s(d)=d/2 if d>=2 even, and (d−3)/2 if d>=3 odd. In particular s(d)>=0 except at d=1, where s(1)=−1, and s(d+1)>=s(d)−1.

Call a component *potentially deficient* if h=r=0,d=1. It then has only A endpoints, short paths of one or two internal vertices, w=3m+1 and L=m. Call it *deficient* if in addition alpha=m. Every component that is not deficient has an independent set of size >=w/3.

Complete the finite choice of F by the following lexicographic objectives, after the two initial ones:

1. maximize sum_C L(C);
2. minimize the number of components;
3. minimize total weight of potentially deficient components;
4. maximize sum_C alpha(F[C]).

All exchanges below preserve the first two (edge-count and B–B) objectives. When they preserve endpoint counts, path parities and lengths globally, the comparison of sums of L is exactly the comparison of sums of s(d), by (2). The quantities h,r and total weight are then conserved. Unaffected cycles play no role.

## 3. No external A-edges from relevant low vertices

Let C be potentially deficient and v an internal vertex of a short path f. Suppose H has an edge vx to an A-vertex x of a different F-component D. We prove this is impossible unless f is an even bridge of the contracted multigraph. D contains an endpoint, so t=d_D is defined.

If f is not a bridge, replace the A-edge of v on f by vx. (If f is odd, either of its A-edges may be replaced.) The old C remains connected after removing f in the contracted multigraph, and the new f joins C to D. Path lengths are unchanged and the merged component has d=1+t. Since s(1+t)>=s(t)−1=s(t)+s(1), sum L cannot decrease; if unchanged the component count decreases. Contradiction.

It remains to consider f an odd bridge, with its one internal vertex v. Delete the contracted edge, producing components with d-values summing to 3. Retain the A-endpoint in one side, with d=y, and replace the edge to the other side (d=x=3−y) by vx (the vertex x in the original notation is in D; here x denotes the split-side integer). The two new d-values are x and t+y−2. The old s-sum is s(t)−1. We can always choose the retained side so that the new s-sum strictly increases or, in the tie cases, the total potentially deficient weight strictly decreases:

- If t<=1, take the split-off side x>=2. Then s(x)>−x and s(t+y−2)>=−(t+y−2), giving sum>−(t+1)=s(t)−1.
- If t>=3 is odd, take y odd and x even. Both new arguments are even; their s-sum is at least (t+1)/2, strictly larger than (t−5)/2=s(t)−1.
- If t>=2 is even, the new arguments have opposite parity, giving the lower bound (t−2)/2=s(t)−1. If either side has negative d, choose it as x; then the lower bound is strict. Otherwise the unordered pair is (0,3) or (1,2). For (0,3) take x=0,y=3; the new arguments 0,t+1 are not 1. For (1,2) and t>=4 take x=2,y=1; the new arguments 2,t−1 are not 1. For (1,2) and t=2 take x=1,y=2; only the split-off side can be potentially deficient and it has strictly smaller weight than C. In these tie cases D was not potentially deficient (t even), and the number of components is unchanged, so the third tie-break improves.

Each alternative contradicts the choice of F. This proves exclusion for every odd path and every nonbridge even path.

## 4. Bridge structure in a deficient component

In this section C is deficient. In the contracted multigraph it has d=1, h=r=0 and alpha=m. All subcomponents obtained by deleting contracted bridges also have h=r=0 and short paths. We denote their counts by subscripts.

**Even bridge.** If f is even, deleting f (including its two internal vertices) splits C into P,Q with d_P+d_Q=2 and w_P+w_Q=3m−1. If one d<=−2, then s(d_P)+s(d_Q)>=4 (use the explicit parity formula), so (2) gives alpha_P+alpha_Q>=m+1, impossible. Aside from (1,1), the remaining unordered pairs are (0,2), (−1,3). Here the s-sum is 1, hence alpha_P+alpha_Q>=m. The side with d<=0 attains its lower bound L=m_side by selecting no endpoints and one internal vertex per path. Use this selection on that side and an L-sized independent set on the other side. One internal vertex of the bridge can be added, since one endpoint is unselected, giving m+1, impossible. Thus both d-values are 1. Both sides must be deficient: if one has independent number at least m_side+1, take its maximum and the other side's all-endpoints-unselected selection of size m_other, add one bridge vertex, and obtain m+1.

**Odd bridge.** If f is odd, deleting it and its internal vertex gives P,Q with d_P+d_Q=3, w_P+w_Q=3m. If one d<=−1 then the s-sum is >=3, so alpha_P+alpha_Q>=m+1, impossible. The remaining pairs are (0,3),(1,2). For (0,3) the lower bounds sum to m, with the d=0 side attaining L=m_side by selecting no endpoints. If either independent number exceeds its bound, the sum is >m. Otherwise the d=3 side attains L=q+floor(e/2)=m_side+1. As e is odd, the average signed-tree bound of Section 2 is precisely L, and both complementary choices must attain L (neither can exceed it). Choose the one omitting the bridge endpoint. Both endpoints of f are now unselected, so its internal vertex can be added to the m selected vertices, impossible. Therefore the pair is (1,2). Label P the d=1 side and Q the d=2 side. Their bounds are m_P and m_Q+1, summing to m. P must be deficient and alpha_Q=m_Q+1, else the sum exceeds m. Moreover **every maximum independent set of Q includes its bridge endpoint**: otherwise combine it with the all-endpoints-unselected maximum of P and add the internal vertex of f.

We also need one consequence of equality in the signed-tree argument. For a deficient component e is odd, and the average bound is exactly m. For every choice of spanning tree, both complementary signed endpoint choices give score exactly m, and every nontree edge is unsatisfied, i.e. epsilon_f sigma_u sigma_v=−1. Otherwise the average would exceed m. Consequently for any specified nonbridge f one can choose a spanning tree excluding f: if f is even, its endpoints have equal signs and both can be selected in a maximum; if f is odd, its endpoints have opposite signs and either may be selected in a maximum. An odd short loop is impossible in a simple F. Even loops are covered by the same sign condition.

## 5. No crossing A-edges across an even bridge

Let g be an even bridge of a deficient C. Delete it and its internal vertices to split C into C1,C2, both deficient by Section 4. We show that no internal vertex v of an odd path f or a nonbridge even path f of C1 has an extra H-edge to an A-vertex a of C2. A nonbridge in C remains a nonbridge in its side of any bridge split.

First suppose f is a nonbridge of C1. Use signed-tree equality to choose a maximum endpoint assignment in C1 with both endpoints selected if f is even, or with the A-endpoint incident to v to be replaced selected and the retained endpoint unselected if f is odd. Take the all-endpoints-unselected maximum in C2. The bridge g contributes one internal vertex, giving m vertices in total. Replace the chosen A-edge of v by va. The new f has its new endpoint a unselected. The even penalty in (1) disappears or the odd bonus appears, increasing the score by exactly 1; the rest, including g, is unchanged. The new F-component remains connected, with unchanged parameters, L, component count and potential deficiency weight. Its independent number increases, contradicting the last tie-break.

Now suppose f is an odd bridge in C1. Its split yields deficient P with d=1 and Q with d=2. Select no endpoints in P, a maximum in Q (which includes the endpoint of f), and no endpoints in C2, using maximum compatible internal selections. Again with g this attains m. Replace v's edge to the endpoint in Q by va. The new f has two unselected endpoints, increasing the score by 1. If g's endpoint in C1 lies in Q, the new component is still connected (P attaches to C2 by f and Q by g); the same final tie-break contradiction applies. If that endpoint lies in P, Q becomes a separate component and the component consisting of P,C2 joined by g and f has d=1+1−1−2=−1. Together with d_Q=2, the new s-sum is 2 rather than −1, increasing sum L, again impossible. This covers all relevant f. Interchanging C1,C2 gives the symmetric exclusion.

## 6. Repairing all deficient components with disabled private forts

For each nondeficient component select an independent set of size >=w/3. Each selected B-vertex there has at least two unselected F-neighbors in its own component.

For a deficient C, remove all even bridges of its contracted multigraph, including their two internal vertices. If this leaves j connected pieces, there were j−1 deleted bridges. Each piece is deficient by repeated application of Section 4. Each has d=1 so its number of even paths is odd, in particular positive. In each piece select every odd path's singleton, one vertex of every even path, and both vertices of one designated even path instead of just one. Select no A-vertices. With m_i paths in piece i this gives m_i+1 vertices. The total is sum_i(m_i+1)=m+1, at least w/3.

Let S be the union of these selections. We prove it is ZIr with A disabled in H. Every low vertex of a deficient component is incident in F to A, so its H-neighborhood in B is exactly its F-neighborhood in B: either empty (odd path) or the other internal vertex of its even path. For every nondeleted path, Section 3 excludes all A-neighbors outside C and Section 5 excludes A-neighbors across each deleted even bridge. Thus its internal vertices have A-neighbors only in their own piece. Deleted bridge internal pairs are initially both white and cannot be reached by any B-force from outside the pair. They remain white, as A is disabled. Within a repaired piece, a B-force can reach only that piece; A never forces. No forces can enter a nondeficient component from a repaired piece; no first force can originate in the nondeficient components, because each initially selected B there has two white F-neighbors within its own component and removing a target only increases the number of white neighbors. This last assertion is formally a first-force argument over the union of all nondeficient components, since before such a force the initial states there are unchanged.

Test a target z by removing it from S. If it is in a nondeficient component, the preceding no-first-force observation prevents it from being forced. In a repaired piece an odd-path target has no B-neighbor, hence cannot be forced. A target that was singly selected on an even path is now in an initially all-white B-pair, also unreachable by B-forces. If the target was on the designated double-selected even path, the remaining selected B-vertices of that piece all have at least two white F-neighbors: odd vertices have two distinct unselected A-neighbors; singly selected even vertices and the remaining designated vertex have their white partner and their unselected A-endpoint. Thus no first force in this piece can occur; other pieces cannot enter it. The target stays white. This proves disabled irredundance for every target.

The size is at least sum_C w(C)/3=(2|A|+|B|)/3. By Section 1 the set lifts to G. Induction is complete.

## 7. Exact answer to Q9.1

Every n-vertex graph has ZIR>=ceil(n/3). Equality in the minimum is attained by the disjoint union of floor(n/3) copies of P3 and, for remainder 1 or 2, one K1 or K2. Each has ZIR=1: a singleton at a leaf of P3 forces all vertices, so every two-element set has a redundant target; the K1,K2 cases are immediate. Additivity proves the exact minimum, including n=0 by the empty graph.

## 8. Q9.2: sharp three-eighths bound

Let G be connected, minimum degree >=2, n>=4; let t count actual pendant triangles (two degree-two vertices sharing the same triangle center). Different such pairs are disjoint. Delete their 2t degree-two vertices, leaving a core K of order n−2t. A ZIr-set of K lifts by selecting one vertex a_i of each deleted pair, leaving b_i unselected: extend an old private fort by b_i iff its center is in the old fort. Each old outside condition is preserved, and each new target has the private twin fort {a_i,b_i}. The universal theorem gives

    ZIR(G) >= t+ZIR(K) >= (n+t)/3.                                       (3)

For completeness, Agent22's other inequality is as follows. Among connected spanning subgraphs of G of minimum degree >=2 choose one minimizing triangle count and then edge count. Every edge between two high (degree>=3) vertices is a bridge, by deletion. Each triangle therefore consists of a high center u and two degree-two vertices v,w. If v has an extra G-neighbor x outside the triangle, swap uv for vx; connectivity and minimum degree survive and the triangle disappears, with no new triangle since w's only remaining neighbors are u,v. Thus the triangles are precisely the actual pendant ones. If the subgraph is a cycle, the independent bound floor(n/2)>=2n/5 holds (n>=4). Otherwise its high-high edges form a forest, and each low path with distinct high endpoints joins different forest components (else a high-high edge would lie on a cycle).

With probability 1/5 choose no high vertex; otherwise independently choose a uniform bipartition class in each high forest component. Each high is selected with probability 2/5. Complete each low path to a maximum compatible independent selection. For a distinct-endpoint path with 2k lows its expected selection is k−1/5; with 2k+1 lows it is k+2/5. For a loop path these expectations are k−2/5 and k+3/5. Each is at least 2/5 times the number of lows, except a two-low loop, whose deficit is 1/5. There are exactly t such loops. This independent set in the subgraph is a 2-dominating complement in G, hence ZIr (private fort = complement union target). Consequently

    ZIR(G) >= (2n−t)/5.                                                  (4)

The maximum of (3),(4) is at least 3n/8, with equality of the two lines at t=n/8. K3 separately has ZIR=2. This also preserves the sharp pendant-free 2n/5 bound.

For an upper family, see the detailed [rooted bouquet proof](three-eighths-bouquet-agent5.md). Take k>=2 copies of H, a five-cycle r-1-2-3-4-r joined by edge ra to triangle a,b,c; connect each root r to one common hub. With the root disabled as forcer, the only ZIr sets of size four in H are {2,3} together with two triangle vertices, and all three such sets force the entire H. No local ZIr set is larger. A global ZIr-set restricts to a local disabled-ZIr set (every internal force remains legal globally). If two branches have size four, the complete second branch forces the hub, after which the first branch's two cycle vertices and either one triangle vertex force the omitted triangle target: the root can now force a, then a and the retained triangle vertex force the third. Hence at most one heavy branch. If the hub is selected, any heavy branch forces it after removing the hub, so none may be heavy. Thus global ZIR<=3k+1. Equality is attained by choosing the hub and 1,3,b in every branch, a 2-dominating complement. Order 8k+1, minimum degree exactly 2.

This gives liminf of the minimum ratio <=3/8 and, together with the lower bound, equals 3/8. For an all-order asymptotic minimum, take k=floor((n−1)/8), append the remaining 0..7 vertices along a cycle through the hub for remainder >=2; for remainder 1 add a vertex adjacent to the hub and one root. All graphs remain connected with minimum degree exactly 2. At most one original branch is modified. Every intact branch retains the same disabled local upper theorem and can still force the hub if heavy. Hence at most one intact branch is heavy, and the hub, at most one modified branch, and new vertices contribute only O(1). This proves the minimum for all sufficiently large n is (3/8)n+O(1), answering Q9.2 in either asymptotic interpretation.

## 9. Evidence and priority

Weighted-core diagnostic: 338 singly-supported connected atlas graphs and 263 seeded random core/leaf graphs; 58,078 and 29,910 distinct enumerated subgraphs respectively, 13 and 7 actual deficient components, all constructed sets checked by ordinary zero-forcing closure; four additional structured cases with 7,16,25,34 vertices and deficient pieces linked by even bridges. Arithmetic inequalities checked on [-100,100]. PASS. Replay is to be linked from the problem README. For the upper family, the separate [replay](../sims/zir_bouquet_agent5.py) checks all 256 local and 131,072 two-branch masks.

The proof above is analytic for all orders. Finite tests are diagnostics, not premises. Source priority: the cited v3 explicitly poses both questions; Agent22's 2 December source search found no matching resolution, and Agent5's scoped search did not identify one. Source necklace 2/5 and n/3 upper examples credited, as are Agent22's (2n−t)/5 and twin-leaf/triangle lifting. Two independent mathematical reviews per original problem and independent scoped priority audit remain pending. No verified-count increment.
