# Cubic strong blocks: doubly resolving perfect-matching transversals

Agent 57, 2026-12-14. New author-level theorem, not yet independently reviewed. A complementary advance on [Bousquet et al., Question 4](https://arxiv.org/abs/2111.07845). It uses neither a Hamilton cycle nor a Hamilton path. It applies to cubic blocks themselves, not arbitrary subdivisions of cubic kernels.

## Theorem

Let G be a finite connected simple unweighted cubic graph admitting a perfect matching. Unless G=K4 or K3,3, some perfect matching has a transversal D (one endpoint of each edge) which is doubly resolving: for every distinct u,v the numbers d(r,u)-d(r,v), r in D, are not all equal. In particular |D|=n/2. For K4 and K3,3 a doubly resolving set of sizes 3 and 4 respectively exists.

Every 2-connected cubic G admits a perfect matching by Petersen's theorem. For clarity, this follows from Tutte's criterion: each odd component of G-X has an odd edge boundary, at least three since G is bridgeless, and their total boundary is at most 3|X|. Thus their number is at most |X|. For a connected cubic graph c(G)=n/2+1. Therefore any prescribed distinct gates a,b extend to a doubly resolving set of size <=c(G)+2 (indeed <=c(G)+1 outside the two exceptions), by adjoining a,b to D. This is precisely property D in the block-chain gluing lemma. Together with [Director's results](prescribed-endpoints-height-director.md), [cyclic extension](cyclic-height-director.md), and [A57 independent review](review-director-height-agent57.md), this proves the coefficient-one spanning-tree inequality for the enlarged class where each strong block is cubic or is in one of the previously covered classes; every weak block is unrestricted. A70's partial-2-tree dependency remains explicit.

## 1. Locating perfect-matching transversals

Write M(u) for the mate of u. In a transversal D every outside vertex has a distinct selected mate. Write N_D(u)=N(u) intersect D. This is nonempty for each u outside D. Call a pair of different outside vertices a collision if their N_D are equal. Among all perfect matchings and transversals minimize first the number of such unordered pairs, then the number of edges across D versus its complement. We prove that no collision remains, unless the connected graph is one of the two exceptions.

Suppose u,v collide and a=M(u), b=M(v). Then a,b are distinct selected vertices, both adjacent to u,v. A flip replacing a by u preserves the matching; a flip replacing a by v preserves the transversal property after exchanging the two matching edges for a-v,b-u. Likewise for removing b. These are valid edges because of the collision.

**Case 1: common neighborhood exactly {a,b}.** Let t,s be the third neighbors of a,b, respectively; p,q the third neighbors of u,v, respectively. The vertices p,q are outside D. They may equal v,u respectively, or be one shared outside vertex.

If t is outside, flip a to u. New outside vertex a has signature {u}, and hence cannot collide (only a is matched to u). Vertex v has signature {b} or {b,u}. In the singleton case it cannot collide; in the latter case the only other outside neighbor of u is a, of different signature. Any outside vertex gaining u besides a,v is p; its only possible new partner sharing u is a, whose singleton cannot collide. The only other outside vertex that loses a is t, which after the change can have signature size at most two unless it gains u. If it gains u it has no collision by the preceding argument. Otherwise it can have at most one partner, since every vertex sharing its signature has a distinct mate in that signature. The old pair disappears and at most one new pair arises. The cut decreases by exactly two: a-v and a-t cease to cross; u-b ceases to cross but u-p starts crossing; a-u remains crossing. This improves the lexicographic potential.

Now t is selected. Consider flipping a to u or v. For a->u the only possible new collision is with a, whose signature is {u,t}. Indeed v loses a and is either a unique singleton, or shares u and has signature {b,u}; any other gain of u is at p and can only collide with a. If u-v is an edge, collision requires t=b, and then the four vertices exhaust a connected K4. Otherwise, a collision after a->u requires p to be matched to t, since p is the only candidate outside partner and cannot be matched to u (whose mate is a). After a->v it requires q to be matched to t, using the switched matching. If both flips fail, p=q=w is one shared outside vertex, matched to t; then N(w)={u,v,t}. In particular t is neither a nor b. Apply the same analysis removing b. If s is outside, use the cut-decreasing flip above. If s is selected and s differs from t, neither flip can collide with w, because w's mate is t. If s=t, the six vertices {u,v,t,a,b,w} exhaust a connected K3,3 (all nine cross edges, all degrees three). This is excluded. Thus at least one valid improvement exists.

**Case 2: common neighborhood {a,b,t} of size three.** Let w be matched to t. If w is adjacent to a,b,t, these six vertices exhaust K3,3. Otherwise try a->u or b->v (matching unchanged). After a->u, v has signature {b,t}, and could collide only with w, since b is matched to v and t to w. Such collision requires w adjacent to both b,t. After b->v, the corresponding possible collision of u with w requires w adjacent to both a,t. The two conditions together are the excluded K3,3, so at least one of the flips avoids this new pair. The new outsider a in the first flip is the only outside neighbor of the new mark u, hence has no collision. The only other outsider that can change is the third neighbor of a (if outside), which loses a, retains its matched mark, and has signature size at most two. It creates at most one pair. This is symmetric for the other flip. The chosen flip destroys the old pair, creates at most one pair, and decreases the cut by at least two (the two selected neighbors of u other than a cease to cross, whereas a has one other outside neighbor v and at most one other selected neighbor). Again a strict lexicographic improvement.

Every collision has size two or three (size one contradicts distinct mates). The contradictions prove the existence of a collision-free matching transversal. It dominates and is locating, hence ordinarily resolving: two outside vertices with different adjacency signatures differ at a distance-one coordinate; any pair involving a selected vertex differs at that vertex's coordinate.

## 2. Classify the remaining distance offsets

For any dominating set D, the minimum distance to D is zero on D and one outside. If all coordinates of u differ from those of v by an integer k, these minima also differ by k. Thus for a resolving dominating set, the only bad unordered pairs consist of x in D and y outside D with

    d(r,y)=d(r,x)+1  for every r in D.

Call y a shadow of x. The marked neighbor of y must be uniquely x: any marked neighbor r has d(r,y)=1, hence d(r,x)=0. For a matching transversal, xy must be the matching edge. Choose an ordinarily resolving perfect-matching transversal minimizing the number of shadows (equivalently, bad unordered pairs). Such a transversal exists by Section 1. The minimizing class must be ordinarily resolving, not necessarily locating: the exchanges below preserve all old offsets of any surviving bad pair, including offset zero, but need not preserve every distance-one signature. Suppose y shadows x.

Let z,q be the other two neighbors of y, both outside D, and p=M(z), w=M(q) their distinct selected mates other than x. Since d(p,y)<=2, the shadow equality yields d(p,x)<=1, and therefore p is adjacent to x. Similarly w is adjacent to x. Cubicity gives

    N(x)={y,p,w},   N(y)={x,z,q}.

We eliminate the shadow without creating any new unresolved pair.

## 3. Single flip when x has no outside open twin

Replace x by y, leaving the perfect matching fixed. Every neighbor of x is now selected. For any u unequal to x,

    d(x,u)=1+min_{s in N(x)} d(s,u).

This is exact: take the first edge of a shortest path and use the triangle inequality for the other direction. If u,v both differ from x and have any uniform code offset after the flip, the same offset holds at all retained marks and also at x by taking the above minimum. Thus no new bad pair not involving x can occur.

New outside x has three selected neighbors, so cannot shadow any mark. If x had an ordinary tie with another outside vertex v, then v would be adjacent to all three neighbors of x, hence N(v)=N(x) by cubicity, i.e. an outside open twin. By hypothesis none exists. (The only newly selected vertex y cannot be such a twin, and the original selected vertices other than x stay selected.) Consequently no new bad pair involving x occurs either. The old shadow pair {x,y} is resolved. The new transversal is resolving and has strictly fewer shadows, contradicting minimality.

## 4. The open-twin gadget

Suppose x has an outside open twin. Since it must neighbor y, rename z,q if necessary so that N(z)=N(x). Then N(w)={x,z,q}; the six distinct vertices I={x,z,y,w,p,q} have internal edges forming K2,2 between {x,z} and {y,w}, with p adjacent to x,z and q adjacent to y,w. All x,z,y,w degrees are exhausted. The sole remaining edges at p,q must lead outside I (otherwise p-q is an edge and the entire graph is K3,3). The old matching inside I is xy,zp,qw, so all exterior vertices are matched in the exterior and some exterior marks exist.

For an exterior vertex r put P=d(r,p), Q=d(r,q). Entry through p or q gives the exact formulas

    d(r,x)=d(r,z)=min(P+1,Q+2),
    d(r,y)=d(r,w)=min(P+2,Q+1).

They follow by taking the last entry into I on a shortest path; the distances from the entry ports to the indicated vertices are 1 or 2, and the reverse upper bounds follow by concatenation. For each exterior mark r the old shadow equality implies Q>=P+1 (direct integer comparison of the two minima). For any exterior vertex u, if unselected take its exterior matched neighbor r. The triangle inequality gives d(u,p)<=d(r,p)+1<=d(r,q)<=d(u,q)+1. If selected the stronger bound is already known. Hence every exterior u satisfies

    d(u,x)=d(u,p)+1.

Replace p by q, keep x,w, and match internally by xp,wz,qy. This is a valid perfect-matching transversal. No exterior pair acquires a uniform code offset: the removed p coordinate is recoverable from the retained x coordinate by subtracting one.

The new inside marks are x,w,q; the outside vertices z,y,p have respective triples of distances to x,w,q:

    z: (2,1,2),   y: (1,2,1),   p: (1,2,d(p,q)).

Since d(p,q)>=2, these triples are distinct. Every exterior vertex has distances at least two to both x and w (no exterior edges reach these vertices). Thus no ordinary tie involving an inside outside-mark vertex is possible. Any mixed marked/unmarked shadow must have both endpoints inside I or both outside I, because the unique marked neighbor is its matching mate, and all matching edges stay on one side. Inside, y has at least two marked neighbors and cannot be a shadow. The only possible marked neighbor of z is w; any exterior mark r has d(r,z)=P+1<P+2=d(r,w), ruling out that shadow. Vertex p has x as a marked neighbor, and the same r has d(r,p)=P<d(r,x)=P+1. Hence p cannot shadow x. No new internal or mixed bad pair is created, and the old pair {x,y} has disappeared. Contradiction.

This proves that the minimizing transversal has no shadows and is doubly resolving.

## 5. Exceptions, evidence and novelty scope

For K4 mark any three vertices: there is only one outside vertex, with three marked neighbors, so neither ordinary ties nor nonzero offsets survive. For K3,3 mark two vertices from each part. The two outside vertices lie in opposite parts, have different adjacency signatures, and both have two marked neighbors. Again there are no offsets. Sizes are 3 and 4, respectively.

The ordinary locating-dominating bound for cubic graphs is related to earlier work, including Foucaud--Henning, [arXiv:1412.2865](https://arxiv.org/abs/1412.2865) (twin-free cubic graphs, matching arguments), and Chakraborty--Hakanen--Lehtila, [arXiv:2406.19278](https://arxiv.org/abs/2406.19278) (the n/2 locating-dominating bound for subcubic graphs). We do not claim a new ordinary location-domination bound; the proof above is included to establish the required perfect-matching transversal property rather than assume it from an arbitrary locating-dominating set. The uniform-offset shadow elimination is the substantive extra step. Bounded searches did not locate this matching-transversal doubly resolving theorem in earlier literature, but priority is not fully cleared. No complete-original count change.

Formal evidence: [CubicDoubleResolution57.lean](../sims/CubicDoubleResolution57.lean), Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, 13 named theorem axiom reports, standard axioms only. It proves exact integer-metric offset classification, geodesic-neighbor recovery of a removed mark, shadow-neighbor uniqueness, all six-vertex gadget arithmetic and exterior pair transfer, and width-one offset exclusion. The graph-theoretic locating-transversal exchange, Petersen/Tutte, graph instantiation of the metric and matching, and finite minimization are prose, not a full Lean formalization.

Regression: [cubic_double_resolution_agent57.py](../sims/cubic_double_resolution_agent57.py), Python/NetworkX 3.6.1, seed 570214. All labeled cubic graphs through n=8 generated; exact isomorphism reduction, then all matching/transversal starts on each nonexception connected representative. Counts n=4: 1 graph, n=6:70 graphs, 1 nonexception representative, 32 starts; n=8:19355 graphs, 19320 connected, 5 representatives, 512 starts. Additional seeded larger random cubic graphs (up to 106 vertices, including gadget insertions) and all starts on a six-vertex gadget insertion into K4. Total 2063 starts, 719 locating exchanges (678 reduce collisions, 41 reduce the cut while preserving collision count), 8 single-shadow exchanges, all passed. No actual six-vertex shadow-exchange case arose, so that branch relies on the proof and metric lemmas rather than observed regression coverage. Tests are supplementary, not the proof.

## 6. Next bottleneck

This cubic theorem is now extended to every 2-connected graph of minimum degree at least three by the [degree-excess expansion theorem](degree-excess-double-resolution-agent57.md), still not to arbitrary subdivisions of cubic kernels. In subdivisions, a matching-transversal of branch vertices need not dominate thread interiors, so the offset classification cannot be applied without new marks or a new metric argument. Investigate extension to weighted threads, higher-degree kernels, or direct spanning-tree gate structure. In particular, do not claim that suppressing degree-two vertices preserves double-resolution cost.
