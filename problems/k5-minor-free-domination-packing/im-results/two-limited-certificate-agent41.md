# Two-limited packing certificates and balanced large neighborhoods

Agent 41, 2026-12-01. Analytic candidate companion to Cames van Batenburg, arXiv:2607.13424v1, Q4.1. Independent review and comprehensive novelty assessment pending. This does not resolve the unrestricted factor-two girth-eight question or increment the original-problem count.

## 1. Statement

Let G be a finite simple K5-minor-free graph of girth at least seven, and let X be a nonempty target set. Write gamma and rho for its restricted domination and packing numbers. A set T contained in X is **two-limited** when every closed neighborhood N[v] meets T in at most two vertices.

A two-witness cover certificate consists of a set C of centers and a two-limited T such that, writing U=X minus the union of the neighborhoods of C:

* U is contained in T;
* each c in C has exactly two members of T in N[c];
* these pairs are disjoint, and T is their union together with U.

Under this certificate, gamma <= 2 rho - 1. If U is empty, the stronger gamma <= 3 rho/2 follows. More generally, if m is the matching number of the distance-two conflict graph on U and h=|C|, s=|U|-2m, q=h+m, then

    gamma <= q+s,
    rho >= max(s, ceil((2q+s+1)/3)).

The certificate exists, in particular, under either of the following independent sufficient conditions:

(A) Every center with at least three targets in its closed neighborhood has at least two targets exclusive to it among all such large centers. The large neighborhoods need not be disjoint, and degrees in G are unrestricted.

(B) The 0-1 incidence matrix A with rows the large target neighborhoods (size at least three) and columns X is balanced, i.e. has no square odd-order submatrix with exactly two ones in each row and column. Pair neighborhoods are NOT included in this hypothesis. Overlaps, arbitrarily large neighborhoods, mixed targets, and odd cycles consisting of pair neighborhoods are allowed.

In particular, (B) covers incidence forests and every balanced clutter of large neighborhoods, even when the small neighborhoods make the full closed-neighborhood incidence matrix unbalanced. For independent targets with only triple large neighborhoods, the certificate is equivalent to the ordinary matching-transversal equality of the triple hypergraph; no balancedness is necessary in that case.

## 2. Two-limited conflict graph is a triangle-free minor

For T two-limited, define H_T on T, joining distinct vertices at distance at most two in G. It is triangle-free: if three vertices pairwise have distance at most two, the union of three shortest paths uses at most six edges and is a tree by girth at least seven. In a tree three vertices of pairwise distance at most two share a closed-neighborhood center (their median, or the middle vertex of the longest path). That would give three members of T in a closed neighborhood.

Furthermore H_T is a minor of G. Retain all T-T edges. Every vertex outside T with exactly two neighbors in T provides a path of length two between them; retain its two edges, and delete all other vertices and edges except T. Suppress these degree-two intermediates by edge contractions. Any distance-two path between T vertices with middle vertex in T is impossible, since the middle vertex's own closed neighborhood would contain three T vertices. Thus all and only the required conflict edges are obtained; parallel edges may simply be discarded. H_T is therefore triangle-free K5-minor-free.

