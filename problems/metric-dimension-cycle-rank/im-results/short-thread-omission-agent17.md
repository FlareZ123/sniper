# Alternating branch omissions in uniquely geodesic thread kernels

Agent 17, 2026-12-12. Author-level partial theorem toward the Eroh–Kang–Yi conjecture; no claim of the unrestricted conjecture or new complete-original count. This gives bounds independent of subdivision lengths.

## Theorem

Let G be a finite connected simple graph of minimum degree at least two, not a cycle. Its branch vertices B are those of degree at least three. Assume every maximal degree-two thread has distinct branch endpoints and is the unique shortest path between its endpoints (including threads of length one). Fix a successful chronological zero-forcing schedule with k initial seeds. Each vertex has at most one forcing successor and every nonseed has one predecessor; write T for blackening time, with all seeds at time zero. 

Let U be a subset of B, and R=B\U. Assume:

* Each v in U has its actual forcing predecessor p_v in R and at least one other actual neighbor in R.
* No thread of length at least two has both endpoints in U.
* Every thread of length at least two incident with U has no seed in its interior.

Then R resolves all vertices of G. If G is bipartite, R also resolves all edges (edge distance is the minimum distance to an endpoint).

Consequently, let g count branch vertices with a forcing predecessor and successor both actual branch neighbors and no incident long thread with a seeded interior. Write b=|B|, h=b-g, and let ell count the threads of length at least two. Then
\[
 \dim(G)\le b-\lceil g/2\rceil=\lfloor(b+h)/2\rfloor;
\]
for bipartite G the same bound holds for the simultaneous vertex/edge resolving number (not mixed metric dimension). In particular the Eroh–Kang–Yi bound holds when
\[
 b+h\le 2c(G)+2k+1.
\]
A convenient sufficient condition is 2 ell <= 2c(G)-2-b+3; in particular this proves the bound when there is at most one long thread, however long it is.

## Proof: distance facts

Write d for graph distance. An interior vertex x of a long thread v--w of length L has depth i from v and remaining distance t=L-i from w. Both i,t are positive integers. Since the thread is uniquely shortest, d(v,w)=L and all its subpaths are geodesics. For a landmark r outside its interior,
\[
 d(r,x)=\min(d(r,v)+i,d(r,w)+t).
\]
For an edge at depth i (between vertices of depth i and i+1), the analogous formula holds with t=L-1-i; now i,t>=0. These formulas follow by considering the endpoint through which a shortest walk last enters the thread, and using the two candidate walks for upper bounds. They also hold for length-one edges.

If v is omitted, w marked, and r is a marked neighbor of v distinct from w, then d(r,w)>=L: triangle inequality gives >=L-1, and equality yields an alternate shortest v--w walk beginning with vr rather than the thread. Thus for an interior vertex the r-coordinate is i+1, strictly through v. In the bipartite case parity improves d(r,w)>=L+1, and the same strict conclusion holds for edges (including length one, when r is distinct from w). Call this the anchor identity.

A marked branch vertex is resolved by its zero coordinate. Every item on a thread with both endpoints marked is uniquely resolved among items of its type by the two endpoint coordinates: for vertices the sum of those distances is L, so any tied item belongs to the unique shortest path and has the same position; for edges it is L-1, so a walk via that edge between the endpoints has length at most L (and hence exactly L), likewise placing the edge uniquely on the thread. The two nearest endpoints of the edge must be different, because a single endpoint would give a walk of length L-1.

## Vertex resolution

Remaining vertices are the omitted branch vertices and interiors of long threads with one omitted endpoint. Regard each such interior as belonging to its omitted root v.

Two distinct omitted branch vertices cannot have the same code. Otherwise each one's marked forcing predecessor is adjacent to the other, so each had to be black before the other was forced, impossible. An omitted branch vertex cannot tie with an interior vertex, since the former has two distinct marked neighbors and the latter has at most one.

