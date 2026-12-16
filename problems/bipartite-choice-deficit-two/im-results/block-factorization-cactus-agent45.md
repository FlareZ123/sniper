# Arbitrary-deficit cactus theorem and block reduction for pair-supported families

Agent 45, 2026-12-03. Mathematical companion candidate to Conjecture 8.2, distinct from the universal extension counterexample. Independent review requested. This extends the [pair-support exponential extension theorem](pair-support-extension-agent45.md) to a non-König class of arbitrary deficit.

## 1. Statements

Put p=1-exp(-1). For a finite indexed s-uniform list family F in which every color occurs in at most two lists, let G be its simple list-intersection graph. Then delta(F)=nu(G), the maximum matching number, as proved in [associated-row-extension-agent45.md](associated-row-extension-agent45.md).

**Cactus theorem.** If G is a cactus (each block is an edge, an isolated vertex, or a cycle), then W_s(F)>=p^delta(F). The deficit is unbounded, and G may contain arbitrarily many odd cycles with common cut vertices. This proof includes the odd-cycle cases of arbitrary size, and does not rely on the general deficit-two or deficit-three certificates.

**Block reduction.** For all pair-supported families, it suffices to prove W_s(F)>=p^((n-1)/2) on every factor-critical 2-connected intersection graph on odd n vertices. This is stronger than the finite-core reduction in the preceding extension theorem, since the core is now 2-connected. For a graph class closed under induced subgraphs and blocks, the same statement applies within the class.

**Finite-neighbor extension.** If a full new list C is appended to a pair-supported family preserving pair support, and no 4-cycle of the new intersection graph contains C, then for h distinct old neighbors of C,

    W(F+C)/W(F) >= q_h := 1-(h/(h+1))^(h+1)   (h>=1),

where q_0=1. More precisely, if z_i is the normalized color overlap of C with old row i and b=sum_i z_i, the factor is at least 1-b*prod_i(1-z_i). This finite-degree result is sharp in its weighted form. All these inequalities can be used sequentially in a vertex ordering of a C4-free graph; start with the rows of an independent set (weight 1), then append the other rows in any order. If h_v is the number of earlier neighbors of v, the weight is at least prod_v q_(h_v).

## 2. Supermultiplicativity across a cut vertex

Suppose G is formed from two induced graphs G_1,G_2 sharing exactly a vertex v and with no edges between their other vertices. Let W_i be the weight of the family restricted to G_i (retaining all original colors of its lists). Since all rows remain full, restriction regards colors joining v to the other side as private at v. Write z_i for the total normalized overlap mass of v with its neighbors on side i, and note z_1+z_2<=1.

As in the star-forest theorem, aggregate colors of the same pair or singleton support by summing their masses. In side i define:

- H_i: weight of minimal covers of all side-i rows except v, after forbidding every color incident to v (list masses may decrease).
- P_i: weight of all minimal covers of side i in which v is covered by selected edge colors, not by a private color.
- R_i: the portion of P_i in which v is a leaf of a selected star with at least two edges and center different from v.
- C_i=P_i-R_i: the portion where the selected component of v is a two-vertex star or a star centered at v.

All are nonnegative, and W_i=(1-z_i)H_i+P_i.

We claim z_i H_i<=P_i and R_i<=z_i H_i. For the first bound, for each root-edge color c joining v to u choose c and any minimal cover of the other side-i rows except v and u, with all v-colors forbidden. This is minimal for the full side: c has private row v, and each other selected color keeps a private row different from v,u. The residual weight is at least H_i by the elementary monotonicity of weight under appending a list of total mass at most one. These classes are disjoint by the unique selected v-color. Summing over c proves P_i>=z_i H_i.

For the other bound, delete the unique root edge c from a cover counted in R_i. Its center u still has at least one selected edge, and its remaining star is minimal, including when it becomes a single edge. All other components are unchanged. The result is a cover counted in H_i. For fixed c this map is injective, so summing over c gives R_i<=z_i H_i.

The selected component containing v in the glued graph is either a private choice, entirely in one side, or a star with at least one leaf from each side. In the last case the center must be v and each side contributes a C_i configuration. Thus exactly

    W(G)=(1-z_1-z_2)H_1 H_2 + P_1 H_2 + P_2 H_1 + C_1 C_2.

