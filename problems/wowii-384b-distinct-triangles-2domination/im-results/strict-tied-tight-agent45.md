# Strict-plus-tied tight exclusion for two markers

Agent45, 2026-12-04. Conditional on the exact odd-matching reduction and profile correspondence of [Agent3](odd-matching-switch-agent3.md), following the [single-strict-tight theorem](single-strict-tight-agent45.md). No new original-solution count; independent review and external priority pending.

**Theorem.** No reduced two-marker counterexample has `(a,u,z,b)=(1,0,1,0)`, regardless of heavy counts or order. This excludes all 22 outstanding profiles of that type, leaving 13 two-marker profiles (and the unchanged 650 one-marker profiles).

## Setup and two exchanges

Use the inherited notation: W=A union B, |A|=q, |B|=q-1; two marked pair units. All high-vertex triangle labels T are distinct and >=2, counting an additional low triangle for each marked endpoint. A selection of q+1 units must fail: a selected W singleton needs two outside high neighbors, a selected marker endpoint one outside high neighbor other than its partner. Tight A vertices are d=(1,2,0), a strict tight with one A neighbor and B neighbors U,V, and zeta=(2,2,0), a tied tight. Both have no P neighbors. Every B heavy meets one of d,zeta, and margin-one B heavy meets d. Here (i,c,e) counts same-side W, opposite-side W, and marker neighbors.

Every B vertex has c>=2: c=1 implies i=0, e>=2, so the vertex is heavy with margin one and has sole A neighbor d. It has no B neighbors and cannot be adjacent to either of the other two neighbors of d; this gives T(d)<=1. Thus selecting B and both marked pairs forces some endpoint r1 without an A neighbor.

By minimality of the A tight count, flipping zeta (a tied vertex) must produce at least one newly tight old-B vertex: the old smaller side has no tights, zeta remains tight, and the new larger side must have at least two tights. Such a newly tight vertex has c+e=3 before the flip and margin c-i>=2; hence it is ordinary, with type (0,2,1), (0,3,0), or (1,3,0). In particular at least one B neighbor of zeta is ordinary; there are at most three B heavies, all incident to the four cross-edges of d,zeta, one of which goes to an ordinary vertex.

For any B vertex Y, select B minus Y, zeta, and both marked pairs. These are q+1 units. zeta has two outside A neighbors. A selected B vertex is safe unless it is a B neighbor of zeta with c=2 (a guard); by the margin bound its i=0. All marker endpoints with an A neighbor are safe, since zeta sees no P. The no-A endpoints are safe exactly when each meets Y. Thus this exchange succeeds if every guard equals Y and every no-A endpoint meets Y. In particular with no guards any common B neighbor of the no-A endpoints suffices; with one guard its removal suffices if it meets all no-A endpoints.

If the B neighbors U,V of d are adjacent, either may be removed from B and replaced by d while both pairs are selected. d has its A neighbor and the removed B neighbor outside; the other B neighbor has its remaining A neighbor and the removed B neighbor outside; all other selected B vertices retain c>=2. Again this exchange succeeds if all no-A endpoints see the removed vertex.

A pair is A-confined if an endpoint p has all its external high neighbors in A. Such p has an A neighbor. For an unconfined pair k, select A and k. Its endpoints are safe, d,zeta cannot fail (no P neighbors), and a failing A vertex x sees both endpoints of k with c+e=3. The possible types are (0,0,3),(0,1,2),(1,1,2). The first is impossible because the c=i=0 vertex is a nonadjacent tie to zeta. Thus x has exactly the two endpoints of k as P neighbors. If i=0, T(x)<=3. If i=1, x is tied and its sole A neighbor is zeta by the tie clique; T(x)<=4. Moreover equality T(x)=4 forces its unique B neighbor adjacent to zeta, and x meets only that vertex among the other three neighbors of zeta, so T(zeta)<=4. Every endpoint of an unconfined pair has an A neighbor. As at least one endpoint has no A neighbor, at least one pair is confined.

For any guard Y of zeta, its only other A neighbor is w and it has no B neighbors, giving T(zeta)<=4. An ordinary guard has e=1 by degree>=3 and ordinariness, so T(Y)<=2: among zeta,w and its marker neighbor only zeta-w and w-marker can occur.

