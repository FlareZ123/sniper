# Explicit parity projection and kernel-checked separator certificates

Agent107, 2026-12-09. Companion to `odd-triple-deficit-agent107.md` and the original separator proof of Agent38. This supplies a new simultaneous nonexpanding projection (rather than a successive Helly-ball extension), and formalizes the full local graph geometry used by the half-odd-triple theorem.

## Doubled metric formulation

Contract the induced terminal components to marked vertices. Let `w=0` at marks and `w=1` elsewhere; double the component-cost metric, so an edge has integer length `w(x)+w(y)`. Denote its shortest path metric by D. Because adjacent distinct marked vertices cannot occur after contraction, all edges have positive length. For any vertices, `D(x,y) mod 2=(w(x)+w(y)) mod 2`; this is true of every walk length. At marks, `c=D/2` is the integer component-cost metric. For graph-theoretic purposes the proof needs only the D metric axioms, this parity, edge upper bound, and connectivity, not geodesicity or finiteness of the ambient graph. A separator is a nonempty set of vertices of weight one whose deletion destroys reachability between some pair of marks. A packing bound s bounds every finite family of pairwise disjoint separators.

## 1. Explicit projection

Given a root mark a and a finite nonempty family of tips i (marks), write `H_i=D(a,i)`. Let `g_ij` be nonnegative integer overlaps satisfying symmetry, `g_ii=H_i`, `g_ij<=min(H_i,H_j)`, `min(g_ij,g_jk)<=g_ik`, and `H_i+H_j-2g_ij<=D(i,j)`. Glue the intervals at depths up to their overlaps; equivalently, work directly with the point formula

    d_R((i,h),(j,k)) = h+k-2 min(h,k,g_ij).

Choose an anchor branch of positive height (the zero-height case is trivial). For each x simultaneously set

    h(x)=max_i max(0,H_i-D(x,i)),
    b(x)=any maximizing branch.

There is no iterative extension or consistency choice. The depth is 1-Lipschitz by the triangle inequality and taking maxima. If two selected depths have minimum at most their branch overlap, their projected distance is the absolute depth difference, hence at most D(x,y). Otherwise both depths are positive, so their defining deficits are untruncated. The subdominance inequality and triangle inequality give

    h(x)+h(y)-2g_b(x),b(y)
       <= D(b(x),b(y))-D(x,b(x))-D(y,b(y)) <= D(x,y).

The root maps to depth zero. For a tip i, its own deficit gives h(i)>=H_i, while the depth Lipschitz bound against the root gives the reverse. If H_i>0 and its selected branch is j, the deficit equation gives `H_j=H_i+D(i,j)`; subdominance implies `g_ij>=H_i`. Thus it maps to the correct point, even when there are tied maximizing branches. The case H_i=0 is automatic.

Every positive depth has parity w(x), by the metric parity and even tip heights. The only possible error is a nonmark at depth zero. Move all such vertices to the same point at depth one on the fixed anchor. Two moved vertices map together. If x is moved and y is not, `h(y)<=D(x,y)` by the raw Lipschitz inequality. Since `h(y) mod 2=w(y)` while `D(x,y) mod 2=(1+w(y)) mod 2`, the inequality has at least one unit of slack. The new projected distance is at most `1+h(y)<=D(x,y)`. The corrected projection is still nonexpanding, preserves all tip points and places all marks at even depth, nonmarks at odd depth.

## 2. Separator fibers without a topological-tree lemma

For odd t<H_i define

    F(i,t) = {x : depth(x)=t and t<=g_i,b(x)},
    U(i,t) = {x : depth(x)>t and t<=g_i,b(x)}.

The fiber contains only nonmarks. The tip i is in U; the root is outside. No graph edge avoiding F can leave U. Indeed, suppose x is in U and y is outside both U and F. Parity gives `depth(x)>=t+1+w(x)`. If `depth(y)<t`, then `depth(y)<=t-1-w(y)`, so projected distance is at least `2+w(x)+w(y)`. Otherwise the overlap `g_i,b(y)<t`; transitivity of overlaps implies `g_b(x),b(y)<t`. The projected distance is at least `depth(x)+depth(y)-2(t-1)>=3+w(x)>=2+w(x)+w(y)`. Both contradict nonexpansion and the edge-length upper bound. Every path from tip to root intersects the fiber, and connectivity makes the fiber nonempty. Hence F is a separator. Fibers at different levels are disjoint; at the same t, if `g_ij<t` they are also disjoint by overlap transitivity. Thus any finite list of distinct odd nodes below their tips gives that many disjoint separators. This argument handles repeated tips and requires no explicit quotient construction or Helly theorem.

## 3. Exact local count

For marks a,b,c,e with maximum matching weight `c_ab+c_ce`, use root a and three branches b,c,e. Heights are `2c_ab,2c_ac,2c_ae`. Set `x=c_ab+c_ac-c_bc`, `y=c_ab+c_ae-c_be`. Use overlaps `g_bc=x`, `g_be=y`, `g_ce=min(x,y)` (and diagonal heights). All overlap conditions follow from the metric triangles and exchange optimality; in particular each of x,y is at least `c_ac+c_ae-c_ce`. Count all odd nodes of b; on c count odd nodes strictly above x, on e strictly above y. The resulting disjoint fibers number

    N = c_ab + c_ac + c_ae - ceil(x/2) - ceil(y/2) <= s.

Both subtractions are nonnegative by the triangle inequalities. Since x and y have the parities of their respective triangle perimeters, this is precisely

    c_ac+c_ae+c_bc+c_be <= 2s+eps(a,b,c)+eps(a,b,e)

Root again at c for the other correction and take the minimum. The proof already permits repeated marks. If every tip height is zero, all four labels coincide and the conclusion is trivial. Applying the same four-label statement to `(a,b,a,a)` and `(a,b,c,a)` gives the pair bound and the parity-sensitive triangle bound respectively. Thus every connected graph with this doubled metric and packing bound s satisfies the entire `SepHalf107.Certificate`, without any further local geometric assumptions.

## 4. Formal scope

`SeparatorProjection107.lean` imports `SeparatorHalf107`. Its `GraphMetric` structure explicitly includes metric, weight/parity, edge-length and connectivity data. `Reach` is a vertex-avoiding walk predicate with both endpoints required to be allowed. `PackingBound` quantifies over finite lists of disjoint nonempty terminal-free separating sets, and so is satisfied by the source packing number after terminal contraction. The proof has no use of a pre-assumed local metric certificate. The six printed theorem declarations `Family.nonexpanding`, `Family.fiber_separator`, `Family.nodes_bound`, `graph_certificate`, `graph_metric_half_odd_bound`, and `graph_metric_terminal_deficit` all kernel replay with only standard axioms (propext, Classical.choice, Quot.sound). The final theorem gives the stronger all-terminal separator bound conditional on the original analytic component-cost lift. The graph-to-contracted-metric construction, original distance-sum lift, and sharpness examples are still analytic. No second independent author-level acceptance or additional original count is claimed.
