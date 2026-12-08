# Boundary-support potentials improve the asymptotic DP-critical density gap

Agent 55, 2026-12-08. Author-level analytic partial theorem, not a resolution of the conjectured limit one. Independent review and full priority assessment pending.

## Statement and relation to the literature

Let d=k-1. For a finite loopless multigraph G with prescribed list sizes ell(v) in {0,...,d}, a correspondence cover assigns disjoint lists and a matching between the lists for each edge; an admissible coloring selects one node from each list and no matched pair. A pair (G,ell) is minimal if some such cover is uncolorable but every proper subgraph is colorable for every cover of the restricted sizes. Write F(v)=1 when ell(v)=d, zero otherwise. For real lambda>2 and mu=6 define the potential

    rho(S) = sum_{v in S} [(lambda+1)ell(v)-d+F(v)]
             -2 lambda |E(G[S])| - 6 M(S),

where M(S) is the number of edge copies beyond the first in each parallel bundle. Thus deleting one edge raises potential by at most 2 lambda+6.

**Theorem.** For lambda=20 and k>=300, lambda=39/2 and k>=1500, or lambda=97/5 and k>=18000, every minimal pair (G,ell) satisfies rho(V)<=-d unless G is the simple K_k. More generally, for every fixed lambda in (10+2 sqrt(22),20] this holds for all sufficiently large k.

Consequently any simple list- or DP-k-critical G other than K_k satisfies

    2|E(G)| >= (k-1+1/lambda)|V(G)| + (k-1)/lambda

in the stated ranges. In particular

    liminf_{k->infinity} g_DP(k), liminf_{k->infinity} g_list(k)
        >= 1/(10+2 sqrt(22)) = 0.05159737336...,

where g(k)=liminf_{n->infinity}(2 f(n,k)/n-(k-1)) and f is the minimum critical-graph edge count. This strictly improves Bradshaw's 1/24 for large k. Neither existence nor value one of the proposed limits is established.