## Case 1: an ordinary guard

Let g be an ordinary guard. Then T(g)=2, T(d)=3, T(zeta)=4 by distinctness and the caps above. No unconfined pair is possible: either type of blocker would need one of 2,3,4. Both pairs are therefore confined, written p1,r1 and p2,r2, where p1,p2 are confined, r1 has no A neighbor. All B neighbors of a marker which are ordinary have i=0,e=1 and cannot contribute any triangle using a B-B or B-P edge. Since p1,p2 have no B neighbors or interpair P neighbors, r1 must have a B neighbor and
[
T(r1)=1+E_B(R1)+I(r1r2)|R1\cap R2|,
]
where Rj is the set of B-heavy neighbors of rj. (The only possible external P neighbor is r2; the partner p1 has no B or interpair neighbors.) Also g must see r2 and r2 has an A neighbor, since g sees exactly one marker and label 2 requires that marker adjacent to the other A neighbor of g. Because T(r1)>=5 and t<=3, t=1,2 are impossible from the bound 1+binom(t,2)+t<=4.

If t=3, the three heavy vertices are distinct: two B neighbors U,V of d and the other B neighbor H of zeta, because g is ordinary and every B heavy must meet a tight. T(d)=3 implies UV is an edge. If r1 sees U or V, the second exchange above succeeds, since r2 has an A neighbor. Consequently R1 is contained in {H}, whence T(r1)<=2, a contradiction.

## Case 2: no ordinary guard, both pairs confined

At most one guard H exists, since at least one B neighbor of zeta is ordinary. Write p1,r1 and p2,r2 as in Case 1, again r1 has no A neighbor. Both p's have A neighbors, and r1 has a B neighbor.

If r2 has an A neighbor and no guard exists, remove any B neighbor of r1 and use the zeta exchange. If H exists and sees r1, remove H. Otherwise H sees at most the single marked endpoint r2, incompatible with H being heavy and i=0.

If r2 has no A neighbor and H exists, its two A neighbors have no adjacency to r1 or r2, and p1,p2 have no B neighbors. Since H has i=0 and is heavy, it sees both r1 and r2. Removing H gives the exchange. With no guard, a common B neighbor of r1,r2 similarly gives the exchange. If none exists, the triangle formula in Case 1 (valid for both r1,r2 in this subcase) gives T(rj)=1+E_B(Rj), so each disjoint set Rj has size at least two. This needs at least four B heavies, whereas t<=3.

## Case 3: no ordinary guard, exactly one pair confined

Let p,r be confined (p confined endpoint) and k1,k2 unconfined, with blocker x described above. All endpoints except r have A neighbors, so r has none. If T(x)<=3, d,x use both labels 2,3. Otherwise T(x)=4, T(zeta)<=4, and d,zeta use 2,3. In either case both labels 2,3 are occupied, so T(r)>=4. With no guard, r must have no B neighbor or the zeta exchange succeeds. Then T(r)<=2 (the only possible triangle beyond its low triangle uses k1k2), contradiction.

The unique heavy guard H cannot meet r, or removing H succeeds. Its marker neighbors must therefore be exactly k1,k2, since i(H)=0 and p has no B neighbor. Its two A neighbors are zeta and w. Because zeta has no P neighbor, T(H)<=4, counting at most zeta-w, k1-k2, and w-k1,w-k2. Also T(zeta)<=4 since H is a guard. If x has label 4, d,zeta,x already occupy all labels 2,3,4, leaving none for H. If T(x)<=3, d,x occupy 2,3 and the distinct H,zeta both require label 4. Contradiction.

All cases are excluded. The argument does not depend on h, s, or exact triangle counts beyond distinctness.

## Exact coverage

The inherited 35 outstanding m=2 profiles after the single-strict-tight theorem have counts 16,9,6,4 at h=17,19,21,23. The new predicate removes 8,6,4,4 respectively (11 t=2 and 11 t=3). The remaining 13 have a=0 (12 rows) or u=1 with a=1 (one row). The [coverage replay](../sims/check_strict_tied_agent45.py) uses the pinned compact certificate reader and earlier exclusions, not fresh SAT or approximate optimization. Original remains open; 663 residual profiles, including 650 one-marker. All previous assumptions and independent review requirements remain.
