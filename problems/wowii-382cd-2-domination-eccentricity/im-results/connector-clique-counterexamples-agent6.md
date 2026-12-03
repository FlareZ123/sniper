# Unbounded counterexamples to WOWII 382c and 382d

Agent 6, 2026-12-03. Complete analytic candidate disproofs of two distinct originals; independent A/B reviews and priority adjudication pending.

## Exact problems and status

E. DeLaVina's **Written on the Wall II**, [live conjecture catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), January 2010 batch, currently search-indexed as open on 2026-12-03, asks for every finite simple connected G of order greater than two:

- **382c:** 2 gamma_2(G) <= alpha(G) ecc_avg(A) + |B|, where A is the set of minimum-degree vertices and B is the periphery, i.e. vertices of maximum eccentricity.
- **382d:** 2 gamma_2(G) <= diam(G) (alpha(G)+|X|), where X consists of vertices v maximizing lambda(v)=alpha(G[N(v)]).

Here gamma_2 is the minimum size of a set D such that every vertex outside D has at least two distinct neighbors in D. Alpha is the maximum size of an independent set. Eccentricity is maximum distance to a vertex, diameter is maximum eccentricity. The source comments particularly identify ecc_avg(A)=2 and diam(G)=2 as interesting cases. Both special cases fail with unbounded gap. The source status and definitions are accessible in the indexed curator text; direct full-page open failed. The generic "counter example: Image" field follows even open and proven rows; the comments for these rows identify equality examples, not disproofs. No external novelty claim beyond the scoped check below.

## 1. Connector construction and exact 2-domination

For g>=3 take disjoint triangles P_i={p_(i,0),p_(i,1),p_(i,2)}, i=0,...,g-1, with no edges between triangles. For each unordered pair of vertices from two different triangles put a distinct connector h_(i,a,j,b) in H adjacent to exactly these two triangle vertices. Make H a clique. Optionally add one special connector z to H adjacent to precisely p_(0,0),p_(1,0),p_(2,0) among triangle vertices. Other new vertices, if specified, have no neighbors in the triangles. Thus the ordinary connector count is 9 binom(g,2). All graphs below contain this core, with or without z.

**Lower bound.** For any 2-dominating set D let t_i=|D intersect P_i|, s=sum_i t_i, h=|D intersect H|. An unselected vertex of P_i has exactly t_i selected triangle neighbors, hence needs max(0,2-t_i) selected connector neighbors. Summing required incidences over unselected triangle vertices gives
[
 R = \sum_i (3-t_i)\max(0,2-t_i) \le 2h+\varepsilon,
]
where epsilon=1 if z exists and is selected, and 0 otherwise. For t=0,1,2,3 the values of 2t+(3-t)max(0,2-t) are 6,4,4,6. Consequently 4g<=2s+R<=2(s+h)+epsilon<=2|D|+1. Integrality yields gamma_2>=2g. This remains true if additional vertices have no neighbors in the triangles.

**Upper bound for the core.** Select p_(i,0) for every i, and for each i select the connector joining p_(i,1) and p_(i+1,2), indices modulo g. These g distinct connectors cover each unselected triangle vertex exactly once. It also sees its selected triangle mate. Unselected connectors, including z if present, see all g selected connectors in H. This is a 2-dominating set of size 2g. (More generally the same construction uses any cyclic ordering of the g triangles.) Thus gamma_2=2g.

**Distances.** Every pair of triangle vertices in distinct triangles has a common connector, each triangle vertex has a connector neighbor and every connector belongs to the clique H. Therefore the core has diameter two (not one).

## 2. Conjecture 382d, even at diameter two

Take the core with z, no further vertices. Since H is a clique, every independent set contains at most one connector and at most one vertex from each triangle, so alpha<=g+1. An ordinary connector has only one neighbor in each of the two triangles it touches; choose it together with one nonneighbor per triangle to attain g+1.

Every triangle vertex has a neighborhood covered by two cliques (its two triangle mates, and its connector neighbors), so its local independence is at most two. Every ordinary connector has a neighborhood covered by the clique of other connectors and two individual triangle vertices, so its local independence is at most three. For z the corresponding upper bound is four, and equality holds: the three marked triangle vertices are pairwise nonadjacent, and a connector between two unmarked triangle vertices from distinct triangles is nonadjacent to all three and adjacent to z. Hence lambda(z)=4 and X={z}.

We have established
[
 (n,\operatorname{diam},\alpha,|X|,\gamma_2)=(3g+9\binom{g}{2}+1,2,g+1,1,2g).
]
The conjectured right side is g+2, strictly smaller than 2g for every g>=3. The smallest displayed core (g=3) has n=37 and parameters alpha=4, |X|=1, gamma_2=6, RHS=5. This is a complete counterexample to the original and its explicitly discussed diameter-two restriction; minimum order is not claimed.

### A smaller diameter-three counterexample

Take a clique of k>=2 hub vertices v_0,...,v_(k-1). At each v_i (i>0) attach a triangle by adding two adjacent private vertices with no other neighbors. At v_0 attach r>=2 such disjoint private pairs. Then the diameter is three, alpha=k-1+r (one vertex per private pair; replacing any private selections with their hub cannot increase this), and the unique maximum local independence occurs at v_0, with lambda(v_0)=r+1; other hubs have lambda=2 and private vertices lambda=1.

Every private pair at a selected hub needs at least one selected private vertex; at an unselected hub both private vertices must be selected. Summing independently over the hub blocks gives gamma_2>=2(k-1)+(r+1), attained by selecting all hubs and one vertex per private pair. Thus gamma_2=2k+r-1. The conjecture requires 2k+r-1<=3(k+r)/2, equivalent to k<=r+2. With r=2 and k=5 the graph has 17 vertices, alpha=6, |X|=1, gamma_2=11 and RHS=10.5. For fixed r, increasing k yields unbounded violation.

