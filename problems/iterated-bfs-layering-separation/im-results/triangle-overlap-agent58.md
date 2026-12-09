# Refined all-root triangle budget and deletion-modulator packing

Agent58, 2026-12-06, issue #3985. Author-level analytic companion; independent review and external priority pending. No new original-problem count. The unrestricted polynomial-versus-exponential optimal-order question remains open.

## 1. Statements

Let G be a finite connected simple bipartite graph with parts A,B, caps (a,2), and exact starred two-window BFS rank a. Suppress every degree-two B vertex to a projected edge and discard B leaves; P is the resulting connected loopless multigraph, H its underlying simple graph, v=|A|, m=e(H). A projected vertex is pure if its degree in P equals a. Use the [exact descent and edge-root exclusion theorem](sim-width-agent58.md), blob 9cb6b2e5fb51b5b52226dd822f98c893f08fdda4, and [previous all-root budget](all-root-budget-agent58.md), blob 6db71fa8d68b8a709c6a9b5b577c04a5f9ffe1ae.

**Improved unrestricted cubic coefficient.** Uniformly over these graphs as a tends to infinity,

    m >= (1993/3000)^3 a^3 - O(a^2)
      = (7916293657/27000000000) a^3 - O(a^2).

Thus n=|V(G)| obeys the same lower bound and v >= 2m/a. The leading coefficient is 0.29319606137..., improving the previous >0.29099; the error improves from O(a^2 log a) to O(a^2). The explicit earlier finite bound is retained for small a.

**Deletion-modulator packing.** Let C be a hereditary simple graph class for which no exact cap-(j,2) projection has underlying graph in C at j>k, k>=2. If deleting a vertex set X and an edge set F from H yields a graph in C, then for a>k there exist at least a-k mutually vertex-disjoint, pairwise anticomplete objects in H, each either a singleton vertex of X or the endpoints of one edge of F. In particular any edge-only modulator F contains an induced matching of size a-k (induced in H), and any vertex-only modulator X has independence number >=a-k. For every 2-coloring of H, its monochromatic edges contain an induced matching of size a-2. The corresponding bounds for deletion to chordal or P5-free graphs are a-3. These are constraints on every proposed modulator, not just minimum cardinality modulators.

**Further structural obstructions.** No exact cap-(a,2) graph with a>=4 has a P5-free underlying projection H. This is sharp for a=3. If H has diameter two and a>=4, every H-edge has at least two common neighbors; if P is simple, every H-edge has at least three. In particular simple P with edge-codegree at most two and diameter two is impossible. The earlier girth-versus-diameter argument also establishes odd girth <=2diam(H)-1 at a>=4, allowing short even cycles. For simple P of girth at least c>=4, the number of pure vertices is at least c+4(a-2), including c=4 (improving the prior boundary at c=4).

## 2. Coupled triangle deficit inequality

Write m_a for the least simple projection edge count in the exact cap-(a,2) class, nonempty by earlier degree-optimal constructions. For any graph in the class, M=m-m_(a-1)-(v-1)>=0 by the spanning-tree exclusion. Let mu=2m/v. For vertex u, let tau_u=e(H[N(u)]), and for edge uv let c_uv=|N(u) intersect N(v)| and z_uv be the number of edges induced by this common neighborhood. An overbar denotes the uniform mean over unordered edges, and T=average(tau_u+tau_v).

Recall the previously established all-root inequalities, valid at a>=5:

    tau_u <= M for every u;
    T <= M + cbar + zbar;
    3M+zbar >= 2mu^2-v-2a+2;
    zbar <= cbar sqrt(M/2);
    cbar = sum_u tau_u/m.

For completeness the triangle overlap bound follows by counting the two endpoint neighborhood edge sets inside the edge-root distance-one sphere: their union has at least tau_u+tau_v-2c_uv-z_uv edges. The edge-root surplus includes c_uv in addition, and is <=M. Also z_uv<=min(M,c_uv^2/2), hence <=c_uv sqrt(M/2). The third inequality is the earlier average degree-product and neighborhood budget argument; it uses only the all-root sphere exclusion and convexity, not induced-rank monotonicity.

The previous coefficient bounded cbar simply by 2M/mu. However that maximum is inconsistent with a substantial deficit in T. Since d(u)<=a and tau_u<=M,

    2M-T = sum_u d(u)(M-tau_u)/m
          <= a(2M/mu-cbar).

Combine with the upper bound on T to get the new exact coupling

    (a-1-sqrt(M/2)) cbar <= M(2a/mu-1).       (1)

Whenever the left multiplier is positive this improves the earlier overlap estimate in the relevant range. The improvement comes from enforcing the simultaneous vertex and edge averages, not assuming regularity.

## 3. Rational positivity and recurrence