Subtracting W_1 W_2 gives

    W(G)-W_1 W_2 = C_1 C_2 - (P_1-z_1 H_1)(P_2-z_2 H_2) >= 0,

because 0<=P_i-z_i H_i<=C_i. This proves W(G)>=W_1 W_2, including zero cases, with no division by H_i. Repeated articulation splitting gives W(G)>=prod_B W(B) over its blocks, each block restricted from the original full lists.

## 3. Tutte-Berge reduction to factor-critical blocks

Take a subset A of vertices maximizing o(G-A)-|A|, where o counts odd-order components, and among maximizers choose one of maximum cardinality. Every component K of G-A is odd and factor-critical.

Indeed an even nonempty component K could be made odd in total order by moving one vertex to A; it would then contribute at least one odd component instead of zero, contradicting maximal cardinality. If odd K is not factor-critical, take a vertex v such that K-v has no perfect matching. By Tutte's theorem there is S subset V(K)-v with o(K-v-S)>|S|. Parity (K-v has even order) gives o(K-v-S)>=|S|+2. Moving S union {v} into A increases the odd-component count by at least |S|+1 and the barrier size by exactly |S|+1, again contradicting maximal cardinality. The empty graph and isolated single vertices are harmless.

By the Tutte-Berge formula,

    nu(G)=|A|+sum_K (|V(K)|-1)/2.

On the list family restricted to G-A, different components have disjoint color palettes; their weights multiply, and colors to A become private. Append the A lists one at a time, using the pair-support exponential extension (each newly appended full row costs at most the factor p). Hence it suffices to establish W(K)>=p^((|K|-1)/2) on all factor-critical components.

If a factor-critical connected K has a cut vertex v, the components of K-v are even, since K-v has a perfect matching. Each induced side K_i consisting of v and one component is factor-critical: deleting v leaves a perfect matching, and if another vertex w of this side is deleted then a perfect matching of K-w must match v within this side (the other sides have even numbers of vertices excluding v). Restrict this matching to K_i-w. Induction at cut vertices shows all nontrivial blocks of K are factor-critical and

    (|K|-1)/2 = sum_B (|B|-1)/2.

By Section 2 it suffices to prove the desired bound for each such 2-connected block. A two-vertex block is not factor-critical; singleton vertices have weight one. This proves the block reduction.

## 4. Finite-neighbor extension

Use notation from [pair-support-extension-agent45.md](pair-support-extension-agent45.md). For an old minimal cover T avoiding C, N(T) consists of isolated private-choice vertices and leaves of selected stars having at least two edges. Each leaf group shares its old center. If two distinct old neighbors of C were in the same leaf group, they and the center and C would form a 4-cycle. Thus at most one positive z_i occurs in any group. The removable-set factor from that proof simplifies to

    G_T = prod_(i in N(T)) 1/(1-z_i),

since the excluded-full-group product is zero. If any z_i=1, every positive-weight old cover already hits C, and the extension has factor one; otherwise this formula is finite.

For full C, a=1, the exact loss identity and its charge bound give

    W(F+C) >= W(F) - sum_(T avoiding C) w(T) Z(T)
            >= W(F) * (1-max_(T avoiding C) Z(T)/G_T),

where Z(T)=sum_(i in N(T)) z_i. For any subset of the earlier neighbors the loss Z*prod(1-z) does not decrease on adding another overlap z when Z+z<=1: the difference after factoring out the old product is z(1-Z-z)>=0. So the maximum is no greater than b*prod_i(1-z_i), over all old neighbors. For h>=1, AM-GM and elementary differentiation yield

    b*prod_i(1-z_i) <= b*(1-b/h)^h <= (h/(h+1))^(h+1).

The maximum occurs at b=h/(h+1). For sharpness take h disjoint full old lists and a new full list with overlap mass 1/(h+1) in each and private mass 1/(h+1). Every old cover avoiding C loses necessity on adding an overlap color, whereas adding a new private color creates a new minimum. Its exact extension factor is 1-b*prod(1-z_i)=q_h. Uniform realization takes s divisible by h+1.

The same argument permits an arbitrary partial C of mass a<=1: replace the loss Z by 1-a+Z, still monotone under adding z when Z+z<=a (difference z(a-Z-z)>=0). The exact factor bound becomes 1-(1-a+b)*prod_i(1-z_i), No optimized partial formula is needed here.

## 5. All odd cycles

