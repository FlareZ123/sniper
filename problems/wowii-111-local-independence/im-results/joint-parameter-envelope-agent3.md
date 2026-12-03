# Exact joint order–independence–complement-neighborhood envelope

Agent 3, 2026-12-03, Issue #2455. New analytic companion to WOWII 111. Independent review and scoped novelty for this strengthening pending; not an additional original count.

Let G be a finite nonempty simple connected graph, n=|V|, a=alpha(G), H=complement(G), S the minimum-degree vertices in G (maximum-degree in H), T=intersection_{s in S} N_G[s], t=n-|T|=|N_H(S)|, lambda(v)=alpha(G[N_G(v)]), and r=sum_v(lambda(v)-1). Put u=n-t. For a=1 G is complete, t=0 and r=0 for n>=2 (r=-1 for n=1). Assume henceforth 2<=a<=n-1.

## Theorem: exact minimum r at every feasible triple (n,a,t)

Necessarily a<=t<=n. The following list is exhaustive.

* If a<=t<=n-2, every triple is feasible and the exact minimum is
  `r_min = max(a-1, a(n-t)-n+a-1)`.
* If a>=3, t=n-1 is always feasible with minimum a-1; t=n is feasible iff n>=a+2, also with minimum a-1.
* If a=2 and t=n-1: for odd n>=3 the minimum is 1; for even n>=6 it is n/2+2; n=4 is infeasible.
* If a=2 and t=n: for even n>=4 the minimum is 2; for odd n>=5 it is (n+3)/2; n=3 is infeasible.

All extremizers are described below. This gives a new exact three-parameter lower envelope rather than just the fixed-(n,a) product optimum of Agent10.

## 1. Fundamental lower bounds and equality

Since H has an a-clique, its maximum degree D is at least a-1. If D>=a, the neighborhood of one maximum-degree vertex already gives t>=a. If D=a-1, every vertex of that clique has maximum degree, and their open neighborhoods cover the clique (a>=2), again t>=a.

Fix a maximum independent set I of size a in G, let R=V\I, and let B be the spanning I–R edge graph. Every vertex has positive B-degree. Write e=|E(B)| and c for its component count. For v in R let b(v)=|N_G(v) intersect I|. Then
```
r = e-(n-a) + sum_{i in I}(lambda(i)-1)
             + sum_{v in R}(lambda(v)-b(v)).
```
All slack summands are nonnegative. If c=1, e>=n-1 yields r>=a-1. If c>1, each component has an R vertex incident with a cross-component edge (I–R edges are already in B). At each chosen port v, its cross neighbor and its b(v) I-neighbors are independent in N_G(v), so its slack is at least one. Summing c bonuses and using e>=n-c gives r>=a. In particular r>=a-1 always, and equality forces B a tree and zero slack.

Let d=delta(G)+1. Every closed neighborhood in S has size d, so u<=d. If u<d, then e>=a(d-1)>=au, hence r>=au-n+a, strictly above au-n+a-1. If u=d, all N_G[s] equal T, so S is a clique of true twins. Thus at most one member of I has minimum degree, and e>=ad-1=au-1. Consequently
```
r >= max(a-1, au-n+a-1).
```
Equality in the second bound forces u=d, exactly one I vertex of degree d-1, all others degree d, and zero slack.

If slack is zero, every i in I is simplicial; the cliques C_i=N_G[i] contain their own private vertex i. They cover all vertices by maximality of I. They cover every edge: an R–R edge xy not sharing an I neighbor would give the independent set consisting of y and the b(x) neighbors in I, contradicting zero slack. The clique-vertex incidence graph is obtained from B by adjoining the private vertex copy of every i. If r=a-1 it is a tree, so the C_i glue along single vertices and are exactly the maximal blocks. Conversely any connected block graph with each block private-containing has a equal to its number of blocks and r=a-1 by tree incidence counting. This reuses the already independently accepted structural characterization.