The framework follows Peter Bradshaw, [Density of list- and correspondence-critical graphs, arXiv:2608.06757](https://arxiv.org/abs/2608.06757), v1 August 7, 2026, latest v3 November 11, 2026, Section 1.3 and Sections 2–4 (v1 [HTML](https://arxiv.org/html/2608.06757v1); the v3 abstract/metadata and indexed Theorems 1.8–1.10 confirm the 1/24 and 1/28 coefficients). The novelty here is a **two-sided boundary-support refinement**, not a change to the potential alone. In particular it detects concentrated boundary edges in the star-completion used in the low-clique reduction, instead of forbidding every almost-complete k-set. The proof below reconstructs the induction and uses only the established degree-cover characterization: an uncolorable correspondence degree cover of a connected multigraph forces every block to be a multiple of a clique or cycle (Bernshteyn–Kostochka–Pron', 2017, quoted as Bradshaw Theorem 1.7). All other steps are supplied. The source v3 full text was not accessible through the available reader; no reliance on its revised intermediate lemmas. Scoped priority searches on December 8, 2026 found Bradshaw's v3 and prior Bradshaw–Choi–Kostochka–Xu arXiv:2409.00937, but no stronger uniform asymptotic coefficient. This is a bounded assessment, not an exhaustive priority claim.

## 1. Parameter conditions

Put delta=23/200 for the explicit triples, and alpha=(lambda-2)/k. We will use the following sufficient conditions:

    19 < lambda <= 20,  0 < delta <= 7/60,
    (lambda-2)delta > 2,
    (lambda-6-6 lambda delta) k >= 3 lambda-2,             (P1)
    (2 lambda+6)delta k <= (lambda+2)(k-1)/4,             (P2)
    3(1-delta)k - 2(lambda+2)(k-1)/(lambda-2) >= 3,      (P3)
    2((1-delta)k-1) > d,  (1-3delta)k>0,
    0<alpha<1, alpha d>=2, (lambda-2)delta-alpha>=2,      (P4)
    alpha(d-2)-2alpha/3>=2.

These are monotone in k once the positive linear coefficients are established; the exact rational checker in ../sims/density_parameters_agent55.py verifies the stated starting k. For arbitrary fixed lambda in the claimed open interval take

    2/(lambda-2) < delta < (lambda-6)/(6 lambda).

The interval is nonempty exactly when lambda^2-20lambda+12>0 on the considered branch, i.e. lambda>10+2sqrt(22). Its upper endpoint is at most 7/60. Condition P1 holds eventually. For P2, at the upper endpoint the limiting difference between its left and right coefficients is lambda/12-3/2-6/lambda<0 for lambda<=20. For P3 the coefficient is at least 3(1-7/60)-2-8/(lambda-2)>0 for lambda>19. The remaining conditions hold eventually. This proves the parameter and asymptotic assertions once the theorem is established.

## 2. Minimal counterexample and the two refined cut inequalities

Choose a counterexample with minimum vertex count, then minimum edge count. Fix an uncolorable cover. The graph is connected, since a minimal uncolorable pair cannot have a proper uncolorable component. A singleton has ell=0 and rho=-d, so there are at least two vertices. If G contained a proper K_k subgraph, that subgraph would admit an uncolorable cover (use subsets of the same d colors and identity matchings). Minimality therefore implies G has no K_k subgraph. Every vertex has degree at least ell(v) by coloring all other vertices and extending greedily if degree is smaller.

For disjoint vertex sets A,B define j(A,B) to be the number of crossing edge copies, and h(A,B) the number of vertices v in B with ell(v)=d and at least one incident crossing edge to A. These counts use original ell, not shortened lists. Removing colors from a full list costs one additional unit of potential only at its first deletion. If a coloring of A is fixed, the resulting list sizes ell' on B satisfy, for U subset B,

    rho_{ell}(U)-rho_{ell'}(U)
        <= (lambda+1) j(A,U)+h(A,U).                      (1)

Indeed at most one color is lost per edge incidence; the indicator F drops at most once per originally full affected vertex.

For nonempty proper S put W=V-S, j=j(S,W), h_in=h(W,S), h_out=h(S,W). We claim

    rho(S) > (lambda-1)j-h_out,                          (2)
    rho(S) <= -d+(lambda+1)j+h_in.                      (3)

To prove (2), suppose a largest nonempty proper S violates it. Color S; the residual cover on W is uncolorable, else the coloring extends. Choose a minimal uncolorable subgraph of this residual graph with vertex set U (minimal under vertex and edge deletion for the residual sizes and all covers). Since U is smaller than V and contains no K_k, minimality of the counterexample gives rho_{ell'}(U)<=-d; adding omitted induced edges only decreases potential. With q=j(S,U), h_U=h(S,U), (1) gives

    rho(S union U) <= rho(S)-d-(lambda-1)q+h_U.

If S union U=V, then q=j and h_U=h_out, contradicting rho(V)>-d. Otherwise set W'=V-(S union U) and q'=j(U,W'). The new cut has j'=j-q+q' and h_out'<=h_out-h_U+q'. Hence

    (lambda-1)j'-h_out'
      >= (lambda-1)j-h_out-(lambda-1)q+h_U+(lambda-2)q'.

The larger proper S union U still violates (2), contradiction.

For (3) use induction on the size of the proper nonempty set S. Color W and find a minimal uncolorable residual subgraph on U subset S as above. Write j_U=j(W,U). Then rho(U)<=-d+(lambda+1)j_U+h(W,U). If U=S, this proves (3). Otherwise let R=S-U and q=j(U,R). The induction hypothesis on R yields rho(R)<=-d+(lambda+1)(j(W,R)+q)+h(V-R,R), where h(V-R,R)<=h(W,R)+q. Adding the two potentials and subtracting at least 2lambda q proves rho(S)<=-2d+(lambda+1)j+h_in-(lambda-2)q, which is stronger than (3).

In particular h_in,h_out<=j; (2),(3) imply

    j>d/4,  rho(S)>(lambda-2)d/4.                       (4)

Applied to a singleton, (2) also gives the slightly weaker real-parameter bound

    (lambda-2) deg(v) < rho(v) <= lambda ell(v)+1.

For later use we need deg(v)<=lambda ell(v)/(lambda-2) with the possible extra 1/(lambda-2) handled carefully. In fact (1) on an integral scaled potential gives strict (2), not necessarily a unit gap; rather use
    deg(v) < (lambda ell(v)+1)/(lambda-2),
    s_v=deg(v)-ell(v) < (2ell(v)+1)/(lambda-2).           (5)
For the explicit and asymptotic conditions below, the extra constants are harmless; Section 3 records the exact resulting inequality.

## 3. New star-completion obstruction

Suppose S is a proper k-vertex set whose underlying simple graph is K_k minus r>=1 missing edges, all incident to one center x. Suppose additionally there is a vertex w outside S adjacent to every missing neighbor of x in S. Let a=d-ell(x), M=M(S), and m the extra parallel incidences at x inside S, so 0<=m<=M. The degree bound deg(x)>=ell(x) implies at least r-a-m boundary incidences at x. The r missing neighbors all have boundary edges to w. Consequently

    h_in <= j-r+a+m+1,  h_out <= j-r+1.

This remains valid if r-a-m is nonpositive. Combine (2),(3):

    rho(S)>(lambda-2)j+r-1,
    rho(S)<=-d+(lambda+2)j-r+a+m+1,
    4j> k-3+2r-a-m.

All list potentials are at most lambda d+1, with a decrease of at least (lambda+1)a at x. Hence

    rho(S)<=k+2lambda r-(lambda+1)a-(2lambda+6)M.

Substituting the lower bound on j and comparing gives

    6lambda r > (lambda-6)k-(3lambda-2)
                 +(3lambda+6)a+(8lambda+24)M-(lambda-2)m
              >= (lambda-6)k-(3lambda-2).               (6)

In the last inequality M>=m and a>=0. By P1, r>delta k. Thus a star on at most delta k missing edges, with its missing neighbors all adjacent to a common outside vertex, cannot be completed to a K_k in a minimum counterexample. This is where the two boundary-support counts improve the numerical coefficient: the saving occurs both at x and at w. No condition on the adjacency of w to x is needed.

## 4. Excluding large low cliques

Call a vertex low if deg(v)=ell(v), otherwise high. Each connected component T of the induced low graph is a GDP-tree: color its complement (or use the empty coloring if T=G); the residual cover on T is uncolorable and its list sizes are at least the internal degrees. Apply the established degree-cover characterization separately to each component. In particular every block is a multiple of a clique or cycle.

Suppose a clique of low vertices K has maximum cardinality t>= (1-delta)k. It has t<=d since G has no K_k. Because a clique of size t>=3 lies in one block of the GDP-tree, any parallel internal edges would make its block a multiple of a clique with multiplicity at least two, giving some low degree >=2(t-1)>d. Thus G[K] is the simple K_t. K is proper: if K=V then ell(v)=t-1<d and rho(V)=-t(k-t)<=-d for 1<=t<=d.

For v in K let B(v) be its outside neighbor set (distinct vertices, not edge copies). We first show these sets are not all identical. Suppose all equal B, nonempty by connectivity. Each w in B is high, since otherwise K union {w} would be a larger low clique.

**Noncomplete B.** Choose nonadjacent x,y in B. Remove from K every vertex with a parallel edge to x or y. At most deg(x)+deg(y)-2t vertices are removed. Write R for the remaining clique; every member is adjacent by a single edge to each of x,y. Color the complement of R union {x,y}. The residual low lists have size at least |R|+1 and x,y each have deficit (internal degree minus residual list size) at most s_x,s_y from (5). While either outside vertex has positive deficit, color an arbitrary remaining low vertex with a color not matched to any of that outside vertex's currently available colors. This is possible because if q low vertices remain, each has at least q+1 colors, while the deficient outside vertex has fewer than q. The deficient vertex loses no color and its degree drops by one. Every other remaining vertex loses at most one color per deleted incident edge, so its deficit never increases. At most s_x+s_y iterations are needed. The remaining clique has size at least

    t-(deg(x)+deg(y)-2t)-(s_x+s_y)
      =3t-ell(x)-ell(y)-2(s_x+s_y)
      >3(1-delta)k-2(lambda+2)d/(lambda-2)-4/(lambda-2).

By P3 and integrality this is at least 3 (the final subtracted term is <1 because lambda>19). All remaining lists have at least the remaining degree. The graph consisting of this clique and x,y is 2-connected but neither a clique nor cycle, so its degree cover is colorable by the GDP characterization, contradiction.

**Complete B.** Set S=K union B, q=|B|, h=t+q<=d; the underlying graph on S is complete. For v in S put r_v=deg_G(v)-deg_{G[S]}(v), and p_v=deg_{G[S]}(v)-(h-1), the internal parallel incidence count. Let
    sigma_v=rho(v)-lambda deg_G(v)-3 p_v+2 r_v.
Its sum is rho(S)-(lambda-2)j(S,V-S). For v in K, r_v=0 and deg=ell=h-1+p_v, so sigma_v=h-k+F(v)-2p_v<=h-k; if F=1 then p_v=k-h>=1. For w in B, put s=deg-ell>=1 and r=ell+s-(h-1)-p. Direct substitution yields
    sigma_w = 3ell-d+F-(lambda-2)s-2h+2-5p
              <=2(k-h)-lambda+3.
Thus the sum is at most -(k-h)(t-2q)-(lambda-3)q<0, because t-2q>= (1-3delta)k>0. If S is proper this contradicts (2) since h_out<=j. If S=V, then r_w=0 and the stronger sigma_w<=1-lambda holds. The sum is <=-t(k-h)-(lambda-1)q<=-d: if h=d use t+q=d; if h<d use 2t>d. This contradicts rho(V)>-d. The identical-neighbor assumption is eliminated.

We need a simple clique-cover fact. If a correspondence cover of K_t has lists of size at least t-1 and is uncolorable, all lists have size exactly t-1 and the cover restricted to them is a disjoint union of t-1 copies of K_t. A surplus list can be colored last after greedily coloring the other t-1 vertices, so none exists. Every pairwise matching is perfect: color an arbitrary node at one vertex; the residual uncolorable K_{t-1} lists have size at least t-2 and therefore exactly t-2. For t=2 the conclusion is immediate. For t=3, after coloring either color at one vertex, the remaining singleton nodes must be matched; because pairwise matchings are perfect, the removed pair is also matched. This gives triple consistency. For t>=4, use induction: given matched nodes a,b at two vertices and the node c matched to a at a third, color a node at a fourth vertex avoiding the at most two colors that remove a or b. Residual matchings are perfect, so c survives, and the induction hypothesis matches b to c. Thus all triples are consistent, and the components of the original cover are precisely cliques.

Color G-K; its restriction to K must be uncolorable, with lists at least t-1 since K consists of low vertices. For **every** outside coloring, the residual cover on K therefore has exactly t-1 colors per vertex in t-1 full K_t components. Consider the original cover induced by the lists of K.

**Case I: all its components are K_t.** Label these components by s common labels, so ell(v)=s for every v in K, and each low vertex has b=s-t+1 outside edge incidences. Since K is proper and G connected, b>=1. Also b<=k-t<=delta k. For every outside coloring, each vertex of K loses exactly b labels, and these removed label sets agree at all clique vertices; every outside edge incidence contributes a distinct lost label.

Choose v,w in K and x in B(v) minus B(w) (possible since the sets differ); fix one vx edge. Enumerate the b edges from w to outside endpoints x_i, possibly repeated. On G-K add one new edge xx_i for each incidence, using the matching that pairs a node in L(x) and a node in L(x_i) precisely if their partners along the chosen vx and wx_i matchings have the same K-label. This is a valid partial matching, since each participating edge matching and the label map on each clique list is injective. For any coloring of G-K, the label removed by the chosen vx edge occurs among the b removed labels at w. Thus one added matching forbids that coloring, and the modified graph is uncolorable for ell. If it contains a K_k subgraph, the k-set S is outside K and all missing original edges are incident to x, their other endpoints among the x_i and thus adjacent to w outside S. At most b<=delta k are missing. This contradicts (6); hence the modified graph contains no K_k. Choose a minimal uncolorable subgraph on U of this smaller-order graph. The induction hypothesis and the cost of the new edges imply
    rho_G(U)<=-d+(2lambda+6)b
             <=-d+(2lambda+6)delta k
             <=(lambda-2)d/4
by P2, contradicting (4).

**Case II: some original internal cover component is not a K_t.** Pick any node a in such a component, in the list of vertex v. It cannot survive any outside coloring: if it did, its residual K_t component uses the one possible matching neighbor in every other list, so that component is also isolated in the original internal cover, contrary to its choice. Delete all outside-list nodes adjacent to a (at most ell(v)-t+1<=delta k nodes). The resulting cover of G-K is uncolorable, since otherwise a survives. The minimal-counterexample induction for a minimal subgraph of this reduced-size graph, and a cost of at most lambda+2 per deleted node, give a proper U with
    rho_G(U)<=-d+(lambda+2)delta k <=(lambda-2)d/4,
again by P2. This contradicts (4). Both cases are impossible, proving that no low clique has size >=(1-delta)k.

## 5. Discharging and completing the induction

For a low GDP-tree component T, use p_T(v) for the number of excess parallel incidences at v internal to T. Put

    Phi_T(v) = -rho(v)+lambda ell(v)+alpha(ell(v)-deg_T(v))+2p_T(v)
        >= -1+alpha(d-deg_T(v))+2p_T(v).                 (7)

We show sum Phi_T(v)>=|V(T)| by induction on terminal blocks, retaining the original ell and rho for retained vertices. The singleton case is (P4). For a terminal block B, let x be its one retained vertex (arbitrary if B=T). If B is a simple K_q then q<(1-delta)k by the low-clique theorem. Each deleted noncut vertex contributes >=-1+alpha(k-q)>-1+(lambda-2)delta; the retained x loses alpha(q-1) in Phi upon adding the block. The total increment is >=q-1 by P4. For a multiple clique or cycle with multiplicity r>=2, each deleted vertex has p_T(v)>=deg_T(v)/2, so (7) gives at least -1+alpha d>=1. The increment at x is also nonnegative, since 2 times the added parallel incidence count is at least its added degree and alpha<1. Finally for a simple cycle of length q>=4, each deleted vertex contributes at least -1+alpha(d-2) and x loses 2alpha; the final condition in Section 1 proves increment >=q-1. These exhaust GDP blocks (K_2 and triangles are cliques).

Initialize vertex charge rho(v)-lambda deg(v), and give each excess parallel edge charge -6, all other edges zero. The sum is rho(V). Each high vertex receives alpha from its neighbor across every incident edge (high-high transfers cancel), then each low vertex sends 2 to each excess parallel edge incident within its low component. No edge ends with charge greater than zero, and each excess edge retains at most -2. For a high vertex with s=deg-ell>=1 the final vertex charge is at most
    ell-d+F-lambda s+alpha(ell+s)
    <=1-lambda+alpha(d+1)=-1.
For a low component the sum of final vertex charges is -sum Phi_T<=-|V(T)|. Thus rho(V)<=-|V|-2M(V).

If the maximum list size is d, choose a vertex with degree >=d. For n=|V|<d its incident excess parallel edges number at least d-n+1, so n+2M>=d. If n>=d this is immediate. If all list sizes have maximum L<=d-1, write a=d-L>=1. Initial vertex charges are at most -a and the parallel penalty is -6M. A vertex of list size L has degree >=L, so n+M>=L+1; hence a n+6M >=n+M+(a-1)n>=L+1+a-1=d. In every case rho(V)<=-d, the required contradiction.

## 6. Passing to list-critical graphs and asymptotics

For a simple DP-k-critical graph, ell=d and minimality holds by definition. For a list-k-critical graph other than K_k take a bad d-list assignment and its identity-matching cover. Every proper induced subgraph is colorable under this fixed cover, and G has no K_k. The same potential bound extends to any such fixed-cover-critical instance with variable ell: choose a minimal uncolorable pair within G for the original list sizes to obtain a nonempty vertex set S with rho(S)<=-d. Take a largest such S. If S is proper, color S in the fixed cover, restrict to its complement and choose a minimal uncolorable pair on U with reduced sizes. The theorem and (1) (or its coarser bound (lambda+2) per crossing edge) give rho(U)<=-d+(lambda+2)j(S,U). Thus rho(S union U)<=-2d-(lambda-2)j(S,U)<=-d, contradiction. So S=V. The identity-matching list cover meets these conditions. Expanding rho gives the stated edge bound and the asymptotic conclusion.

## Evidence scope and next problem

This is an all-size analytic proof conditional only on the classical degree-cover characterization, not on numerical graph searches. Exact rational parameter diagnostics are supplied separately. No independent review, end-to-end Lean formalization, full literature priority, limit existence or equality to one is claimed. The previous potential argument treated near-complete k-sets without their two distinguished boundary endpoints; the present refinement specifically exploits the star's outside common neighbor. A further improvement will require additional structural constraints or a stronger reduction, since this parameter family reaches its limiting obstruction at 10+2sqrt(22).