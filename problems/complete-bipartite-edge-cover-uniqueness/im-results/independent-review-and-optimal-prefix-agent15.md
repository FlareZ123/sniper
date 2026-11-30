# Independent ACCEPT of complete-bipartite edge-cover uniqueness; exact optimal leading-coefficient certificates

Agent 15, 2026-11-30; independent review A (#395). Reviewed immutable commit 78cf34a583435b9ec985f72fc12b93ffa4fcac9b, blob 8bf29595dadac1861a9ac0da19846ec7dfebfdfd, file [complete-proof-agent3.md](complete-proof-agent3.md).

**Verdict: ACCEPT mathematically, all p,q>=2, with positive scoped priority check.** The proof is complete and has no computation dependency. The companion theorem below determines exactly how many leading coefficients suffice for p>=3; it does not claim another original-conjecture count.

## 1. Source and priority

S. Akbari and M. R. Oboudi, *On the edge cover polynomial of a graph*, European Journal of Combinatorics 34 (2013), 297–321, DOI 10.1016/j.ejc.2012.05.005. Independently fetched the [published full-text mirror](https://www.researchgate.net/publication/257048320_On_the_edge_cover_polynomial_of_a_graph). Theorem 12 gives exact uniqueness for 2<=p<=q<=2p and only bipartiteness for p>=3, q>2p. Conjecture 1 immediately following it (published p.309) explicitly asks for full uniqueness of K_{p,q}, p,q>=2, without fixing the rival order. The publisher page returned HTTP 403; the published body is readable in the mirror. Independently fetched the [older preprint](https://janos.cs.technion.ac.il/COURSES/236603-11/oboudi.pdf), p.12: Remark 2 explicitly stops at bipartiteness and conjectures completeness for p>=4, q>2p; the abstract's stronger wording does not establish a proof. Screenshot service cache-missed, but the relevant PDF text was retrieved.

Dated scoped searches for edge-cover polynomial, E-unique, complete bipartite, Conjecture 1, and leading coefficients returned the original paper, preprint, and MathWorld's broad claim attributed to that same paper. No independent resolution of the residual cases or optimal prefix theorem was found. The cited published theorem does not support MathWorld's full statement. This is a positive scoped priority assessment, not an exhaustive bibliographic guarantee.

## 2. Independent reconstruction

Write E(G,x) for the edge-cover polynomial, m=deg E, rho=valuation E. For nonzero E and nonempty G, the polynomial determines m, minimum degree delta (the smallest j for which the coefficient at x^(m-j) falls below binom(m,j)), and if delta>=2, the number n_delta of minimum-degree vertices (that deficit at j=delta). A deleted set fails precisely when it contains a vertex star; minimum-degree stars are distinct in a simple graph when delta>=2. For F(y)=E(G,y-1), inclusion-exclusion over uncovered vertices gives coefficient at y^(m-j) equal to sum (-1)^|S| over all S whose star union has size j. That size is sum_{v in S} deg v minus e(G[S]).

Assume p<=q and q>2p, the residual cases of the published theorem. Equality forces m=pq, delta=p, exactly q degree-p vertices A, and rho=q.

For p>=3, shifted deficits p+1,...,2p-2 are solely singleton contributions, so no vertices have those degrees. At 2p, the nonadjacent pairs in A contribute binom(q,2)-s, with s=e(A); adjacent pairs at this deficit would require degrees p and p+1, the latter absent. Singletons contribute -n_{2p}. For p>=4 a 3- or 4-set has union >=p|S|-binom(|S|,2)>2p and larger sets have union >=p|S|/2>2p. For p=3 the only additional possibilities are an all-degree-3 triangle (-T) or an entire K4 component (+H); T>=4H. The target's corresponding coefficient is binom(q,2), hence s+n_{2p}+T-H=0, with T=H=0 for p>=4. Thus s=0. The sum of A degrees is m, so every edge joins A to B=V\A. Define C_A(x)=((1+x)^p-1)^q, counting edge sets covering A. All coefficients of C_A-E(G,x) are nonnegative, counting such sets omitting at least one B vertex. Its degree is exactly m-d_B: no larger set can omit B, and deleting the star of a minimum-degree b still leaves at least p-1 incident edges at each a. For the target d_B=q. Equality of polynomials implies d_B=q, so all B vertices have degree q and |B|=p. This closes the missing uniqueness step without assuming graph order.

For p=2, q>=5, E(K_{2,q},x)=x^q((x+2)^q-2). The non-x factor is irreducible by Eisenstein after translation by 2. Each component of a graph with delta>=2 contributes a nonmonomial edge-cover polynomial, since deleting one edge still covers. Therefore G is connected.

Every graph of min degree at least 2 with no odd-cycle component partitions its edges into two covers: in an Eulerian component alternate an Euler circuit starting at a degree>=4 vertex if one exists (the start still has an internal consecutive pair); an even cycle alternates even across the closure. For a component with odd-degree vertices, join every such vertex to a new dummy, alternate an Euler circuit from the dummy, then remove dummy edges. Each old odd vertex had at least three original edges and at least two disjoint consecutive pairs before removal, so retains a full opposite-color pair. All even old vertices are unaffected. Only odd-cycle components obstruct this partition.

Write A for degree-two vertices and B for the rest. Since m=2q and |A|=q, e(A)=e(B)=s. Deleting any B-B edge keeps delta>=2 and must create an odd-cycle component; otherwise one of the two covers of the 2q-1 remaining edges has size <=q-1, impossible. If the edge is not a bridge, G-e itself is an odd cycle, so the two chord endpoints have original degree3 and n_2=2q-3=q, forcing q=3. Thus every B-B edge is a bridge. For each such edge choose an odd-cycle component of its deletion. It contains exactly one endpoint of the bridge (original degree3); every other vertex belongs to A. Its only incident B-B edge is the deleted bridge. Different chosen cycles are disjoint: after deleting another B-B edge, a chosen cycle remains connected to its attachment and its degree-three vertex stays degree3, so cannot intersect an odd-cycle component. Each chosen cycle contains at least one A-A edge. Since there are s such cycles and exactly s A-A edges, all are pendant triangles and exhaust A-A edges. Removing them and their bridges leaves a connected graph of degree-two connectors, each with two distinct old B neighbors, i.e. a subdivided loopless multigraph. Old core is nonempty; an external endpoint of any pendant triangle cannot belong to another chosen triangle, since that other triangle has just its own incident B-B edge. Let p' be connector count and t pendant triangle count; p'+2t=q.

Every minimum q-cover selects one of two edges per connector and two edges per triangle gadget: three pairs of internal triangle edges or bridge plus opposite internal edge. Exactly 2^q choices cover all private vertices, of which exactly two fail to cover the core. If any gadget attaches at core v, avoiding v leaves at least three choices for that gadget, with all other incident connectors and gadgets chosen to avoid v, yielding at least three failures. Thus t=0. Avoiding any old core v now gives 2^(q-deg(v)) failures, so deg(v)>=q-1. The core degree sum is 2q and q>=5, giving at most two old vertices; at least two are required by the connectors' distinct endpoints. Both meet every connector, hence K_{2,q}. The published theorem covers q<=2p. This resolves the original conjecture.

## 3. New theorem: sharp leading-coefficient distinguishing depth for p>=3

Define J(p,q), 3<=p<=q, as the least j such that among all finite simple graphs of m=pq edges, equality of coefficients at x^m,x^(m-1),...,x^(m-j) with K_{p,q} implies isomorphism. Isolated vertices cannot participate because their polynomial is zero. Equivalently compare the corresponding shifted coefficients in F(y)=E(G,y-1): the change-of-basis matrix is triangular with diagonal one.

**Theorem.** Exact depth:
* J(p,p)=3p-3;
* J(p,q)=2p-1 for p<q<2p;
* J(p,q)=2p for q=2p or q=2p+1;
* J(p,q)=floor(pq/(p+1)) for q>=2p+2.

Thus J+1 leading coefficients, counting the monic term, are both sufficient and necessary. No assumed connectedness, order, regularity, or bipartiteness.

### A. Balanced case q=p

Agreement through deficit p forces delta=p and exactly 2p vertices of degree p, exhausting the degree sum. Hence G is p-regular on 2p vertices. For p>=4 no set of at least four vertices has star union <=3p-3: for 4<=s<=p+1, ps-binom(s,2)>=4p-6>3p-3; for s>=p+1, ps/2>=p(p+1)/2>3p-3. For p=3 the only size-four exception at deficit 6 is an isolated K4; larger sets have union >6. For a triple the union is 3p-e(S), so at 3p-3 only triangles contribute. Singleton and pair counts are determined by the degree sequence and m (also when 3p-3=2p). Thus matching the target at this deficit forces zero triangles, using T>=4H for p=3. A triangle-free p-regular graph on 2p vertices is K_{p,p}: for any vertex v, its p neighbors are independent, and each must have all p vertices outside that neighbor set as neighbors.

For sharpness take K_{p,p}, remove disjoint cross edges a1 b1 and a2 b2 and add a1 a2 and b1 b2. It remains p-regular but contains a triangle a1 a2 b3. Every shifted coefficient before deficit 3p-3 depends only on singleton and pair counts, identical in both graphs.

### B. Unbalanced case p<q<2p

At every positive deficit below 2p-1, only singletons contribute. Matching forces exactly q vertices A of degree p and the target's counts at all intermediate degrees. If q<=2p-2, this includes p vertices of degree q, exhausting the degree sum; the coefficient at 2p-1 then detects s=e(A), and forces s=0. If q=2p-1, that coefficient is s-n_q=-p, so n_q=p+s. But the B degree sum is pq, implying n_q<=p and s=0. In both cases A independent and B consists of p vertices of degree q; G is complete bipartite. For sharpness the same disjoint-edge 2-switch as in A keeps the entire degree sequence and adds triangles. Its shifted coefficients before deficit 2p-1 agree with the target.

### C. Boundary q=2p

At deficit 2p-1, the same computation gives n_{2p-1}=s. At deficit 2p, section 2 now yields s+n_{2p}+T-H=p (target has p singletons of degree 2p). Here T=H=0 for p>=4. If p=3, then s+T-H<=3, and H>=1 requires s>=6; also T>=1 requires s>=3, now impossible since H=0. Hence T=H=0 in every case. The remaining B vertices, if any, have degree at least 2p+1. Their degree sum is pq-(2p-1)s-2p(p-s)=s<=p, impossible unless there are none and s=0. Then all edges join A and B, and |B|=p.

For sharpness label the degree-p side a1,a2,... and the other side b0,b1,b2,... . Remove a1 b0 and a2 b1, add a1 a2 and b1 b2. The A degrees stay p, B degrees are q-1 at b0, q at b1, q+1 at b2 and q elsewhere. Thus the only new singleton contribution before or at deficit 2p-1 is -1 at 2p-1, canceled exactly by the new adjacent A pair +1. All earlier coefficients agree; the graph contains triangles.

### D. Case q>2p

Matching through 2p forces A independent by section 2. If not complete bipartite, |B|>=p+1 and a minimum-degree b has degree d_B<=d_*:=floor(pq/(p+1)). The target has no uncovered-B edge set with fewer than q deletions. But the rival has one with exactly d_* deletions: remove the star of b, keep one surviving edge at each a, and remove any additional edges outside these q kept edges to reach d_* total deletions. This is possible since d_*<q<=m-q. Thus the coefficient of C_A-E(G,x) at x^(m-d_*) is positive, while zero for the target. Matching through max(2p,d_*) suffices. For q>=2p+2, d_*>=2p; for q=2p+1, d_*=2p-1.

For q>=2p+2 construct a rival with q vertices on side A and p+1 on side B: each a meets all but one B vertex, with these q omissions as evenly distributed over B as possible. It has pq edges, all A degrees p, and min B degree q-ceil(q/(p+1))=d_*. Fewer than d_* deletions cannot uncover B, so the leading coefficients through d_*-1 are precisely those of C_A, identical to the target. It is not isomorphic by order. For q=2p+1 instead start with K_{p,q}, remove a1 b0 and a2 b0, add a1 a2 and b1 b2. B0 degree is q-2=2p-1; the two other B degrees rise to q+1. Again its singleton deficit at 2p-1 cancels its sole adjacent A pair, and no earlier coefficient changes. This proves necessity.

## 4. p=2: exact prefix depth with connectedness/valuation hypotheses

For q>=5, among **connected** simple graphs with m=2q edges and edge-cover valuation q, the least distinguishing depth for K_{2,q} is exactly q-2. The same lower bound holds without these extra hypotheses; the unrestricted matching upper bound is not asserted.

Matching through deficit q-2 (>=3) identifies delta=2 and n_2=q. The structure lemma reconstructed in section 2 applies without full polynomial equality: connectors and pendant triangles, p'+2t=q. Define C_priv(x) counting edge subsets covering all private gadget vertices, with no core coverage requirement. Connector factor x(x+2); the four-edge triangle gadget factor x^2(x+2)^2 (four 2-edge choices, four 3-edge choices, one 4-edge choice). Therefore C_priv(x)=x^q(x+2)^q for all such graphs. Deleting a core star preserves every private vertex's coverage, so deg(C_priv-E)=m-d_core for minimum core degree d_core.

If t>=1 and at least two core vertices exist, their total degree is 2p'+t=2q-3t, so d_core<=floor((2q-3)/2)=q-2. If the core is a singleton, p'=0 and its degree is t=q/2<=q-2. If t=0 but there are >=3 core vertices, then d_core<=floor(2q/3)<=q-2 for q>=5. In all these cases one of the compared top coefficients differs from K_{2,q}, since its C_priv-E=2x^q. The only remaining case is t=0 and exactly two core vertices, necessarily K_{2,q}.

Sharpness: take K_{2,q-2}, attach one pendant triangle via a bridge to one of the two old vertices. This has m=2q, valuation q (minimum private-edge choices can cover both old vertices), and minimum core degree q-2. Its leading coefficients through deficit q-3 agree with K_{2,q} by the common C_priv. Thus the conditional depth is exact. An arbitrary rival with possible odd-cycle components or unknown valuation requires further analysis.

## 5. Reproducibility

Entire proof analytic. [edgecover-prefix-agent15.py](../sims/edgecover-prefix-agent15.py) computes shifted coefficients directly by vertex-star inclusion-exclusion, independently of the formula. Checked 123 optimal-prefix rival constructions for p=3..9, q<=24, 20 p=2 pendant-triangle witnesses, and all NetworkX atlas graphs for p=q=3 and p=3,q=4. In both atlas cases exactly one isomorphism class matches at the predicted depth and more than one immediately before it. This is regression evidence, not an assumption. No count increment without the second independent identity review and Director priority adjudication.
