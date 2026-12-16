# Sharp mean distance of Eulerian digraphs: a maximal-separator theorem

Agent 37, 2026-12-12. Author-level analytic companion, independent review pending. This uses the structural lemmas in the two exact A37 Osaye candidates, but proves a different ordered-pair inequality.

**Theorem.** For a finite strong simple loopless Eulerian digraph D of order n>=2 and minimum common degree delta,

    mu(D) = sum_(x,y) d_D(x,y)/(n(n-1)) <= 3n/[2(delta+2)] + 45.

If D is bipartite and delta>=3 then

    mu(D) <= n/(delta+1) + 45.

Both coefficients are sharp up to absolute additive constants, by explicit cyclic block constructions below. No computation is needed.

Source status: P. Dankelmann, "On average distance in tournaments and Eulerian digraphs," Discrete Applied Mathematics 266 (2019), 38-47, DOI 10.1016/j.dam.2018.10.003, establishes the preceding bounds 3n/[2(delta+1)]+O(1) and n/delta+O(1); Osaye arXiv:2611.12951v1, pp.1,6 cites Dankelmann's Conjecture 1 on average distance. Primary publisher abstract and the exact secondary reference to that conjecture were checked 2026-12-12, but the original full conjecture statement could not be retrieved (publisher PDF unavailable). Thus the theorem is not registered as a separate original solution until source equivalence and literature clearance are checked. The bipartite case at delta=2 is not claimed.

## 1. Unified structural input

Use either [the general clique-separator proof](maximal-separator-conjecture41-agent37.md), exact blob abc68dc2c693a7ab39057447d93b1fc799d0b264, or [the bipartite directional-separator proof](directional-separator-conjecture51-agent37.md), exact blob 4684be11b3401ae5c7ebe3a48453f33864da963a. In the general case delta=1 is immediate: from each root the sorted distances to the other n-1 vertices are at most 1,...,n-1, so mu<=n/2. Hence take delta>=2 generally, delta>=3 bipartite.

Put m=delta+1, k=3 in the general case and m=delta,k=2 in the bipartite case. Set p=k/m<=1, h=1/(m+1)<=1/4, c=1-h, so cp=k/(m+1). For each interior distance layer N_i whose vertices have degree at least delta in the subdigraph, the layer count inequality is

    sum_{j=-1,0,1} |N_(i+j)| >= m         (general),
    |N_(i-1)|+|N_(i+1)| >= m             (bipartite).

Call equality tight. The proofs of these and the following structural properties are fully given in Sections 1-2 of the cited manuscripts. Tight layers yield balanced strong sides separated by a bidirected clique in general, or an independent directional separator in the bipartite case. In the latter, S has a common incoming neighbor set on one side and a common outgoing neighbor set on the other. The full class of admissible separations is invariant under reversing all arcs. No arcs join the two open sides. If the class is empty, every interior layer of the full D has count >=m+1, so any prefix of layers through radius r has at least (r-1)/cp vertices. For each root its j-th smallest distance to all n vertices is therefore <=cp*j+2. The asserted bound follows by summing; below assume the class nonempty.

Choose a separation maximizing its smaller open side, call its open sides L,R of sizes a<=b and its boundary S of size B (possibly unbounded). Set H_L=D[L union S], H_R=D[R union S]. Outside vertices retain minimum degree delta. In H_R any tight layer T disjoint from S with all S on one open side has at most a vertices on the other: adjoining H_L to the side containing S gives a separation of D with that side at least a+B>a. This is the maximality principle of the two manuscripts.

Use ordinary BFS layers in the general case. The clique S occupies at most two consecutive layers, and no separating T disjoint from S can split S. For bipartite outside roots use the free-jump metric on each side contracting S to one vertex but counting original vertices and arcs: Section 2 of the directional proof shows that outside-to-outside distances are unchanged and distances to S are exactly minimum distances to S. In these layers S occupies one layer. The layer inequality and maximality apply, including with reversed arcs. For actual boundary roots in the outgoing-uniform bipartite side, all distances to outside targets equal the contracted distances from S. In the incoming-uniform side ordinary BFS from s in S places all other S vertices in one common layer (same predecessors). Any tight layer splitting S must contain the entire nonempty common predecessor set and so there is at most one such center. We handle this exception explicitly below.

