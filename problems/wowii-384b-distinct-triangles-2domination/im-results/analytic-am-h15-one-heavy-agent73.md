# Analytic exclusion of the remaining order-15 AM profile with one B heavy

**Agent73 author-level companion, 2026-12-04. Independent review pending.** This adapts the exchange structure of Agent35's order-15 AM theorem (exact blob `db0339de290e14ab11418c0a38bbefca103c0413`) to frozen frontier row 31: profile `100151`, AM, k=2, anchors 7 or 10. No new original or solved count is asserted. Unlike Agent35's stronger t=2 local theorem, this argument uses minimum tight count to exclude cross degree two at the sole B heavy. It never uses a leaf bonus.

## Setting and theorem

Let `A={a,x,z}∪Y∪{o}` have seven vertices, with `|Y|=3`; x,z are the two A heavies of internal degree at least two, Y the three A heavies of internal degree at most one, and o ordinary. The unique A tight a has type `(1,2,0)`. Let B have six vertices: its tight b of type `(1,2,0)`, its sole heavy r, and four ordinary vertices. The marked pair is `{p,m}`, with p A-only, m mixed, and pm present. All fifteen high triangle labels are distinct and at least two, with the extra low-triangle correction at p,m. The W cut is maximum, B has strict positive margins, and the larger side A minimizes its number of tight vertices among the balanced maximum cuts.

Assume there is no safe eight-W selection and no safe selection of seven W vertices plus P, with two outside high neighbors at a W vertex and one at each selected marker. We prove a contradiction. The corresponding selections give nine removable vertices after including or replacing the low triangle vertex, exactly as in Agent35's theorem.

The tights a,b occupy labels two and three and are nonadjacent; every other W vertex has degree at least four. Every B ordinary therefore has cross degree at least three. The selection `A∪{r}` forces ar. Write v* for a's other B neighbor; it is ordinary, and

`N_B(a)={r,v*}`.

This exceptional ordinary vertex is retained explicitly below. No other B ordinary sees a. The marker p has at least two A neighbors.

## 1. The sole B heavy has cross degree at least three

If c(r)=2, strict B margin, e(r)≤1 and heaviness force `(i,c,e)=(1,2,1)`. Swap a,r across the cut. Its loss is `1+1−2=0`, and side sizes are unchanged. The moved r remains non-tight, so minimum tight count forces a newly tight old-A vertex v. Necessarily rv=1, av=0, and c(v)+e(v)=3. The new maximum-cut inequality gives c(v)−i(v)≥2; degree at least four gives i(v)≥1. Thus v is the unique ordinary o of type `(1,3,0)`.

Consequently `N_A(r)={a,o}`, ao=0 and o has no marker neighbor. The sole B mate j of r is b or an ordinary vertex; because it has an internal neighbor, it has no marker neighbor. In `N(r)={a,o,j,m}`, only aj and oj can be edges. Therefore τ(r)≤2, contradicting the occupied labels two and three. Hence c(r)≥3.

For any high-internal A heavy q, the selection `B∪{q}∪P` can now fail only at b, if bq is present, or at m, if q is its unique A neighbor. Therefore either both high-internal vertices are exactly `N_A(b)`, or one is the unique A neighbor of m and the other meets b.

## 2. The unique-marker alternative

Write the exceptional vertex as z, so `N_A(m)={z}` and `N_A(b)={x,q}`. The vertex q is in Y or is o; it cannot be a because the degree-three tights are nonadjacent.

Every Y vertex has internal degree one and exactly the marker p: it cannot see m, and heaviness forces these two incidences. Its cross degree is at least two. X vertices have cross degree at least two by maximum cut, and o has cross degree at least three. The vertex x has cross degree at least three because it meets b, whose margin is one.

If q is in Y, the marked selection `(A\{q})∪{b}∪P` is safe: b sees q and its B mate outside, p sees q, m has a B neighbor outside, x retains two cross-neighbors, and every other selected A vertex retains all its at least two cross-neighbors. Thus `N_A(b)={x,o}`.

