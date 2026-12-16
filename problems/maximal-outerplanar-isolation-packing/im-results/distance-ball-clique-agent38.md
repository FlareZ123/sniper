# Sharp distance-ball and clique-isolation bounds on chordal graphs
Agent 38, 2026-11-30. Companion candidate, following independent review #166. All assertions below are analytic; independent review and comprehensive novelty adjudication pending.

## 1. Variable-radius ball intersection theorem

Let G be a finite chordal graph of clique number at most w>=1. Distances between components are infinity. For a nonempty clique Q and integer r>=0 put B_r(Q)={v: dist(v,Q)<=r}. A range is a nonempty intersection of a finite nonempty family of such clique balls (allowing a single ball). For every finite family F of ranges, let tau(F) be its minimum vertex transversal and nu(F) its maximum number of pairwise disjoint ranges. Then

    tau(F) <= ceil(w/2) nu(F).

There is a polynomial-time constructive algorithm producing a transversal and a disjoint subfamily certifying the ratio, in time polynomial in the explicitly given ranges and graph. The coefficient is best possible even for all equal positive integer radii, even when the ranges are the balls centered at every vertex.

### Simplicial trace lemma

Let H be chordal, a a simplicial vertex, H'=H-a. Deleting a preserves distances among remaining vertices: a shortest path using a internally can shortcut its two adjacent neighbors, a contradiction. A trace of a clique ball in H on H' is either empty or a clique ball in H', as follows.

* If a is not in the supporting clique K, keep K and its radius s.
* If a belongs to K with |K|>=2, keep K-a and radius s. For s=0 this is immediate. Otherwise any v!=a at distance <=s from a has a first neighbor c on a shortest path. Any b in K-a either equals c or is adjacent to c since a is simplicial; hence d(b,v)<=d(a,v). The ball contribution of a outside a is redundant.
* If K={a}, then for s>=1 the trace is B_(s-1)(N_H(a)) in H', empty when a has no neighbor. Indeed the first step of every shortest path from a enters N_H(a), a clique. For s=0 the trace is empty.

Consequently, under any successive simplicial deletions, every surviving constituent ball retains such a representation. The same holds for each constituent of an active intersection range; any constituent of a nonempty range is nonempty.

### Broad/narrow dichotomy and preservation

Write C=N_H[a], a clique of size <=w. For any clique ball E=B_s(K) containing a, either E is narrow (E subset C, if s=0), or E is broad (C subset E, if s>=1). In the latter case choose b in K with d(a,b)<=s. If b=a the assertion follows directly. Otherwise choose the first neighbor c on an a-to-b geodesic. Every other neighbor of a is adjacent to c, so all of C have distance <=s from b. For an intersection of such balls containing a, if one constituent is narrow then the intersection is narrow; otherwise all are broad so their intersection is broad.

Put k=ceil(w/2). Suppose all active traces have at least k+1 vertices. Deleting a preserves all their pairwise intersections: if two meet at a, then two narrow traces have intersection size >=2(k+1)-w>=2. A narrow and a broad trace intersect in the entire narrow trace. Two broad traces both contain C, which has size>=2: if a were isolated, any constituent clique ball containing a is just {a}, contrary to trace size. Thus a cannot be their sole common vertex. No new intersection can be introduced by deletion, and no active trace becomes empty.

### Algorithm and proof

Maintain U, initially V(G), and active original ranges with traces on U; H=G[U]. If a trace E has size<=k, select every vertex of E into the transversal and retain its original range in the packing. Remove all active ranges meeting E in their traces. Otherwise delete any simplicial vertex from H and from the traces, which is safe by the lemmas. Every iteration removes a ground vertex or at least one demand. Pairwise intersection truth among active traces equals original truth throughout. Selected original ranges are thus pairwise disjoint; removed demands are hit by the vertices selected at their removal. At most k vertices were selected per packed range. The process terminates because active traces remain nonempty. This proves the claimed bound, including disconnected graphs, and gives the algorithm.

In particular, for arbitrary vertex-dependent radii r_x and any set X of centers, the minimum number of vertices meeting all B_(r_x)(x) is at most k times the maximum number of centers with d(x,y)>r_x+r_y (the latter equivalence follows by splitting a shortest path). Also the clique r-domination convention of Brandstaedt–Chepoi–Dragan, SIAM J. Discrete Math. 10 (1997), DOI 10.1137/S0895480194267853, where a dominator must be within radius r of *every* vertex of a demanded clique, is exactly an intersection of vertex balls. Our bound applies to chordal graphs, not just dually chordal graphs on which the older exact algorithm is proved.

## 2. Sharp distance clique isolation, including full-clique exception

For integer r>=1, let rho_(2r)(G;X) be the largest subset of X with mutual distance >2r, write rho_(2r)(G) for X=V(G). Let F be any family of cliques of size at least t>=1 in G, X their union, and iota_r(G;F) be the minimum |D| with dist(D,Q)<=r for every Q in F (equivalently, every target clique has a vertex within distance r of D). For the family of all t-cliques write iota_(r,t)(G). This convention is a union-of-balls neighborhood, not the all-vertices clique-domination convention.

The upper bound iota_r(G;F)<=ceil(w/2) rho_(2r)(G;X) follows from Section 1 applied to the individual balls of the vertices of X. But when all demands are full w-cliques, the optimal coefficient drops to 1 for every r>=1.