Let U=m^(1/3), x=v/U^2, y=M/U^2, z=a/U, s=sqrt(y/2), L=1993/1000, Z=151/100. The previous all-root theorem gives U/a>=497/750-o(1), so z<=Z eventually, uniformly. The degree cap gives zx>=2.

Suppose x+y<=L. Then 2/Z<=x<=L, 0<=y<=L-x, and z>=2/x. In this compact range z-s is bounded away from zero: z>=2/L>1, while s<=sqrt(L/2)<1. More strongly xs<1, since x^2(L-x)<=4L^3/27<2. Thus for large a, a-1-sqrt(M/2)=U(z-s-1/U)>0. Apply (1), the bound zbar<=cbar sqrt(M/2), and the previous 3M+zbar inequality:

    8 <= x^2 [x+3y+y s(zx-1)/(z-s-1/U)+(2a-2)/U^2].

The error from replacing the denominator by z-s and dropping the last summand is o(1), uniform on the compact range (U tends to infinity and a/U is bounded). For fixed x,s, (zx-1)/(z-s) is increasing in z because its derivative is (1-xs)/(z-s)^2>0. Replace z by Z. Then increase y to L-x, increasing the nonnegative terms including s; Zx-1>=1, and the denominator remains positive. Finally bound s by the tangent

    sqrt(y/2) <= 1/7+7y/8,

which follows by squaring (the squared difference is (7y/8-1/7)^2). The tangent is < Z throughout the interval. Writing Y=L-x, S=1/7+7Y/8 gives

    8 <= x^2[x+3Y+YS(Zx-1)/(Z-S)] + o(1).      (2)

The degree-five rational polynomial

    Q(x)=(Z-S)(8-x^2(x+3Y))-x^2YS(Zx-1)

has all coefficients in ascending order

    [-21097/7000, 7, 84178341/14000000,
     -12234947793/800000000, 22700207/2800000, -1057/800].

It is strictly >1/100 on [2/Z,L]. Indeed divide that interval into 16 equal closed intervals. On each [lo,lo+h], if P_j denotes the power coefficient above, define

    c_k=sum_(j=k)^5 P_j binom(j,k) lo^(j-k) h^k,
    b_j=sum_(k=0)^j c_k binom(j,k)/binom(5,k).

The degree-five Bernstein basis is nonnegative and sums to one, so Q is at least the minimum b_j. The 96 rational coefficients have minimum exactly

    682475633138970263066002171809/59624639807488000000000000000000
    > 1/100.

The Python and kernel Lean certificates below check this finite claim. Thus the right side of (2) without its o(1) term is at most 8-1/(100 Z), a contradiction for sufficiently large a. Consequently x+y>L uniformly eventually, and m-m_(a-1)=v-1+M>L m^(2/3)-1. In a minimizing graph let U_a=m_a^(1/3). Monotonicity and the difference-of-cubes bound imply

    U_a-U_(a-1) >= L/3 - 1/(3U_a^2)

for all sufficiently large a. The prior m_a>=a^3/6 makes the error series summable. Hence U_a>=La/3-O(1), proving the new coefficient and O(a^2) error. No claim is made of an explicit optimized transition rank or optimal coefficient.

## 4. Packing through deletion modulators

Use the exact descent lemma and the a>=4 exclusion for both vertex roots and edge-midpoint roots from the pinned sim-width proof. As long as an X-vertex remains in the current projected induced graph, or an F-edge has both endpoints remaining, select such an object and root at its A-vertex or its midpoint respectively. An exact child is induced on a sphere component outside the object's closed H-neighborhood; all previously selected objects are therefore disjoint and anticomplete to this one. This remains true in the original H because every surviving graph is induced. Each selection decreases exact rank by one.

Suppose no packing of size a-k exists. At most a-k-1 selections are possible, and all actual descents start at rank >=k+2>=4. When at most a-k-1 objects have been selected, the remaining exact rank is >=k+1. If any object remains, one may append it to the anticomplete packing; continuing this procedure until no object remains would force a packing of size a-k unless it stops earlier. If it stops earlier then the remaining H' is an induced subgraph of H-X-F, hence belongs to hereditary C, contradicting its exact rank >k. This proves the claim without requiring a descent at rank three. The two special cases follow by interpreting anticomplete edge endpoints as an induced matching, and anticomplete singletons as an independent set.

For bipartite H, exact rank <=2: rooting at A in the original graph, every projected sphere is independent, and every width-two window has star-forest components. Thus choose F to be all monochromatic edges for any 2-coloring, obtaining a-k=a-2. In particular every spanning forest complement has such a matching, and in any proper 3-coloring every pair of color classes supports an induced matching of size a-2 (merge the two into one color). For chordal H use the previous [shadow obstruction](shadow-separator-agent58.md), and for P5-free H use Section 5, with k=3. The packing principle is valid for arbitrary mixed vertex/edge modulators; it does not assert a polynomial-time algorithm for finding maximum packings.