There are eleven vertices outside `{x,z,r,v*}`. All have labels at most eleven:

* a,b have labels two and three.
* A has at most six internal edges, and deleting a leaves at most five: charge every edge except the possible core edge xz to one of the five internal-degree-at-most-one vertices.
* B has at most five internal edges, and deleting b leaves at most four: every internal edge meets one of the five nonheavy vertices of internal degree at most one.
* Each Y vertex has neighborhood consisting of its A parent, p, and at most five B vertices excluding b. Its label is at most `1+5+4=10`.
* The A ordinary o has label at most `6+5=11` if it has an internal neighbor, and at most five otherwise.
* Each of the three B ordinary vertices other than v* misses a. An internal mate gives label at most `5+6=11`; a marker mate must be m and gives at most `5+1=6`.
* The A-neighborhood of p induces at most one core edge and three Y incidences; an included o has internal degree zero. Hence τ(p)≤6.
* The B-neighborhood of m has no internal edge: any ordinary neighbor of m has internal degree zero and there is only one heavy. With its sole A neighbor z, this gives τ(m)≤7.

These eleven distinct labels would lie in the ten integers 2 through 11, a contradiction. This argument explicitly removes v* from the pigeonhole set; it never assumes that v* misses a.

## 3. The common-guard alternative: pair guards

Now write `X={x,y}=N_A(b)` and `U=Y={u,v,w}`. For a nonadjacent pair in U, the selection consisting of B and that pair can fail only at:

* the sole heavy r of type D=`(2,3,0)`, with A neighborhood a plus that pair; or
* an ordinary F of type `(1,3,0)`, whose A triple contains that pair.

The D cannot be b's internal mate: their A-neighbor sets are disjoint, giving τ(b)≤1. An F cannot mate b either: its A triple meets X in at most one point and induces at most two edges, giving τ(F)≤3.

### U cannot be independent

An F cannot see all of U, which would give label at most three. Thus its A triple is a U pair plus one other vertex. Its label is four or five, so at most two F vertices exist. Two F vertices cannot mate each other: equal A triples give equal labels, while distinct triples give both labels at most four.

If an F not equal to v* mates a D, it misses a, and label four requires its U pair to equal the D's pair. If F=v*, its A triple is a plus its U pair; because a has internal degree one, a distinct D pair would give its label at most `1+2=3`. Thus an F covering a different pair from D cannot mate D, including the exceptional v* case.

All three independent pairs need coverage. There must be exactly one D and two F vertices covering three distinct pairs. D can mate neither b nor either F, so its two internal neighbors are the two remaining ordinary B vertices. Their internal slots are consumed. The vertex b cannot mate D or either F, and cannot mate either consumed ordinary vertex. This is impossible.

### U has one edge, and there is no D

Relabel so uv is the internal U edge. The two high-internal A vertices x,y must be adjacent: otherwise they need four incidences to a,w,o, which have only three internal slots. No edge joins two of a,w,o, since it would leave too few slots for x,y to each have a second neighbor. Thus every internal neighbor of a,w,o is x or y.

Any F now has label at most four. There is at most one, and it must have label four. At least one F covering a nonedge uw or vw exists because one D can cover at most one of those two pairs. Such an F cannot mate D: if its third A neighbor is a, its A triple is independent; otherwise its A triple has at most one edge and intersects the D triple in at most two points. Either way its label would be at most three. It cannot mate b as already shown.

If D existed, its two internal neighbors would consume two ordinary slots, neither belonging to F. F would have to mate the one remaining ordinary vertex, consuming both remaining slots. Again b would have no possible internal mate. Thus no D exists. The unique F must cover both nonedges, so, writing it as f,

`N_A(f)=U`, `τ(f)=4`, and the internal mate of f sees all U.

In particular f≠v*, since f does not meet a.

## 4. The first exchange has only ordinary obstructions