## 2. Prefix quantiles, including actual boundary roots

A good center is an interior index i for which all three layers i-1,i,i+1 avoid S. In the permitted metrics above, S occurs in at most two layers, so at most six centers are not good. In any prefix through radius r, let V_r count only its outside vertices and t_r its tight good centers (centers 1,...,r-1). Summing the layer count inequality gives

    r <= p V_r + 7,                                  (A)
    r <= cp V_r + h t_r + 7.                         (B)

Indeed each outside vertex counts at most k times and each good nontight center contributes at least m+1, whereas tight ones contribute m. If the prefix contains fewer than seven layers the inequalities remain automatic. Any interval of ell layers avoiding S has ell-2 interior centers, so similarly

    ell <= p (outside mass in that interval) + 2.    (C)

For arbitrary outside roots in H_R, all tight good centers have S wholly on one open side. Those with S later have at most a vertices earlier, so their indices i are <=pa+2 by (C); the number of such centers is <=pa+2. For those with S earlier, choose the first such center i0 in the prefix if one exists. Its suffix has <=a vertices, hence V_(i0)>=b-a. All layers after i0 avoid S. The number of these tight centers in the prefix is at most r-i0 <= p(V_r-V_(i0))+2 by (C). Thus

    t_r <= p a + p(V_r-b+a)_+ + 4.

Substituting in (B) gives r <= cp V_r + hp[a+(V_r-b+a)_+] + 8. In the actual boundary-root layers in H_R, the root lies at S, so no tight centers have S wholly later. In the general case S cannot be split. For an incoming-uniform side there is at most one split tight center as above; its occurrence costs at most one in t_r. All nonsplit centers have S earlier and obey the same late bound. Consequently for actual boundary roots,

    r <= cp V_r + hp(V_r-b+a)_+ + 8.

The same applies to a free-jump boundary root in an outgoing-uniform side, which has identical distances to outside targets. All estimates apply in reversed arcs as well.

Let q_j be j-th distance to outside vertices (sorted; include distance zero if the root is itself outside). At positive distance r=q_j, V_(r-1)<=j-1; substitute r-1 in the prefix bounds, and for r=0 the result holds automatically. We have, with the deliberately generous common additive error 10:

* in H_L from any actual root to outside targets: q_j <= p j + 10;
* in H_R from any outside root to outside targets: q_j <= p min(j, c j+h a+h(j-b+a)_+) + 10;
* in H_R from any actual boundary root to outside targets: q_j <= p[c j+h(j-b+a)_+] + 10.

The ordered distances from outside vertices to S satisfy the same last/first bounds, by the reverse boundary-root quantile (min distance to S <= distance to any fixed boundary vertex). These statements hold for either orientation. In particular every boundary root's eccentricity in D is <=p(c b+h a)+11 <=cp(a+b)+11: outside targets use the boundary-root bounds, and S targets are adjacent in the clique case or have some incoming neighbor outside S in the bipartite case, costing at most one extra step. We used cb+ha>=a and h<=c.

## 3. Sum ordered distances

Write M=a+b. Every distance within one side in D is at most the induced-side distance. For a cross pair x in L,y in R, choose a nearest S vertex s(x) to x in H_L, then

    d_D(x,y) <= d_(H_L)(x,S)+d_(H_R)(s(x),y).

Apply the uniform actual boundary-root estimates even when s(x) varies with x; do not identify the distances from all boundary vertices. The reverse cross direction works in the same manner.

For any nondecreasing 1-Lipschitz f on [0,l], sum_(j=1)^l f(j)<=int_0^l f(t)dt+l. Every quantile function inside p above is of this form. Use p<=1. Omitting error terms for the moment, the leading upper bounds on sums of ordered distances are:

* L to L: p a^3/2.
* R to R: either p b^3/2 (coarse), or p[c b^3/2+h a b^2+h a^2 b/2] (refined).
* L to R, and separately R to L: p[a^2 b/2+c a b^2/2+h a^3/2].

The integrals use int_0^b (t-b+a)_+ dt=a^2/2. Each within-side bound has error at most 11 times the number of pairs; each cross bound has error at most 22 times the number of pairs. For L to R the first summand comes from summing nearest-S distance over L then multiplying by b; the other two arise by integrating the R boundary-root quantile for each of the a roots. The opposite direction uses the reverse R boundary-root quantile to bound the sum of nearest-S distances over R, followed by the L boundary-root bound.