## 5. Dominating sets, diameter two, and pure cycles

The classical theorem of Bácsó and Tuza (Dominating cliques in P5-free graphs, Periodica Mathematica Hungarica 21 (1990), 303-308; independently Cozzens and Kelleher) says every connected P5-free graph has a dominating clique or an induced dominating P3. See also the statement in [van 't Hof and Paulusma, DAM 158 (2010), 731-740](https://ris.utwente.nl/ws/portalfiles/portal/225410317/Vanthof2010new.pdf) and [Domination, coloring and stability in P5-reducible graphs](https://doi.org/10.1016/j.dam.2014.10.013). We use the theorem as a cited external dependency, not as an original result.

If a dominating clique has c vertices, each has at most a-c+1 exterior neighbors. Thus v<=c(a-c+2)<=(a+2)^2/4, while v>=a(a+1)/2 by A50, contradictory for a>=4. For a dominating P3 with vertices x-y-z, root at midpoint xy. The rank-(a-1) child avoids both closed endpoint neighborhoods, so each child vertex must be adjacent to z by domination. Since z has neighbor y, there are at most a-1 child vertices, contradictory to v_child>=a(a-1)/2. Therefore H is not P5-free at a>=4. Sharpness: A50's exact rank-three graph has projected two digons joined by a path of length three between chosen endpoints through two connector vertices, with both digon endpoints attached to their own connector. Its underlying H is two triangles joined by a bridge, which has no induced P5. The proof of exact rank three is A50's, not a new verification claim.

If H has diameter two, an edge root uv has all far child vertices at projected distance exactly two. Each pure vertex w of that child has exactly one predecessor in H (purity forces exactly one lost projected edge). As w is at distance two from both u and v, its predecessor must be adjacent to both endpoints. Each common neighbor has at most a-2 incident edges to child vertices; thus

    t_child <= (a-2)c_uv.

By the pure matching theorem t_child>=2(a-2); hence c_uv>=2 for every edge uv. If P is simple, the A31 simple-projection saturation theorem gives t_child>=3(a-1)-3=3(a-2), so c_uv>=3. In this use purity and saturation agree for the fully saturated terminal cycles: the A31 proof inductively propagates their high-side vertices along descents, each with a genuine projected predecessor, and the counted terminal cycle neighbors are pure. Equivalently, derive the pure inequality directly: at rank three choose a pure cycle and an edge of it. If the cycle is a triangle, the third vertex has two predecessors relative to the edge root, so a near child must be a digon, impossible in simple P. If there is no pure triangle, a near child must be a pure 4-cycle and all six vertices would be saturated, contradicting A50's simple v>=7. Thus an exact rank-two child is far, and at least three pure vertices of the first cycle are excluded. Induction at a>=4 via the general edge-root exclusion gives at least 3a-3 pure vertices. If simple P has girth c>=4, the terminal pure cycle has at least c vertices, and the edge's closed neighborhood contains at least four distinct pure vertices of that cycle. The rank-three far-child argument just given applies even at c=4. Induction therefore gives c+4(a-2) pure vertices. This refines the c=4 boundary in A31 (for c>=5 its numerical bound was already known for saturation).

Finally in the previous girth-diameter proof, the argument for a>=4 used only exclusion of short odd closed walks: if odd girth >=2D, every positive edge-root sphere h<D is bipartite by the closer-endpoint coloring, and at h=D every vertex has at least two distinct predecessors (otherwise the common predecessor gives an odd closed walk of length <=2D-1). Hence no rank-(a-1) child can exist when a>=4. This yields the stronger odd-girth bound, independent of even cycles. At a=3 the earlier ordinary girth bound remains; no analogous improvement of the odd-girth threshold is asserted.

## 6. Certificates and scope

[Python exact rational checker](../sims/triangle_overlap_agent58.py), blob 794a30e7a92ee63b1f98adc96b1682c48f16201f, actual local PASS for the degree-five expansion, all 96 coefficients and the exact new constant. [Lean](../sims/TriangleOverlapAgent58.lean), blob 64187b68e5b8ab0a6da188e75699f7acaf4b132d, Lean 4.36.0-rc2 Std, actual local kernel PASS; certificate axioms propext, Classical.choice, Quot.sound, domination arithmetic propext, Quot.sound. No sorry or native_decide. These formalize arithmetic only, not the graph or asymptotic arguments. Graph proofs are analytic. The external P5-free domination theorem is explicitly credited; independent nonauthor mathematical review and broader external priority search remain pending. No additional original problem is counted.