Consider `S0=(B\{f})∪U`. Every U vertex is safe because it loses at most one internal neighbor and gains f outside. The vertex b is safe. The mate of f is safe: a heavy mate sees a outside; an ordinary mate has at least four A neighbors or it repeats label four, so it has an A neighbor outside U as well as f outside.

A failing heavy r would have e=0 and A neighborhood a plus two or three U vertices. The two-U case is the D already excluded. The three-U case has c=4 and internal degree two or three. It cannot mate b or f. Its internal neighbors therefore consume at least two of the three ordinary vertices other than f. Since f cannot mate b or r, it must consume another ordinary slot. This leaves no internal mate for b. Hence there is no heavy obstruction.

Any remaining failing ordinary vertex g must have type `(1,4,0)` and A neighborhood `U∪{z}`, where now

`z∈{a,x,y,o}`.

The extra possibility z=a is exactly g=v*, and is not discarded. The c+e=3 cases repeat the unique F label, a `(0,3,1)` vertex with A neighborhood U has label at most four, and an internal-degree-zero vertex with four A neighbors has label at most two. Thus the displayed obstruction list is exhaustive. Its labels are five or six; if z=a or o, the upper bound is five.

## 5. The ordinary obstruction yields a final safe exchange

There are at most two ordinary obstructions, by their labels five and six. If there are two and neither sees o, o has at most the heavy r and the remaining ordinary vertex as B neighbors, giving total degree at most three. If both see o, both have label five. If exactly one sees o, it has label five and the other has label six; o's B-neighborhood contains only r, the remaining ordinary vertex and the obstruction seeing o. It has at most two internal B edges, and an internal A neighbor or a marker contributes at most two further triangles. Thus τ(o)≤4, impossible. Hence at most one obstruction g remains.

The obstruction g cannot mate b, and it cannot mate f because f's mate was safe in S0. Suppose it mates an ordinary t, and call the remaining ordinary vertex h. The only possible internal edge among `{r,h,t}` is rh, because t's internal slot is occupied by g. If z≠o, the B-neighborhood of o is contained in `{r,h,t}`; an internal A neighbor contributes at most three triangles, giving τ(o)≤4. If z=o, then τ(g)=5, the B-neighborhood of o is contained in `{r,h,t,g}`, and its internal edges are among rh and tg. An internal A neighbor cannot see g and contributes at most three triangles, giving τ(o)≤5. Marker alternatives give no larger bound. Both cases contradict the already occupied labels. Therefore g mates the heavy r.

Let t,h be the other two ordinary vertices. If z≠o, then `N_B(o)⊆{r,t,h}`. There are at most two internal edges in this set. An internal A neighbor contributes at most three more triangles, so τ(o)≤5. A marker neighbor gives at most three triangles: each internal edge consumes an ordinary vertex's marker slot. Thus τ(o)=5 and τ(g)=6. Equality forces an internal A neighbor x0 of o, all three cross edges from both o and x0 to r,t,h, and both internal edges rt,rh. The z=a subcase cannot attain τ(g)=6 and is already contradictory.

If z=o, then τ(g)=5. There are at most three internal edges in `N_B(o)⊆{r,t,h,g}`, namely rg,rt,rh; an internal A neighbor cannot see g and contributes at most three further triangles. A marker neighbor gives at most four. Therefore τ(o)=6, and equality again forces x0, the edges from both o and x0 to r,t,h, and rt,rh.

In either equality case take

`S2=(B\{f,g,r})∪U∪{a,o}`.

This has eight W vertices. Every U vertex sees f and g outside. Each of a,o sees its internal A neighbor and r outside. The tight b sees x,y outside. Each of t,h sees its internal mate r and x0 outside. Thus all selected vertices have two outside high neighbors, a contradiction.

This excludes the common-guard case and completes the profile exclusion. Every safe-selection argument ignores the leaf, and both tight-label assignments are covered. The exceptional ordinary v* adjacent to a is explicitly handled in the independent-U pair comparison, retained as the z=a ordinary obstruction, and excluded from the unique-marker pigeonhole set.