Consider two interior vertices x,y of depths i,j, marked endpoints w,w', thread lengths L,L', and remainders t,t'. If their omitted roots coincide, the anchor identity gives i=j. If w=w', the unique-shortest assumption gives the same thread, and hence x=y. Otherwise d(w,y)=t and d(w',x)=t'. The first endpoint formula gives
\[
 t=\min(L+i,d(w,w')+t')=d(w,w')+t'
\]
because L+i>t. The other gives t'=d(w,w')+t. This is impossible for distinct w,w'.

Suppose now the omitted roots v,v' are distinct and codes tie. Choose a marked neighbor r of v' different from w (there are two choices of neighbors). Its y-coordinate is j+1. As d(w,y)=t, either t=d(w,v')+j or t=d(w,w')+t'. In the first case d(r,w)+t>=j+2 (r differs from w, and marked w differs from omitted v'). In the second,
\[
 d(r,w)+t\ge d(r,w')+t'\ge L'+t'=j+2t'>j+1.
\]
Here r differs from w' automatically for a long thread, by unique shortness. Thus the x-coordinate j+1 must come through v, i.e. d(r,v)+i=j+1, giving i<=j. Reverse roles to get i=j; moreover every such r is adjacent to v.

Apply this to r=p_{v'} unless p_{v'}=w. Adjacency to v forces T(v)<T(v'). In the exception w=p_{v'}, w's unique force is to v', so its neighbor on the v--w thread is already black before this force. Trace forcing predecessors from that interior neighbor backwards along the thread. No interior seed exists and the trace cannot end at w, which did not force into the thread. The degree-two interiors and strict time decrease force the trace to reach v. Thus again T(v)<T(v'). The reverse argument gives T(v')<T(v), contradiction. This proves vertex resolution.

## Bipartite edge resolution

After discarding the uniquely resolved both-marked threads, remaining edges are of two types: (I) edges on a thread with one omitted and one marked endpoint (length one allowed), (II) actual edges joining two omitted branches. There are no longer threads between omitted branches.

For two type-I edges x,y use the depth/remainder notation above, now t=L-1-i and t'=L'-1-j. If either is a length-one edge, a tied code has zero at its marked endpoint, so both threads have the same marked endpoint. Thus in comparing depths we may always choose an anchor distinct from the other marked endpoint and from its own marked endpoint: for a long thread the latter is automatic, and for a direct edge at least one of the two marked neighbors remains. The anchor identity and the preceding depth argument apply unchanged except that the second lower bound is now d(r,w')+t'>=L'+1+t'=j+2t'+2. The first lower bound is unchanged. Therefore tied codes give i=j.

For equal roots, distinct marked endpoints would imply t=d(w,w')+t' and t'=d(w,w')+t, since L+i>t, L'+i>t'. Equal marked endpoints give the same thread and same edge. For distinct roots, apply the marked predecessor chronology as before. If the predecessor is its own marked endpoint on a direct edge, its zero coordinate forces the other edge to be incident with it; equal depths i=j=0 and t=t'=0 then force both edges direct, so that predecessor is adjacent to the other omitted root. If instead the predecessor equals the other marked endpoint but not its own direct-edge endpoint, the other thread is either direct (adjacency) or long (the predecessor-trace argument). Otherwise the equal-depth anchor calculation gives adjacency directly. Each direction thus contradicts the other in chronological order.

For two distinct type-II edges with disjoint endpoints, choose the earliest-blackened of the four endpoints. Its marked predecessor, at distance one from its edge, would have to be adjacent to an endpoint of the other edge, contradicting earliest blackening. If the edges share omitted endpoint z and have other endpoints u,v, the marked predecessor of u is in the same bipartition class as z and so cannot be adjacent to z. Tied codes force it adjacent to v; the reverse implication from the predecessor of v contradicts chronology.

Finally compare a type-II edge uv with a type-I edge on v'--w'. A zero coordinate at w' distinguishes them unless t'>=1. If j>=1 the latter edge has both endpoints internal and at most one marked neighbor, whereas uv has at least two; so equality requires j=0. The type-I edge is now v' joined to the first interior vertex of a long thread. If v' differs from u,v, the marked predecessor of u must be adjacent to v' or be w' when L'=2 (those are the only ways for its distance to the type-I edge to be one). In the first case v' blackens before u; in the second the seed-free interior predecessor trace gives the same conclusion. Likewise v' blackens before v. But the marked predecessor of v', at distance one from its edge, must be adjacent to u or v, giving the opposite order. If v'=u, the omitted vertex v has two distinct marked neighbors, both in u's bipartition class. Neither is adjacent to u, and at most one (w' when L'=2) is adjacent to the first interior vertex. The other distinguishes the edges; the v'=v case interchanges the roles. This exhausts the edge cases.

## Selection and count

Call a branch vertex eligible if counted by g. Forcing arcs form disjoint directed paths. Restrict their underlying paths to eligible vertices and select a larger parity class from every component; this independent set U has size at least ceil(g/2). Each selected vertex's predecessor and successor are distinct marked branch neighbors. Long threads incident with it are seed-free by eligibility. No long thread can join two selected vertices: neither can force into it, because each forces its marked branch successor instead. Without interior seeds, the first interior vertex of such a thread could never blacken. Thus the hypotheses hold.

Degree excess gives b<=2c-2. At most 2k branch vertices are path starts or ends. Every remaining branch vertex that is not eligible must be incident with at least one long thread (otherwise both force neighbors are branch neighbors and no seeded long thread is incident). Thus h<=2k+2 ell. Combining proves the claimed sufficient conditions; taking a minimum schedule gives k=Z(G).

## What this does and does not resolve

The proof handles arbitrarily long threads with the stated structural/forcing conditions, and can save roughly half the branch landmarks in sparse mixed kernels. It does not settle nonunique or nonshort threads, internally seeded incident threads, or schedules whose long forced segments destroy too many eligible vertices. The edge result requires bipartiteness; the vertex result does not. This is complementary to the earlier [subdivided-cycle fort bound](subdivided-cycle-forts-agent17.md) and [nonshort thread deletion obstruction](forcing-restriction-agent116.md).

A naive alternative, that adjoining an arbitrary feedback vertex set to a minimum zero-forcing set suffices, is false: take edges 01,13,14,23,24, seed vertices 1,3, with forces 3->2,2->4,1->0. The set {1} hits the only cycle, but vertices 0 and 4 have equal codes (1,2) on {1,3}. The proof above avoids that obstruction by its anchor and predecessor conditions.

The companion Lean file [ShortThreadOmission17.lean](../sims/ShortThreadOmission17.lean) checks twelve integer arithmetic/chronology lemmas under Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true, using only standard axioms (propext, Classical.choice, Quot.sound). This is a scalar-lemma certificate, not an end-to-end formalization of graph distances or forcing schedules. Independent review and scoped priority check remain needed.