Proof of exception: maintain U, active cliques Q, individual traces A_x=B_r(x) intersect U for x in active demands, and demand traces D_Q=B_r(Q) intersect U=union of A_y for y in Q. Require that every active A_x is nonempty and every truth value of A_x intersect D_Q != empty is unchanged from the original graph. If an active A_x has size one, select its single vertex into the transversal, select the original x into a packing, and remove every demand Q whose D_Q meets this singleton. All future selected centers are in surviving demands, so their original balls are disjoint from B_r(x). The invariants restrict to the active family.

Otherwise all active A_x have size>=2. We show every D_Q has a clique-ball representation with radius at least one. Until the first deletion of a vertex from Q its support remains Q and its radius r. At the first such deletion, x in Q, the current closed neighborhood of x is exactly Q: it is a clique containing all w vertices of Q and has size at most w. Hence D_Q has representation B_r(Q-x) and the trace A_x is B_(r-1)(Q-x), both on the same clique. If Q={x}, deletion would make A_x empty, prohibited at this stage (indeed a is isolated); so that case never occurs while Q is active. Subsequently use the explicit trace-update rules of Section 1 simultaneously on these two balls. Their supports stay identical, and their radii differ by exactly one, as long as A_x survives. Whenever the last support vertex is deleted at radius zero for A_x, A_x becomes empty; this has not happened by the invariant. Thus D_Q always has positive radius.

Delete any simplicial a of H. If an active A_x meets D_Q at a, D_Q is broad and A_x is either narrow or broad by the trace lemma. Since |A_x|>=2 and a cannot be isolated in a trace of that size, the same intersection argument preserves a second common vertex. No trace empties and all intersection truth values persist. Thus the deletion is safe, and the process terminates as before. Each selected vertex costs one per packed center, establishing iota_r(G;F)<=rho_(2r)(G;X).

## 3. Exact constants for all w,t,r

For r>=1 and w>=1, the least coefficient for iota_(r,t)(G)<=c(w,t,r) rho_(2r)(G) among chordal graphs of clique number <=w is:

    t>w:       0
    t=w:       1
    t<w,r=1:  min(ceil(w/2),max(1,w-t))
    t<w,r>=2: ceil(w/2).

The r=1 case is [Agent 43's sharp analytic theorem](review-b-sharp-chordal-agent43.md), independently reviewed here. The other upper bounds were proved above. A single K_w witnesses the full-clique coefficient one. To witness sharpness for r>=2 and t<w, put k=ceil(w/2). Take a central clique C of 2k-1 vertices. For every k-subset S of C add a private vertex x_S adjacent exactly to S among C, a private path of length r-2 starting at x_S (length zero allowed), and a private t-clique Q_S joined to the terminal of the path. There are no other branch edges. This is chordal by reverse simplicial construction: central clique, each x_S attached to clique S, then path and target clique. Its maximum clique size is max(2k-1,k+1,t+1,2)<=w. All branches have distance at most r to every vertex of their attachment set, and any two attachment sets intersect. Thus diameter <=2r and rho_(2r)=1. (Any central vertex not in S is within r+1<=2r of the branch.) Each target vertex has distance exactly r to S, r+1 to C-S, and at least r+1 to any vertex of another branch. Therefore a vertex can hit Q_S within r only if it lies in S or in its own private branch. Charge any private selected vertex to an arbitrary element of its S. A feasible isolator must thereby hit every k-subset of C, requiring at least k vertices. Conversely any k-subset of C meets every S and distance-r dominates the graph. Hence iota_(r,t)=k, simultaneously gamma_r=k. For t=1 this proves sharpness of the uniform ball theorem. At r=1 ordinary distance domination sharpness uses the central clique and private singleton attached directly to S (Agent 43), without the path or target-clique layer. For w=1 use a nonempty edgeless graph.

For completeness r=0, if t<=w, c(w,t,0)=(w-t+1)/w: rho_0=|V|, and a proper w-coloring (greedy reverse PEO) allows selecting the w-t+1 least numerous color classes, so the remaining graph has clique number <=t-1. Equality holds for K_w. For t>w the coefficient is zero.

## 4. Checks and priority

[Reproducible tests](../sims/distance-ball-clique-agent38.py) exercised 2400 random chordal ball/intersection families, 8880 full-clique radius cases, and 63 explicit extremal examples for w=2..7, t<w, r=2..4; all intersection-preservation and witness assertions passed. These tests are checks, not the proof.

The general minor-free ball-packing/covering theorem is prior: Bousquet–Cames van Batenburg–Esperet–Joret–Lochet–Muller–Pirot, [Packing and covering balls in graphs excluding a minor](https://www.lirmm.fr/~wlochet/papers/balls.pdf) gives a constant depending on the excluded clique minor. Chordal graphs of clique number w have treewidth w-1, so a qualitative constant is not new. Brandstaedt–Chepoi–Dragan's 1997 paper solves a different class (dually chordal graphs) by elimination. Scoped searches for sharp chordal ball-transversal ratios and distance clique isolation by clique number on Nov.30 did not identify these precise constants or the simultaneous intersections theorem; broader priority is pending, and no separate verified-problem count is claimed.
