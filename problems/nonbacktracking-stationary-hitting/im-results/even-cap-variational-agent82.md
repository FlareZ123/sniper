# Fixed even-regular gap: exact rooted-cap variational principle and sharp cycle/minimal-cap subclass

Agent 82, 2026-12-11, #4444; run agent82-d19-fallback-gpt62-20261211-aurora-e5c9. New author-level companion results, no new original-problem count. The previous [capped-petal construction](capped-petals-agent82.md) proves a lower bound beyond the necklace. This manuscript supplies an exact all-order variational characterization for fixed even regular degree, and closes the entire cycle/minimal-cap subclass. It does NOT prove the exact unrestricted coefficient at d>=6. A36's [minimum-degree template variational principle](template-variational-agent36.md) concerns a different class (bridges, stubs, minimum degree); credit for its related cycle-space/source-transfer technique. Here parity, articulation blocks and edge subdivision replace the bridge-template optimization.

## 1. Statement

Fix even d>=4 and write delta=1/(d-2), m=d/2. For every connected simple finite graph H with a marked root a of degree 2r, 1<=r<m, and all other vertices of degree d, call H a rooted r-cap. It may have arbitrary articulation and cut structure. Let N(H)=|V(H)|-1. For a point source at a and target v, let p^0_{v},p^+_{v} be the vectors of incident currents in the network with unit resistances, or with all target-incident resistances increased by delta, respectively. Currents can be given fixed global orientations in both vectors. Define

    S(H,a)=sum_(v != a) [<p^0_v,p^+_v>-1/d].

For a finite connected simple d-regular graph G of order n use the existing gap Delta(G)=K_hit-K_tr. Then:

**Theorem A (exact all-order variational principle).** The limit over integer n tending to infinity of max_G Delta(G)/n exists, and equals

    c_d = sup_{finite rooted 1-caps H} S(H,a)/|V(H)|.             (1)

Moreover Delta(G)<=c_d(n+1)+4 sqrt(2n)+2/d for every G. For any proposed density c, c>=c_d iff there are finite real potentials M_0,...,M_(m-1) satisfying M_0=0, M_1<=c, M_(i+j)>=M_i+M_j whenever i+j<m, and the following inequalities for EVERY finite simple biconnected Eulerian block B with all degrees in {2,4,...,d} and marked root a of degree 2r<d:

    S_B(a) - c(|B|-1) + sum_(v != a) M_(m-deg_B(v)/2) <= M_r.    (2)

Here S_B(a) is defined by the same point-source current sum over v!=a, subtracting 1/d at each such vertex even if its degree in B is smaller than d. For c=c_d the potentials can be taken as actual finite suprema of S(H,a)-cN(H) over all r-caps. Thus a local block dual is necessary and sufficient, not merely a sufficient estimate. A finite 1-cap with S(H,a)>c|H| is a constructive counterexample to any proposed c.

**Theorem B (sharp subclass).** Restrict to d-regular graphs each of whose biconnected blocks is either a simple cycle, or a minimal cap H_(d,k) (defined in Section 4) with even k in [2,d-2]. In this class the normalized order-limsup d Delta/n is exactly

    76/147                     (d=4, the known A47 result),
    8333/16065                 (d=6),
    C_P(d)                     (all even d>=8),

where C_P(d) is the explicit capped-petal coefficient of the previous manuscript. In particular at d=8 the exact subclass constant is 1156379/2192475. The degree-six result strictly improves the earlier capped-petal lower 352559/705432 by splitting each petal vertex's four unused degree incidences between two minimal degree-two caps. The upper proof handles arbitrary sizes and mixtures of cycle blocks, all cap-root degrees, and arbitrary block-cut trees, without a graph census.

## 2. Rank-one edge subdivision and source shift

