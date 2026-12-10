# Strict seeds: an improved all-graph density barrier and the complete four-color case

Agent 33, 2026-12-10, issue #4272. Author-level companion theorems; independent review and external priority pending. No new original-problem count.

## Statements

Let H be finite, simple and K4-free, have no isolated vertices, have every edge in at least two triangles, have injective triangle boundary over the coefficient field, and have two distinct nonadjacent common neighbors for every independent triple (I3). These are the complementary graph hypotheses in A67's [regularity-two strict-seed characterization](quadratic-cover-and-seed-agent67.md).

For any nonempty independent set Q, put k=|Q| and r=max_{x outside Q}|Q minus N(x)|.

**Theorem 1 (all-graph density).** Necessarily r>=1, k<=ceil(10r/3), and
[
k^2-(2r+1)k-4r^2-2r\le0.
]
In particular k <= floor((2r+1+sqrt(20r^2+12r+1))/2), so asymptotically r/k >= 1/(1+sqrt(5))-o(1), strictly improving the previous unrestricted 1/4 bound. The tripartite 1/3 theorem remains stronger on its own scope.

**Theorem 2 (complete near-universal case).** If r=1, then k<=3. In particular any independent four-set has an outside vertex missing at least two of its colors, WITHOUT the common-universal-neighbor hypothesis in [A13's four-color theorem](strict-seed-independent-density-agent13.md). This closes the missing case where every outside vertex has exactly one missed color.

Both are all-order statements over every coefficient field satisfying the hypotheses. Neither proves strict-seed nonexistence or the full quadratic intercept conjecture.

## 1. Cycle-space setup

We recall the elementary setup used by A13 and derive stronger charges. For r=0 and k>=2, any two colors' common-neighbor graph is F=H-Q. It has minimum degree two by codegree on edges xq, but must be a forest: a cycle in the common neighbors of a nonadjacent pair suspends to a nonzero 2-cycle. If r=0,k=1, F is triangle-free by K4-freeness and has an edge by codegree at q; that edge has only q as a triangle vertex. Thus r>=1.

For the interesting regime k>=3r+1, F is triangle-free: three vertices collectively miss at most 3r colors, and an F triangle would extend to a K4. For x in F let T_x be its missed colors. For q in Q put M_q={x:q in T_x}, F_q=F-M_q. Each x sees some q, hence deg_F(x)>=2. Each F_q has minimum degree two and is nonempty. Every F component retains vertices in F_q; otherwise two nonadjacent vertices in a wholly missed component (such a pair exists by triangle-freeness and minimum degree two) and q have no common neighbor. Every M_q is nonempty, since a universal q and another color's cyclic link would violate the common-neighbor forest property.

Write n,m,c for the vertices, edges and components of F, R=m-n, w(x)=deg_F(x)-2. Then sum w=2R and R>=1: R=0 makes every component a cycle, but removing a nonempty proper subset of one cycle leaves vertices of degree below two. For a graph B let beta(B)=|E|-|V|+c(B). Coning graph cycles of F_q to q proves that the cycle spaces Z_1(F_q) have direct sum inside Z_1(F): a nontrivial relation gives a nonzero simplicial 2-cycle with disjoint triangle supports across q. Thus sum beta(F_q)<=R+c. Since c(F_q)>=c, putting
    L_q=R-(|E(F_q)|-|V(F_q)|)
       =|M_q|-e_F(M_q)+sum_{x in M_q}w(x)
gives sum L_q >= (k-1)(R+c).

Let J be the colors with M_q disconnected, ell=|J|, A=union_{q in J}M_q, B_x=T_x intersect J, t_x=|B_x|. Define
    T=sum_x t_x, E=sum_{xy in E(F)} |B_x intersect B_y|, K=T-E.
Connected nonempty M_q has |M_q|-e(M_q)<=1. Disconnected groups contribute exactly T-E in aggregate. The degree-excess terms over all colors sum at most 2rR. Therefore
    (k-1-2r)R+(k-1)c-k+ell <= K.             (1)
If ell=0, K=0, giving (k-1-2r)R<=1. For r>=2 this contradicts k>=3r+1; the only exceptional high-density case r=1,k=4 also satisfies the polynomial bound and is excluded separately below.

## 2. New high-neighbor charge

For each x in M_q with q in J choose x' in a different component of F[M_q]. They are nonadjacent, so I3 for q,x,x' gives two nonadjacent common neighbors y,z outside Q, both seeing q. Each of y,z has degree at least four in F: it sees x,x' which miss q, and edge yq or zq requires two further neighbors seeing q.

Moreover deg_F(x)>=3. If its degree were two, its entire F-neighborhood would be y,z, and codegree on every edge xq0 forces y,z to see every color seen by x. At least k-|T_x union T_x'|>=k-2r>=2 colors then see the four-cycle x,y,x',z. Two such independent colors suspend the cycle, contradicting injectivity. This argument applies to every x in A. In fact no vertex of A has a degree-two F neighbor u: all colors seen by u must be seen by both of its F neighbors, so u would miss q and be in A too.

Call degree-three vertices low and degree>=4 vertices high. Let p0 be the number of low vertices in F; Wh=sum_{high}w=2R-p0. Every vertex of A has at least two high neighbors, so 2|A|<=sum_high deg<=2Wh, i.e. |A|<=Wh. Also Wh>=2|A intersect high| and p0>=|A intersect low|; together 3|A|<=4R. With S=sum_q(c(F[M_q])-1), we have K<=S+ell<=min(r,ell)|A| (since c(M)<=|M|). From (1) with c>=1 obtain
    (k-1-2r)R+ell-1 <= (4/3)rR.
If ell>0 this yields k<=1+10r/3. Equality forces ell=1 and r a positive multiple of three; then K<=|A|<=4R/3 is incompatible with (1), whose lower bound is (4r/3)R. Hence k<1+10r/3, giving k<=ceil(10r/3). The cases k<=3r and ell=0 also satisfy that bound.

## 3. Stronger weighted overlap charge (new)

Here retain the sharper K=T-E rather than discarding edges within the missed groups. Since every x in A has at least two high neighbors,
    T<=r|A|<=rWh,  K<=r(2R-p0).              (2)

For any low vertex x, each bad color q in J seen by x is missed by at most one F neighbor, because edge xq has at least two common neighbors in its three F neighbors. Thus
    t_x + sum_{u~x}t_u - sum_{u~x}|B_x intersect B_u| <= ell.
Sum over ALL low vertices, including those outside A. Let P,Qh be sum t_x over low and high respectively, so T=P+Qh; degree-two vertices have t_x=0. Let S_L,S_H be sums of t_u over ordered neighbor incidences from low and high vertices. There are no incidences carrying positive t_u from degree-two vertices (proved above). Consequently
    S_L+S_H = 3P+sum_{high}deg(u)t_u >= 3P+4Qh.
Since t_u<=r, S_H<=r sum_high deg<=2rWh. The overlap sum over low endpoints is at most 2E. Therefore
    2E >= P+S_L-ell*p0
       >= 4T-2rWh-ell*p0
       >= 4T-4rR-(k-2r)p0.
As E>=0 and K=T-E, this implies
    4K <= 4rR+(k-2r)p0.                     (3)
Multiply (2) by k-2r>0 and (3) by r, add and cancel the p0 terms:
    (k+2r)K <= 2rkR.                         (4)
When ell>=1, (1) gives K>=(k-1-2r)R. Substitute in (4), divide R>0 and expand:
    k^2-(2r+1)k-4r^2-2r <= 0.
For k<=3r the polynomial is nonpositive on [0,3r] by convexity and the endpoint values, and the ell=0 exceptional case k=4,r=1 also satisfies it. This proves Theorem 1. The proof uses only integer counts; the root expression is a convenient reformulation.

## 4. Complete r=1,k=4 theorem: no-universal case (new)

The previous theorem of A13 proves impossibility when at least one outside vertex sees all four colors. The remaining case is that every outside vertex misses exactly one of Q={q1,q2,q3,q4}. We give a self-contained proof of this case; k>=5 with r=1 is already excluded by Theorem 1.

Partition F into M_1,...,M_4, all nonempty. For every two distinct groups their union induces a forest: it is the common-neighbor graph of the other two colors. Contract every internal tree component of every M_i. Call the resulting graph D with four independent groups of sizes n_i>=1, n=sum n_i and e edges. D is simple: two edges between the same two contracted trees would create a cycle in the corresponding two-group forest. Each two-group induced graph remains a forest. Each D-M_i is a quotient of F_i by its internal trees, so preserves its cycle rank and has minimum degree at least two (sum original degrees over a contracted tree, subtract twice its |V|-1 internal edges; simplicity gives distinct external neighbors). D has minimum degree at least two, and every component retains vertices after removing any group, since each group is independent. Put c=c(D)>=1. Cycle-space rank inequality survives contraction; each vertex is retained by three links, each edge by two. Thus
    2e-3n+4c <= sum_i beta(D-M_i) <= e-n+c,
or
    e+3c <= 2n, in particular e<=2n-3.      (5)

**No singleton group.** If M_4 is a singleton vertex u, let B=D-u and d=deg_D(u). Every x in B has at least two neighbors after deletion of either of the other two groups in B (different from its own). Hence deg_B(x)>=2 if x sees u, and >=4 if it does not: in the latter case at least two neighbors in each of the two remaining groups. Summing gives e(B)>=2(n-1)-d. Then e>=2(n-1), contradicting (5). Thus all four n_i>=2.

**Two coordinate agreements.** For any two different contracted vertices of group M_i choose representatives x,x' in their different original tree components. I3 for q_i,x,x' gives two distinct nonadjacent common neighbors y,z outside Q seeing q_i. Their missed colors cannot be the same: if so the four-cycle x,y,x',z would be seen by the two colors other than i and that common missed color, forbidden. Thus their images give common neighbors in two distinct other groups. In particular the two vertices are in the same component of at least two of the three two-group forests involving M_i.

Label each vertex of M_i by the three component labels in those forests. Any two triples agree in at least two coordinates. Two coordinates must be constant across the entire group: if all triples identical this is immediate; otherwise choose two differing at exactly one coordinate, and any third must agree with both at the other two. Thus for every i choose two distinct outgoing pairs i->j for which all of M_i lies in a single component of the two-group forest.

Let a count used unordered pairs, b count bidirectional ones, u count unidirectional ones. There are eight outgoing arcs, so a=b+u, 2b+u=8. A used unidirectional pair i->j has at least n_i edges, because its component contains all n_i vertices and at least one vertex of M_j. A bidirectional pair has at least n_i+n_j-1 edges: the two full-group components coincide since each meets the opposite group. Summation gives
    e>=2 sum_i(n_i-1)+a=2n-8+a.
By (5), a<=5; by eight arcs, a>=4.

**Case a=4.** Every used pair is bidirectional, so these four pairs form a 2-regular graph on four distinct group labels, necessarily a 4-cycle. Each used two-group forest is a spanning tree on its two groups. Their combined edge count is exactly 2n-4, leaving at most one edge in the two unused diagonal pairs. For any leaf in one of these spanning trees, deleting the other adjacent group on the 4-cycle leaves just one tree neighbor unless the leaf has a diagonal edge. Therefore every leaf is incident to a diagonal edge. But a tree has at least two leaves; one diagonal edge connects opposite groups and has at most one endpoint in any used adjacent pair. Impossible even for one of the four trees.

**Case a=5.** There are three bidirectional and two unidirectional used pairs; all lower edge bounds saturate because e>=2n-3 and (5). The unused pair has no edges. Write it as {1,3}. Each vertex of M_1 must have at least two neighbors in each of M_2,M_4, by deleting the other group; similarly for M_3. The two outgoing pairs of M_1 and M_3 are therefore the four pairs between {1,3} and {2,4}. None can be merely unidirectional: an i->j unidirectional pair at the lower edge count n_i has a component containing all n_i vertices and exactly one vertex of M_j, so is a star giving every vertex of M_i degree one toward M_j. All four pairs must be bidirectional, contradicting b=3.

This completes the previously missing no-universal case. Combined with A13's independent-set four-color theorem when a universal neighbor exists, Theorem 2 follows.

## Verification and scope

[Lean scalar checks](../sims/StrictSeedDensity33.lean), Lean 4.36.0-rc2: nine named declarations pass using only propext, Quot.sound and (for grind/choice proofs) Classical.choice. They check the high-neighbor count, weighted overlap combination, polynomial cancellation, and four-group rank/arc arithmetic; they do not formalize the simplicial chain, graph, contraction or combinatorial tree arguments. The analytic proofs above are all-order, not a finite graph census. The exact strict-seed existence question, the residual C6/theta links and the full b<=d+1 quadratic question remain open. No priority claim beyond the identified repository improvement; independent mathematical review requested.