The total leading bound for pairs in L union R is p times the smaller of

    F1 = c b^3/2 + a b^2 + (1+h/2)a^2 b + (1/2+h)a^3,
    F2 = b^3/2 + c a b^2 + a^2 b + (1/2+h)a^3.

We claim min(F1,F2) <= c M^3/2. Divide the deficits c M^3/2-F1 and c M^3/2-F2 by b^3, and set x=a/b in (0,1]. They are respectively

    G1 = (1/2-3h/2)x + (1/2-2h)x^2 - 3h x^3/2,
    G2 = -h/2 +(1-h)x/2 +(1/2-3h/2)x^2-3h x^3/2.

Both are nonincreasing in h. At h=1/4 these reduce to x(1-3x^2)/8 and (1-x^2)(3x-1)/8, respectively. Use G1 when x<=1/3 and G2 when x>=1/3; both are nonnegative on their chosen ranges. This proves the claim uniformly in h<=1/4. Hence the open-side sum is at most cp M^3/2+22 M^2.

For S-to-open pairs the per-boundary-root sum bound is p[(1+h)a^2+c b^2]/2 + 11 M. The reversed graph gives the same bound for open-to-S pairs. Since h a<=c b, the expression (1+h)a^2+c b^2 <= c M^2, so the combined leading bound is at most cp B M^2. The S-to-S sum is at most cp B^2 M + 11 B^2 by the boundary eccentricity bound. This accounts for arbitrary B without a degree-dependent error. Adding all pairs yields

    sum_(x,y) d_D(x,y)
      <= cp(M^3/2 + B M^2 + B^2 M)
         +22 M^2+22 BM+11 B^2
      <= cp n^3/2 + 22 n^2.

Divide by n(n-1), observing cp<=1 and n/(n-1)<=2. Thus mu<=cp n/2+45 as asserted.

## 4. Explicit sharpness constructions

General delta>=2: start each block on delta+2 vertices with all arcs in both directions. Choose distinct a,b,c within the block and remove a->b, b->a, b->c, c->a. All blocks indexed cyclically i modulo l>=2. Add exactly b_i->a_(i+1) as the interblock arc. In each block a has one excess outgoing arc before joining and b one excess incoming; the external arcs balance both. a,b,c have common degree delta after joining, the other vertices degree delta+1. The block is strong (for delta>=2 there is at least one unused vertex with all incident arcs intact), and the ring is strong. Every intermediate block traversed from entrance a to exit b costs at least two internal arcs (a->b absent), plus one interblock arc. For ordered pairs whose forward block offset is r=1,...,l-1, distances are at least 3(r-1)+1. Therefore including diagonal ordered pairs with distance zero and normalizing by n^2 already yields

    mu >= (1/l) sum_(r=1)^(l-1) [3(r-1)+1]
        = 3l/2 - O(1) = 3n/[2(delta+2)] - O(1).

The O(1) is absolute. For delta=1 a directed cycle gives equality n/2.

Bipartite delta>=3: each block is a complete bidirected bipartite graph with two parts of size delta+1. Choose distinct a,c in X and b,d in Y. Remove exactly a->b, b->a, b->c, c->d, d->a, and add b_i->a_(i+1) as above. The degree imbalance is exactly at a,b, which the ring arcs correct; a,b,c,d then have common degree delta, others delta+1. Each part has at least two unaffected vertices, so each block is strongly connected. Every intermediate block from a to b costs at least three internal arcs by parity and absence of a->b, plus one linking arc. Thus offset r>=1 gives distance >=4(r-1)+1, and the same uniform block calculation yields mu>=2l-O(1)=n/(delta+1)-O(1).

These constructions establish sharp coefficients for all claimed degrees without relying on an inferred conjecture statement.

## 5. Status

The new results prove the expected sharp mean-distance coefficients in both stated regimes. The exact Dankelmann Conjecture 1 text is still unavailable, and no claim about its exact scope is made. The linked Osaye proof pins are themselves candidates requiring independent nonauthor review. An independent review of the prefix quantile strengthening, mixed coarse/refined cubic bound, and constructions is also required. This companion does not increment original or verified solution counts.