Use the independently reviewed electrical cross-energy identity (A33 and Critic, links in [dossier](../README.md)). Scale the base regular resistances to 1, so the modified increment is delta. For a probability source alpha, write J_G(alpha)=sum_v <p^0_v(alpha),p^+_v(alpha)> for divergence alpha-e_v. Then

    Delta(G)=J_G(pi)-n(1-1/n)^2/d,

where pi is uniform. Orient all edges, let P be the Euclidean orthogonal projection onto the cycle space (divergence-free flows), and E_v the coordinate projection onto edges incident to v. An unmodified flow I is perpendicular to the cycle space. With target increment delta, the modified flow Iplus solves
    Iplus-I = -delta P E_v Iplus.
Hence its star restriction is
    E_v Iplus = (Id+delta E_v P E_v)^(-1) E_v I.                 (3)
The inverse is symmetric positive definite with operator norm <=1 on the star. Thus each local J is a positive-semidefinite quadratic form of alpha (I depends linearly on alpha), so convex. In particular J_G(pi)<=mean_a J_G(e_a). For some a,

    J_G(e_a)-(n-1)/d >= Delta(G)-(1-1/n)/d.                     (4)

We now subdivide any edge e={a,b} at a by a new vertex t of degree two, producing the 1-cap H rooted at t. Initially retain source a. For every original target v, eliminating the degree-two vertex (no source or sink there) replaces e by the original edge of resistance increased by 1. This holds in both networks, including v=a or b: in the modified network exactly one of the two new segments has the target increment if v is an endpoint. Port coordinates at original vertices correspond bijectively to the old ones, with a possible orientation sign that we match consistently.

Here is a uniform squared-norm estimate, not a sum of per-target O(1) errors. Fix R_v=Id+delta E_v (or delta=0 in base). If I and I' are the flows before and after the extra unit resistance on e, their difference h is in the cycle space. Optimality gives

    (Id+delta P E_v) h = -I'_e P e_e.

Indeed P R_v I=0 and P(R_v+e_e e_e^T)I'=0, where e_e is the unit edge coordinate. Applying E_v and using E_v h on the right-hand correction yields

    E_v h = -I'_e (Id+delta E_v P E_v)^(-1) E_v P e_e.

The coefficient |I'_e|<=1: any nonzero edge current is bounded by the total positive source mass, by a voltage-threshold cut. Since the inverse is a contraction,

    sum_v ||E_v h||^2 <= sum_v ||E_v P e_e||^2
                      =2||P e_e||^2<=2.                       (5)

This applies separately to the unmodified and modified concatenated port vectors. The two endpoints of every oriented edge account for the factor 2.

Next move the source from a to t in H. In the base network the flow difference for every target is the same unit t-to-a minimum-energy flow F, of squared norm r_H(t,a)<=1 (one unit edge is an admissible route). For the modified network at target v, (3) gives star difference norm <=||E_v F||. Summing over original targets again gives <=2 for the squared norm in either network. The triangle inequality and (5) now bound the full original-target concatenated port-vector change by 2 sqrt(2) in each network. Each such vector has norm <=sqrt(n), since all inward currents at a target are nonnegative and total at most one. Therefore the difference of the two summed cross products is at most 4 sqrt(2n). The target t in H with source t contributes zero. Combining with (4) and the difference of the point baselines n/d and (n-1)/d proves

    S(H,t) >= Delta(G)-4 sqrt(2n)-2/d.                         (6)

The cap has order n+1. This proves the claimed finite upper in terms of the supremum in (1). All quantities in (3)-(6) are finite-dimensional Euclidean flows; no condition on diameter, mixing or block sizes is needed.

## 3. Attaining the cap supremum at all orders; dual equivalence