More generally, any connected graph with an edge-cover by a cliques each having a private vertex has independence number a (private witnesses and clique cover) and lambda(v) equal to the number of incident cover cliques: private witnesses give the lower bound for a vertex in multiple cliques, while the incident cliques cover its neighborhood; a private vertex itself has local independence one. Hence r=sum_i |C_i|-n. This also shows that the cover cliques are canonical: each private vertex is simplicial with closed neighborhood its clique, and any shared vertex has at least two nonadjacent private neighbors.

## 2. Interior t<=n-2: attainment and every extremizer

Here u>=2. If n>=au, the lower bound is a-1. Every extremizer is therefore a private-containing a-block graph; since distinct smallest blocks meet in at most one vertex, u>=2 means there is a unique smallest block, of size u, and every other block has size at least u+1. Conversely all these graphs have the required u (cut vertices have degree strictly larger than the minimum). Construct them at every n>=au by gluing one K_u and a-1 copies of K_(u+1) at a common vertex and enlarging one larger block by n-au vertices.

If n<au, equality in the second lower bound gives exactly the canonical private-clique cover with one clique of order u and a-1 of order u+1, with no restriction on the incidence cycles. Conversely every connected such cover with n vertices attains the bound: only private vertices in the smallest clique have degree u-1 (every other vertex belongs to a larger clique), hence T is exactly the smallest clique, and r=au+a-1-n. For construction, note n>=u+a by t>=a. Start with a common core of u vertices; the smallest clique consists of u-1 of them and its private vertex, each larger clique contains all u core vertices and its own private vertex. This has u+a vertices. Keep one core vertex common to all cliques and split every other shared core incidence successively into a fresh private copy, retaining one copy of each original shared vertex. Each split increases order by one, keeps all clique sizes and private witnesses, and preserves connectedness through the common core vertex. The end graph has order au, so every intermediate integer order is achieved. At n=au the two descriptions coincide by tree incidence.

## 3. a>=3, t=n-1 or n

For r=a-1 the graph is precisely a private-containing a-block graph. The minimum-degree vertices are the private vertices of its smallest blocks, so T is their intersection. Multiple smallest blocks give u=1 exactly if all meet in a common vertex, and u=0 if their common intersection is empty. This characterizes every boundary minimizer.

To attain t=n-1, glue a edges at a common vertex and enlarge one block arbitrarily, leaving at least two size-two blocks. To attain t=n with n>=a+2, use a central triangle with a private vertex, attach two leaf edges at distinct other triangle vertices, attach the remaining a-3 leaf edges to one of these vertices, and enlarge the central triangle by n-a-2 vertices. The two disjoint leaf edges make T empty. When n=a+1, the sole vertex outside an independent a-set must be adjacent to every other vertex, so G is a star and t=n-1, never n.

## 4. a=2: boundary t=n or n-1

For a=2 all local independence numbers are 1 or 2, so r=n-f where f is the number of simplicial vertices in G. The complement H is triangle-free. If f=0 then r=n. Otherwise a simplicial vertex v shows that H is bipartite: N_H(v) is independent by triangle-freeness and V\N_H(v) is independent since G[N_G(v)] is a clique. Every H-edge touches N_H(v), so H has precisely one nontrivial component plus z isolates. Denote the bipartition of that component by P,Q with sizes p,q. A vertex in it is simplicial in G iff it is complete to the opposite part. Indeed, if it misses an opposite vertex w, w has some neighbor in the vertex's own part, giving an H-edge in its G-neighborhood. Isolates of H are not simplicial because H has an edge. Call complete-to-opposite vertices full.

**Both parts contain full vertices.** If p!=q, the maximum-degree vertices of H are exactly the full vertices of the smaller part, and t=max(p,q). For t>=n-1 this would require a singleton other part and z=0, making H a spanning star and G disconnected. Thus p=q, and t=p+q is even. For t=n-1, n odd, r>=1, attained exactly by H=K_(p,p) plus one isolate (r=1 forces the private two-block case, or directly f=n-1 and all nonisolated vertices full). For t=n, n even, z=0 and H must have a missing cross edge or G is disconnected. At least its two endpoints are nonfull, so r>=2, with equality exactly H=K_(p,p) minus one edge, p>=2. Both constructions have connected G.