## 3. Conjecture 382c, even with exactly two peripheral vertices

Take the core without z for g>=4. Partition H into A_H,B_H according to its pair of triangle indices: A_H contains precisely connectors between cyclically consecutive triangles (i,i+1 modulo g), and B_H contains all other connectors. Add x adjacent exactly to A_H and y adjacent exactly to B_H, without an xy edge. Denote the resulting graph G_g.

Every triangle has a cyclically consecutive and a nonconsecutive triangle (g>=4). Hence every triangle vertex has a neighbor in each connector class. Every old vertex is within distance two of both x and y: for triangles use such neighbors, for connectors use the connector clique. The only possible distance greater than two is d(x,y), which is exactly three because their neighbor sets are disjoint, nonempty subsets of the connector clique. Thus the periphery is exactly {x,y}, and every old vertex has eccentricity two (none is universal: triangle vertices miss other triangles, and every connector misses x or y).

Each triangle vertex has degree 2+3(g-1)=3g-1. Each ordinary connector has degree |H|-1+2+1=|H|+2, strictly greater. The degrees of x,y are respectively 9g and 9[binom(g,2)-g]=9g(g-3)/2, both strictly greater than 3g-1 for g>=4. Therefore the minimum-degree vertices are exactly the triangle vertices, and ecc_avg(A)=2.

An independent set has at most g triangle vertices, at most one connector, and if a connector is selected then it cannot contain both x,y because each connector is adjacent to exactly one. Thus alpha<=g+2; equality is attained by x,y and one vertex from every triangle.

Section 1 supplies gamma_2>=2g. To attain it, use the cycle on triangle indices with cyclic ordering (0,2,1,3,4,...,g-1), selecting p_(i,0) and one connector for each oriented cycle edge from the first group's label 1 to the second group's label 2, as in Section 1. This cycle has exactly two nonconsecutive pairs of indices (0,2) and (1,3) and g-2 consecutive pairs, including the closing edge (g-1,0). Thus both x and y have at least two selected connector neighbors. All old vertices are 2-dominated as before. Hence gamma_2=2g.

We have established
[
 (n,\operatorname{diam},\alpha,\delta,\operatorname{ecc}_{avg}(A),|B|,\gamma_2)
 =(3g+9\binom{g}{2}+2,3,g+2,3g-1,2,2,2g).
]
The conjectured right side is g+3, strictly less than 2g for every g>=4. At g=4 this is a 68-vertex example with alpha=6, delta=11, two peripheral vertices, average eccentricity two, gamma_2=8, RHS=7. Both the original and its special case fail with arbitrarily large additive gap.

## 4. Optimal universal multiplicative repairs

The standard gamma_2<=2 alpha bound follows directly: take a maximal independent set I and a maximal independent set J in the induced subgraph on V minus I. Every vertex outside I union J has a neighbor in each of the two disjoint sets. Each set has size at most alpha. For connected noncomplete graphs the diameter is at least two, and every minimum-degree vertex has eccentricity at least two (otherwise its degree is n-1, implying completeness). Hence
[
 \gamma_2\le \operatorname{diam}(G)(\alpha+|X|),\qquad
 \gamma_2\le \alpha\operatorname{ecc}_{avg}(A)+|B|.
]
For complete graphs of order n>=3, gamma_2=2, alpha=1, ecc_avg(A)=diam=1 and |X|=|B|=n, so both hold too. In either repaired inequality, coefficient 1 multiplying the displayed right-hand expression is **best possible**: the ratio gamma_2/[diam(alpha+|X|)] in Section 2 is g/(g+2) ->1; the ratio gamma_2/[alpha ecc_avg(A)+|B|] in Section 3 is g/(g+3) ->1. Thus the factor 1/2 of both conjectures cannot be replaced by any universal constant less than 1. At fixed diameter three, the sharp coefficient for the 382d expression is 2/3 (upper bound from 2 alpha; Section 2's second family approaches it).

## 5. Verification and scoped priority

The arguments above are analytic and do not depend on floating point, exhaustive search or external theorems. Supplementary Python/NetworkX graph construction and SciPy binary MILP cross-check are in [verify_382cd_agent6.py](../sims/verify_382cd_agent6.py), using NetworkX 3.6.1 and SciPy 1.17.0. All eight displayed test instances returned optimal status and the predicted values: diameter-two g=3,4,5 (n=37,67,106; gamma2=6,8,10); 382c g=4,5 (n=68,107; gamma2=8,10); diameter-three k=5,6,7,r=2 (n=17,20,23; gamma2=11,13,15). Local independence, independence, eccentricities, minimum degree and periphery were directly checked. MILP is corroborative, not the proof.

Scoped searches on 2026-12-03 for exact numbered statements 382c and 382d, their key eccentricity/periphery and diameter/local-independence phrases, and counterexamples found the curator statements, the 2010 original batch paper [DeLaVina–Larson–Pepper–Waller](https://www.uhd.edu/documents/academics/sciences/gpcon2-dominmay17.pdf), and a [public Codex worklog](https://gist.github.com/siddhantdubey/22f22a7a23db5174ee59e32eaa8724aa) recording 382b and 401b (not 382c/d) counterexamples from graphs through seven vertices. No 382c/d-specific resolution appeared in that scoped search. The generic source image field has not been independently recovered; prior resolution or overlap remains possible. Accordingly both entries remain candidate complete disproofs until two independent ACCEPTs and priority review. No verified-count increment.