Let K=C_(2k+1), with arbitrary normalized edge overlap masses x_i>=0 and private masses 1-x_(i-1)-x_i>=0. We prove W(K)>=p^k.

### Triangle k=1

Write edge masses x,y,z and u=x+y+z, v=xy+xz+yz. Summing monomer/dimer/trimer star covers gives

    W=1-u+u^2-u*v+xyz.

Since u<=3/2 and v<=u^2/3, W>=1-u+u^2-u^3/3+xyz. For u<=1 the first four terms are decreasing and at least 2/3. For u>=1 each edge mass is at least u-1 (the other two sum to <=1), so add xyz>=(u-1)^3. The resulting lower bound is increasing on [1,3/2], with minimum 2/3 at u=1. Thus W>=2/3>p.

### Pentagon k=2

The complete exact coefficient certificate [cactus-cycle5-agent45.py](../sims/cactus-cycle5-agent45.py) gives W>=13/30>p^2. Its derivation is as follows.

The feasible edge vector lies in the convex hull of 12 points: the incidence vectors of the 11 matchings of C5 (empty, 5 single edges, 5 disjoint edge pairs) and the all-half vector. To see the extreme point description, if some but not all coordinates are strictly between 0 and 1, perturb alternately along a maximal consecutive run of such coordinates. Its boundary neighbors must be zero, and all constraints at the run boundary have positive slack. Internal sums stay unchanged, giving a nontrivial feasible two-sided perturbation. If all coordinates are fractional and any adjacent-sum constraint is slack, cut the cycle there and perturb alternately along the resulting path of five coordinates: only the slack closing constraint changes. The remaining extreme vector has all adjacent sums tight, forcing all coordinates 1/2. All integral feasible vectors are matchings. A bounded polytope is the convex hull of its extreme points.

Use 12 nonnegative barycentric coordinates lambda with sum 1. Express every edge mass x_i and every private mass 1-x_(i-1)-x_i as linear forms in lambda with nonnegative coefficients in {0,1/2,1}. Each star cover is a vertex partition into monomers (private mass), adjacent pairs (edge mass), or three-vertex stars (product of their two edge masses). Sum the resulting monomials, homogenizing each to degree 5 by multiplying by the appropriate power of sum lambda. Enumerate these partitions recursively using the least remaining vertex and choosing its component; then expand the linear forms. For all 4368 degree-5 exponent vectors alpha, the coefficient divided by the corresponding multinomial coefficient 5!/prod(alpha!) is at least 13/30. The linked standalone script verifies this with exact integer arithmetic: every form is doubled, including each homogenizing factor, so the common denominator is 2^5. Since (sum lambda)^5=1, the coefficient inequality gives the stated bound. This is a fixed finite certificate, not a numerical optimizer.

### Longer odd cycles k>=3

There is no C4. Select independent rows 0,2,...,2k-2 (k rows). Of the remaining k+1 rows, the pair 2k-1,2k is adjacent, and the others have two earlier independent neighbors. Append row 2k-1 first (one earlier neighbor), then all others. Row 2k has two earlier neighbors at its append, and every remaining row has two. By Section 4,

    W(K)>= (3/4)*(19/27)^k >= p^k.

For the last inequality, e<11/4 by its convergent series, hence p<7/11<19/27; and the rational inequality (3/4)*(19/27)^3>(7/11)^3 holds. For k>=3 it remains true after multiplying by (19/27) for each increase of k. Similarly 13/30>(7/11)^2 in the pentagon case.

## 6. Consequences and remaining frontiers

A factor-critical component of a cactus has only odd cycle blocks (and singleton cases). Sections 2-5 therefore prove the cactus theorem and its strict bound for any positive deficit. It extends far beyond graphs with vertex-cover number equal to matching number. More generally, the same proof handles any graph all of whose factor-critical blocks have the vertex-ordering product >=p^((n-1)/2), or admit a separate sharp finite-core bound. No claim is made for all 2-connected graphs.

The finite-neighbor inequality supplies an order-dependent certificate: for every C4-free intersection graph, a vertex order with prod_v q_(h_v)>=p^nu(G) proves the conjecture for all row weights on that graph. It depends only on the unweighted intersection graph. Thus the remaining all-pair-supported problem is reduced to 2-connected factor-critical graphs not covered by this order criterion. Independent mathematical review and scoped external priority remain open; no verified-count increment.