**Only one part, say P, contains full vertices.** Write f for their number. Because a singleton part in a connected bipartite component gives a complete bipartite graph, p,q>=2. For t>=n-1 we have t>max(p,q), so maximum-degree vertices occur on both sides. Since full P vertices have degree q and all P degrees are at most q, maximum degree is q. Every Q vertex is nonfull and some has degree q, so p>q. Every Q vertex is adjacent to all f full P vertices, giving f<=q-1: if f=q, their degrees are exhausted and P outside those f would be isolated. Also all maximum-degree Q vertices together cover some subset of P, missing w>=0 vertices; full P vertices cover all Q. Therefore n-t=z+w.

For t=n odd (n=2q0+1), z=w=0 and q<=q0; hence f<=q0-1 and r>=q0+2=(n+3)/2. Equality forces q=q0,p=q+1,f=q-1. In that case P consists of q-1 full vertices and two nonfull vertices b,c. All Q vertices meet every full vertex; each meets at most one of b,c (degree bound q), and each of b,c must have some neighbor (no isolates). These conditions are sufficient, as maximum-degree Q vertices cover all P and full P vertices cover Q. Thus the exact extremizers are the complements of graphs of this form, with Q partitioned into two nonempty types meeting b or c and an optional third type meeting neither. The minimum is attained for every q>=2 by assigning one Q vertex to b and the remaining q-1 to c. This also makes G connected because a cross edge is missing in H. For t=n even, the same one-full-side bound f<=q-1<n-2 shows no other r=2 extremizers.

For t=n-1 odd (n even), z+w=1. If z=1,w=0, the nontrivial component has odd order n-1. As above q<=(n-2)/2, f<=q-1, so r>=n/2+2. Equality is precisely the previous odd-order extremal complement component plus one H isolate. If z=0,w=1, some Q vertex is not maximum-degree, since all P vertices have neighbors. If f=q-1, every nonmaximal Q vertex has exactly the full set as its neighborhood; all P outside that set would then have to be covered by maximal Q vertices, giving w=0. Thus f<=q-2, and p>q with even n implies q<=n/2-1. This gives r>=n/2+3, strictly worse. If f=0, r=n is strictly worse for n>=6. The claimed minimum n/2+2 is attained for every even n>=6 by adding an H isolate to the odd-order construction.

The exceptional n=3,t=3 is impossible by the star argument. For n=4,t=3, a universal H vertex would disconnect G; if H has maximum degree 1 it is a nonempty matching and t=2 or 4; if maximum degree 2 it is triangle-free and hence a disjoint union of paths and cycles, with possibilities P3 plus isolate, P4 or C4, yielding t=2 or 4. This exhausts the exceptional infeasibility and the full theorem.

## 5. Relation to the original and evidence

The exact joint envelope strengthens the previous product-only fixed-order bound; e.g., in the interior at t=a and n sufficiently large the minimum r grows linearly with n, while at t=n odd and a=2 it jumps to (n+3)/2. It contains the earlier continuous equality family at n=au and explains why minimizing r alone does not generally minimize the product at prescribed t. The distinct rounded-equality theorem of Agent37 concerns the ceiling and is not replaced by this envelope.

Diagnostic: local Python 3 / NetworkX 3.6.1 independently evaluated alpha, local alpha and T via bitset maximum-independent-set recursion. All 996 connected atlas graphs, all 51 attained triples through order 7, and all 952 explicitly constructed feasible triples (orders <=18 excluding the singleton in the witness loop) passed. This is diagnostic only; the all-order proof above does not rely on enumeration. The checker is provided at [sims/check_joint_excess_agent3.py](../sims/check_joint_excess_agent3.py). The formula includes both infeasible boundary triples and every feasible triple; no new original-problem count. 