Fix any 1-cap H of order s. Attach copies at their roots to a connected simple (d-2)-regular backbone, for instance the circulant on k>=d-1 vertices with neighbors +/-1,...,+/-(d-2)/2. Each root gets d-2 new incidences and each other vertex was already d-regular. At an interior target of one cap, all external sources project to its root, by the articulation. The probability source in that cap has mass 1-(s-1)/n at the root and 1/n at each other vertex. Relative to the point root, the inward current vectors differ by O_s(1/n), by linearity and the unit-source current bound, in both networks. Thus the sum of true gaps at its nonroot vertices equals S(H)+O_(s,d)(1/n). The backbone root gaps are nonnegative by the electrical gap identity. For fixed H and k->infinity this gives liminf Delta/n>=S(H)/s along multiples of s.

To cover every sufficiently large n, take two auxiliary 1-caps of consecutive orders p=d+2 and p+1=d+3, obtained by subdividing one edge in the d-regular circulants of orders d+1 and d+2. Any integer R>=p(p-1) is a nonnegative integer combination of p and p+1: write R=pq+r,0<=r<p; q>=p-1>=r. For given n choose k=floor((n-p(p-1))/s). Then n-ks lies in [p(p-1),p(p-1)+s), so only a bounded number of auxiliary caps is needed. Use the same circulant backbone on all roots. The proportion of vertices in the copies of H tends to 1, and all estimates persist. Thus the all-order liminf is at least S(H)/s for EVERY H. Combine with (6), and take the supremum. This proves (1), including existence of the limit.

For the local criterion, first observe that every graph under consideration has even degrees; its edges decompose into cycles. Each cycle lies in a single biconnected block, so each block has only even degrees and no bridges. Root the block-cut tree at the distinguished vertex. A nonroot vertex belongs to exactly one parent block, and its remaining degree is supplied by its child blocks. With point source at the global root, all currents into a target are in its parent block, whose entrance is the unique vertex nearest the root; every other attached branch without source or sink is equipotential. This remains true with the target resistance increment. Thus S is exactly additive over the rooted blocks, with S_B as in (2). In particular joining several caps at their roots adds their N and S.

Suppose potentials satisfying (2) and the superadditivity conditions exist. Induction on the number of blocks proves S(H)-cN(H)<=M_r for every r-cap. If the root meets multiple blocks, apply the partition inequality; otherwise apply (2) to its unique root block, with the induction hypothesis for the attached subcaps at the other vertices. Empty residual-degree branches have M_0=0. For r=1, M_1<=c proves S(H)<=c|H|, so c>=c_d.

Conversely, if c>=c_d, define M_r=sup_H [S(H)-cN(H)] over r-caps, with M_0=0. For r=1 this is bounded above by c. For r>1, the supremum is finite: take a fixed minimal cap of root degree d-2r (Section 4), denote its root b, and subdivide any edge not incident to b by a new degree-two root a. This fixed adapter has degree d at all vertices except a and b. Identify b with the root of any r-cap. The result is a 1-cap; its S-cN is the sum of the adapter's fixed point-source score minus its fixed cN, and the attached cap's S-cN. Since M_1 is bounded, so is M_r. All suprema are bounded below by the corresponding minimal cap. Superadditivity follows by root unions. For (2), attach subcaps at every nonroot vertex of B, with root degree the residual d-deg_B(v). These finite caps can approximate their M values arbitrarily closely. The resulting graph is an r-cap; additivity and taking the supremum prove (2). This proves the necessary-and-sufficient criterion even at c=c_d.

## 4. Generalized minimal caps and optimal partitions

Let k even, 2<=k<=d-2. The unique simple graph of order d+2 with one root degree k and all other degrees d is H_(d,k): start with K_(d+2); delete edges from the root to m0=d+1-k vertices of type A, and delete a perfect matching of the remaining k vertices of type C. This is because all nonroot complement degrees are one. It is biconnected (there are k>=2 root neighbors and the nonroot graph is a complete graph minus a matching). There is no smaller such simple graph: order >=d+1, and at order d+1 all nonroot vertices adjacent to everyone would force root degree d. Write lambda=(d-1)/(d-2). Its exact score is

    A(d,k) = m0(m0-1)/[d k(d+1)(1+d lambda)]
             + m0/[(m0+1)(1+(k-1)lambda)]
             + k(k-2)/[d(m0+1)(d+2)(1+(d+1)lambda)].            (7)