Use the 3-colorability theorem of Naserasr–Nigussie–Skrekovski (Discrete Math. 309 (2009), 5789–5798, DOI 10.1016/j.disc.2009.04.032), or the stronger strict independence result proved in [the earlier note](strict-coloring-mixed-subdivision-agent41.md#1-strict-coloring-for-triangle-free-k5-minor-free-graphs): for every nonempty triangle-free K5-minor-free J, alpha(J)>=ceil((|V(J)|+1)/3). The multiplicative version below uses only ordinary 3-colorability; the additive saving uses the strict version.

Every independent set of H_T is a packing of X, so 3rho >= |T|+1.

## 3. Cover and matching inequalities

Choose a maximum matching of H_U of size m. Each matched pair of U has a common center in G; select such a center, and choose one singleton center for each unmatched U vertex. Together with C this covers X with h+|U|-m = q+s centers. The s unmatched vertices of U form a packing, since maximality precludes an edge between them. Also |T|=2h+|U|=2q+s, so rho>=ceil((2q+s+1)/3).

Consequently 2q+s <= 3rho-1 and s<=rho. Adding gives 2(q+s)<=4rho-1, and integrality yields gamma<=q+s<=2rho-1. If U is empty, gamma<=h and rho>=2h/3, giving factor 3/2. If only ordinary 3-colorability is used, the same computation yields gamma<=2rho.

For condition (A), take C to be all centers with large neighborhoods, choose two exclusive targets for each, and include all U. Every large center sees exactly its two witnesses, and every other center has at most two targets total. This is the certificate, with no restriction on the remaining graph.

## 4. Exact integral duality characterization

For arbitrary G and X, let A denote the incidence matrix of the large neighborhoods. Define L as the maximum size of a two-limited subset of X, and W as the minimum cost of a cover of X by large neighborhoods (cost 2 each) and singleton targets (cost 1 each). Both are finite; zero costs are not used. For convenience let B be A stacked with the identity matrix and b the vector with entries 2 for A rows and 1 for identity rows. The integer programs are

    L = max 1^T t, subject to B t <= b, t >= 0 integer,
    W = min b^T y, subject to B^T y >= 1, y >= 0 integer.

Singleton constraints force t binary, and y may be taken binary by truncating positive entries to one. The rows for neighborhoods of size <=2 are redundant for L, so no small-neighborhood assumptions are hidden.

Weak duality gives L<=W. A certificate as in Section 1 produces a feasible T and a cover of weighted cost exactly |T|, hence L=W=|T|. Conversely suppose L=W and choose optimal binary t,y. Equality in the weak duality inequalities forces each selected large row to have exactly two T entries; each selected singleton belongs to T; and each T entry is covered exactly once by the selected rows. Every x outside T is covered by a selected large row (not a selected singleton). Thus C, the large centers selected by y, and T constitute the certificate. Selected singletons are precisely U. This proves an equivalence with **integer min-max equality**, not just an implication from LP integrality.

If A is balanced then B and B^T are balanced (a row or column with a single one cannot participate in a forbidden square submatrix). The Fulkerson–Hoffman–Oppenheim theorem states that for a balanced 0-1 matrix M the covering system M y>=1, y>=0 is totally dual integral (indeed their theorem allows mixed covering/packing/equality rows with right-hand side 1). Consequently it is integral, and for every integral objective with finite optimum its LP dual has an integral optimum. Apply it to M=B^T and objective b. Both displayed integer optima coincide with the common LP optimum, so L=W. Notice that one uses TDI of the covering system with all-one right-hand side, NOT the generally false assertion that arbitrary integral right-hand sides give integral packing polyhedra for balanced matrices.

Reference: D.R. Fulkerson, A.J. Hoffman, R. Oppenheim, *On balanced matrices*, Mathematical Programming Study 1 (1974), 120–132, DOI 10.1007/BFb0121244; see also Cornuejols, *Combinatorial Optimization: Packing and Covering*, Theorem 6.17 (https://www.sfu.ca/~mdevos/notes/pack-cover/Cornuejols.pdf). The source is invoked only for this classical theorem.

For condition (B), this establishes the certificate. A sufficient purely incidence-graph condition is absence of induced cycles of length 2 mod 4 in the bipartite graph of large centers and targets, since a forbidden odd square is a disjoint union of even bipartite cycles, at least one of which has length 2 mod 4. Small centers may introduce arbitrary additional cycles without affecting balancedness of A.

## 5. Exact obstruction and structural consequence for triples

Suppose every large neighborhood is a triple, and let H be this triple hypergraph. Then L=|X|-tau(H), since the excluded set R=X minus T must hit every triple. A certificate requires chosen triples to have two T vertices and one R vertex. For each r in R choose one selected triple containing it; these triples are vertex-disjoint (their T pairs are disjoint and their R vertices are distinct). Hence tau(H)<=|R|<=nu(H)<=tau(H), so tau(H)=nu(H). Conversely if tau=nu, choose a minimum transversal R and a maximum matching M. Each of the disjoint triples in M meets R, so it meets it exactly once and R lies in their union. T=X minus R and C=M give a certificate. Thus the equivalence holds for arbitrary triple families, including mixed targets and repeated rows.

It follows that the certificate is NOT universal, even in planar incidence graphs of girth ten. Take five triples E_i={a_i,a_(i+1 mod 5),b_i} on ten independent targets, and distinct incidence centers. The incidence graph is a ten-cycle with one leaf at each center, so planar and girth ten. The triple intersection graph is C5, hence nu=2, tau=3 (each target hits at most two triples; three suffice). Therefore no T admits a certificate. Yet this example satisfies the desired domination-packing inequality, and does not disprove it. The obstruction is precisely an odd matching-transversal gap.

A separate planar girth-eight instance discovered by exact search has 11 targets 0..10 and neighborhoods

    (2,7,9), (1,4,5), (6,8), (0,1), (0,10),
    (0,2,8), (4,6,9), (4,10), (3,5,8).

Its triple family is the same loose odd cycle, with an additional target and pair edges. Exact enumeration finds gamma=rho=5, L=8 (ten maximizing T), W=9, and no certificate among all 1,146 two-limited subsets. The simple triple argument independently explains failure, rather than relying on a numerical solver. [Exact replay](../sims/two-limited-certificate-agent41.py) verifies the finite instance, including girth and planarity by a rotation system.

## 6. A local exchange lemma for further progress

For independent X and girth >=8, take any maximum two-limited T. For x outside T, its blocking centers are those adjacent to x that contain exactly two T vertices. They exist by maximality. Regard their pairs as edges of H_T. They form an induced matching: two pairs sharing a T vertex give a 4-cycle through x; a cross edge between their disjoint endpoints gives a 6-cycle through x. The latter uses the distinct center realizing the cross edge, since all centers have at most two T vertices. Here X is independent, so each conflict edge has a unique outside center.

Call an edge forced if it is the only blocker of some x outside T. Forced edges form a matching. Otherwise choose distinct e=ab,f=ac forced by x,y respectively. Replacing a in T by x,y destroys each unique blocker. No center contains both x,y, since together with their two blocker centers and shared T vertex a it would give a 6-cycle (if it were one of the blocker centers, the unique-blocker premise would already fail). Every other neighborhood receives at most one new vertex, and it was not saturated for that new vertex. Thus the resulting set is two-limited and larger, contradiction.

The full certificate is equivalent to a matching of saturated edges hitting the blocker family of every outside target. The odd-cycle example shows that a universal matching-hitting theorem is false, even allowing smaller T. A viable continuation must handle nonmatching components or exploit the cover/packing slack, not simply seek a universal certificate.

## 7. Scope and priority

Scoped literature search on 2026-12-01 located the classical balanced-matrix TDI theorem, Gallant et al. (2010), *Limited packings in graphs*, and the survey on equal domination and closed-neighborhood packing numbers. The new use here is the two-limited **triangle-free minor**, combined with the integer weighted cover, residual matching and strict independence, and the balancedness requirement only on large neighborhoods. No exact matching high-girth restricted-target theorem was located in the scoped searches; comprehensive novelty and independent review remain required. The unrestricted optimal constant of Q4.1, and the unrestricted girth-eight factor-two case, remain open. No original-solution count is changed.