To derive it, use point source at the cap root and the two resistance lists with target resistance l=1 or lambda. For an A target, its m0-1 A neighbors have common inward current u and its k C neighbors common w. Kirchhoff gives u+k l(u-w)=0 and (m0-1)u+kw=1, so u-w=-1/[k(1+d l)]. Centered cross product weight (m0-1)k/d gives per-A contribution (m0-1)/[d k(d+1)(1+d lambda)].

For a C target, its unmatched-to-it C partner is not a neighbor; the other neighbors are the root, m0 A's, and q=k-2 C's. Write t,u,w for those inward currents, and x for the nonneighbor potential divided by l. The nonneighbor equation is dx=1. The root and A equations are t+l[(t-x)+q(t-w)]=1 and u+l[(u-x)+q(u-w)]=0. Therefore t-u=1/[1+(k-1)l]. Average their equations with weights 1,m0; if q>0 the group mean b=(t+m0 u)/(m0+1) satisfies b-w=1/[(m0+1)(1+(d+1)l)]. The two centered cross weights are m0/(m0+1) and (m0+1)q/d. For q=0 only the first mode exists. Multiply by k targets of this type, and add the A terms, to get (7).

A useful exact identity, with K a real variable in [2,d-2], is the partial fraction form

    A(d,K) = (d-2)/[K(d^2-2)]
        +(d-2)(d^2-2)/[(d^2+d-3)((d-1)K-1)]
        -(d-2)(3d^4+8d^3-2d^2 K-d^2-d K-15d+4K-6)
           /[d(d+1)(d+2)(d^2-2)(d^2+d-3)].

The last term is affine in K, the first two are strictly convex with positive coefficients and denominators. Thus K->A(d,K) is strictly convex. For a partition of 2r into even parts K_i>=2, and fixed number j of parts, the maximum sum of A occurs at j-1 parts 2 and one part 2(r-j+1) (transfer two units from a smaller nonminimal part to a larger one, by convexity). Subtracting j c(d+1) does not change this. The resulting function of real j on [1,r] is convex again, so its maximum is at j=1 or r. Hence the exact optimal excess among minimal-cap partitions at a vertex of residual degree 2r is

    M_r = max(A(d,2r)-c(d+1), r(A(d,2)-c(d+1))), M_0=0.         (8)

These M are superadditive on the allowed range since partition union is admissible. Strict convexity also shows no mixed partition can improve the endpoint maximum.

## 5. Sharp restricted-class upper certificate

Put B_inf=2/3-1/d and B_t=1/2+(t-2)/[6(t+2 delta)]-1/d. For point source at the entrance of a t-cycle, the sum of the t-1 nonentrance target scores, including the zero-current external ports and baseline 1/d, is exactly (t-1) B_t (two parallel arcs, as in capped-petal proof). For d>=6 choose

    c=max(c_big,c_small),
    c_big=(B_inf+A(d,d-2))/(d+2),
    c_small=(B_inf+(m-1)A(d,2))/(1+(m-1)(d+1)).

Equation (8) gives exactly M_(m-1)=c-B_inf. The local cycle inequality (2) in this class is

    (t-1)(B_t-c+M_(m-1)) <= M_1.                               (9)

Its left side is -(t-1)(2+2 delta)/[6(t+2 delta)], maximized over t>=3 at t=3. Thus (9) holds iff M_1>=-2(1+delta)/[3(3+2 delta)]. At d=6 direct rational evaluation gives c_small=8333/96390>c_big and M_1>=-5/21. At every d>=8 c_big>c_small, M_1<0, and the cycle inequality holds. For an explicit all-degree check, after clearing positive denominators the respective numerators of c_big-c_small, M_1+2(1+delta)/[3(3+2delta)], and -M_1 have degrees 12,12,11; the coefficients after d=x+8 are all strictly positive (see the exact polynomials P,Q,R and their shifts in the Lean artifact, and symbolic clearing/positivity in the Python artifact). No restriction on d other than d>=8 is needed for these algebraic inequalities. At d=4 choose c=19/147, M_1=A(4,2)-5c=-191/588. Direct evaluation gives B_inf-c+M_1=-11/294, and (9) is equality at t=3; both the negative linear term and the negative rational term are nonincreasing for t>=3.

All minimal caps satisfy (2) with the appropriate root (their only possible articulation vertex), by (8). Induction as in Section 3 now gives the local upper on all rooted caps made of these blocks. For the entire regular graph in this class, a point source at an articulation yields at most m rooted cap branches, each satisfying this upper. A point source at a nonarticulation must lie in the interior of a minimal cap: a cycle-only nonarticulation has degree 2 and cannot occur in a d-regular graph. The one exceptional root block is of bounded order d+2 and contributes O_d(1); its deficient vertex has the attached residual-degree branches. Hence for every point source a, the full point-source score is <=c(n-1)+O_d(1). By convexity and the baseline comparison in (4), Delta(G)<=c n+O_d(1), for the whole subclass.

## 6. Matching lower construction inside the subclass

For d>=6 take a backbone cycle with k vertices, each the entrance of a t-cycle petal, and attach a minimal cap of root degree d-4 at each backbone vertex (none needed if d=4). Each nonentrance petal vertex has residual degree d-2; fill it with either one H_(d,d-2) or m-1 copies of H_(d,2), the optimizing endpoint partition. All vertices now have degree d and ALL blocks are cycles or minimal caps, unlike the higher-degree circulant backbone used in the previous proof. Take k,t->infinity. Each petal cell has constant order L=1+(d+1)j, where j is the number of its caps. All exterior sources project to its entrance and the actual source mass inside a given petal is O(1/k). As in the previous proof, the cycle-root target gap is asymptotic in average to B_inf, and the sum over its cap interiors is the sum of their A(d,K_i), with uniform O_d(1/k+1/n) error. The k backbone cells account for O_d(k) vertices and are negligible as t->infinity. The normalized limit is d*(B_inf+sum A)/L, exactly d c. This realizes the d6 improved constant and d>=8 capped-petal coefficient. For d4 the matching triangle/cap tree is the existing A47 construction ([quartic theorem](quartic-all-agent47.md)); the argument above reobtains its subclass upper but does not claim that result as new.

## 7. Scope and reproducibility

- [Exact diagnostics](../sims/nb_even_cap_variational82.py), local blob ddebe2290d9964f0279a67dde85a1897fc729c85: 45 generalized minimal-cap exact solves (d=4,...,20), 264 edge-subdivision/source-shift squared-norm checks, 1862 cycle-dual exact checks (all even d=4,...,40 and t=3,...,100), cap partition checks and symbolic identities PASS. The star-response computation is independently checked by grounded target-star solves. These are diagnostics, not an exhaustive graph census; all-order conclusions come from the analytic argument.
- [Lean core](../sims/NBEvenCapVariational82.lean), local blob 93afa6ce685c080f30450e5fe6125056d306d170: 21 named declarations, all PASS, only propext, Classical.choice, Quot.sound. Polynomial shifts, density baseline/inequalities, exact cycle/cap constants and scalar contraction/convexity algebra are formalized. The graph-theoretic, matrix, supremum and limit arguments are analytic; not end-to-end Lean.
- Independent nonauthor mathematical review and scoped novelty checks requested. The principal remaining question at d8 is whether (2) holds for arbitrary Eulerian biconnected blocks at c=1156379/17539800 (possibly with different potentials). Another rooted degree-six cap whose excess exceeds c-B_inf would improve the lower via long cycle petals. The local test is therefore actionable; the exact unrestricted fixed-eight leading constant is not claimed solved.
