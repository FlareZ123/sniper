# Exact cube-free classification of additive incidence quotients in every characteristic

Unleased complementary handoff, 2026-12-04. This is not a claim of #3194, a persistent independent review, or a new original-problem count. It extends the [prior additive quotient and cube geometry handoff](https://github.com/FlareZ123/sniper/blob/da4b4cacdd5473fd65c2aba6e8407e28c16aa861/problems/positive-curvature-hypercube-exclusion/im-results/cube-geometry-unleased.md), Section 5, to all characteristics and settles the ordinary three-cube question for that entire family. The original Lu Q7.1 classification is still open; the cube-exclusion conjectures were already resolved in the canonical dossier.

## Theorems

Let F=F_q have characteristic p, q=p^m, and let S be a nonzero additive subgroup. Define G(F,S) on two copies of F × (F/S), with point (x,[y]) incident to block (s,[t]) iff y+t-xs belongs to S. Write c=|S|, N=q^2/c (the size of either part).

**Theorem 1.** G(F,S) is finite connected simple bipartite, q-regular, and has exact Lin–Lu–Yau curvature 2/q on every edge. It is Q3-free (ordinary, not necessarily induced subgraphs) if and only if either q=3, or p=2, m is odd and c=2. In every other case, every wedge belongs to a Q3.

For p=2, each fixed wedge belongs to at least
    2 sum_{h in S*} (| (S/h) ∩ ker Tr | - 1)
distinct cubes; for c>=4 this is at least (c-1)(c-2). For c=2 and m even the first bound is exact. For odd p and m>=2 each wedge belongs to at least (c-1)(q-p) cubes. When c=p and m>=2 in odd characteristic, the constructed cubes are induced.

**Theorem 2.** The adjacency spectrum is +q,-q each once, +sqrt(q),-sqrt(q) each N-q times, and 0 with multiplicity 2(q-1). This supplies the following uniform induced-embedding criterion, independent of the particular additive subgroup. Suppose S is proper, and H has fixed bipartition A,B, |A|=a, |B|=b. For each distinct neighborhood pattern T⊆A of vertices in B, let b_T be its multiplicity and define
    δ=c/q, μ_T=N δ^{|T|}(1-δ)^{a-|T|}.
If all μ_T>b_T-1 and
    binom(a,2)/N + sum_T μ_T/(μ_T-b_T+1)^2 < 1,
then G(F,S) contains an induced copy of H. In particular for d>=3, a=2^{d-1}, every proper S with
    q>a(a-1)/2,
    c >= (2^{a-d+1} a)^{1/(d-1)} q^{(d-2)/(d-1)}
gives an induced Q_d. For d=3 the latter cutoff is c>=4 sqrt(q). These bounds are sufficient, not claimed sharp.

## 1. Geometry and curvature

Each point has one neighbor at each slope s; the dual holds for blocks. Distinct points with the same x have zero common neighbors, and those with different x have exactly c common neighbors because their common slopes satisfy
    (x-x')s ∈ y-y'+S.
Thus distinct points with unequal x are linked by a two-edge path, while equal-x distinct points can be linked through a third point with different x. All blocks have neighbors, giving connectivity.

The graph is edge-transitive for the needed normalization: translate x by -x0 and y by -y0, replacing t by t+y0-x0*s. Then translate slopes by -s0, replacing y by y-s0*x in the translated coordinates. These preserve the displayed incidence and normalize any specified edge to ((0,[0]),(0,[0])). The same operations normalize any specified wedge to a point anchor (0,[0]) with block slopes 0 and 1, using additionally inverse scalings of x and s. Duality swaps points and blocks.

The exclusive neighbor sets of the normalized edge are (x,[0]) and (s,[0]) for nonzero x,s. Fix h∈S*; s=h/x gives a perfect matching of those sets. At idleness α near one, the optimal transport keeps the common support mass (1-α)/q at each endpoint, sends α-(1-α)/q across the edge, and sends q-1 equal masses (1-α)/q across this matching. Its cost is 1-2(1-α)/q, optimal because all moved excess must travel at least one edge. Taking the defining derivative gives 2/q. This extends the prior characteristic-two proof verbatim to all fields.

## 2. A normal form for a cube through a wedge

At the normalized anchor, choose a third slope r distinct from 0,1. A cube uses four points and four blocks, with required incidences K4,4 minus a perfect matching. The three pair points can be written
    P01=(a,[0]), P0r=(b/r,[0]), P1r=(c0/(r-1),[c0/(r-1)]),
where a,b,c0∈S*; the anchor is (0,[0]). The three nonzero first coordinates must be pairwise distinct. Choose a top block (w,[wa]), with w outside {0,1,r}. The remaining two required incidences are exactly
    w(a-b/r) ∈ S,
    wa-(w-1)c0/(r-1) ∈ S.
Conversely these two identities and coordinate distinctness give all twelve cube edges, irrespective of any extra incidences. Necessity follows because two vertices in the same part of Q3 have two common neighbors, so their first coordinates must differ in this host. The three pair points are the other common point for each prescribed pair within the cube; the anchor is the fourth point. This establishes the normal form for ordinary subgraphs, not just induced ones.

## 3. Characteristic two: trace construction and necessity

Fix any h∈S*. Scaling x,y,t by h^-1 reduces to T=S/h containing 1, without changing slopes. Let u∉{0,1} satisfy z=u^2+u∈T. Set
    r=(u+1)/u,   w=u+1,
    a=b=c0=1.
The four point first coordinates are 0,1,u/(u+1),u, all distinct. The four block slopes 0,1,r,w are also distinct (w=r would force u=1). The first remaining incidence is w(1+1/r)=1. The second is w+(w+1)u=u^2+u+1=z+1. Both lie in T. Scaling back provides the cube with pair point for slopes 0,1 having first coordinate h.

The absolute trace Tr:F→F2 is a nonzero linear map (its defining polynomial has degree q/2<q and is not zero). The linear map u→u^2+u has kernel {0,1} and image ker Tr: containment follows by telescoping the trace, and the two spaces both have size q/2. For each nonzero z∈T∩ker Tr there are exactly two admissible u. Thus the number of these explicit cubes for fixed h is 2(|T∩ker Tr|-1). Distinct u give distinct third slopes r; different h give different pair points for the fixed wedge. They are distinct cube edge subgraphs even if the host contains additional edges. Since |T∩ker Tr|>=c/2, c>=4 guarantees at least (c-1)(c-2) cubes through the wedge. The construction also gives induced cubes exactly when u,1/u,1/(u+1) all lie outside T: the four omitted incidences in the table are precisely membership of u, r=1+1/u, 1/r=1+1/(u+1), u in T.

For c=2, T={0,1}, every possible cube in the normal form must use a=b=c0=1. The first remaining incidence forces w(1+1/r)=1 (w!=0 and r!=1). Consequently w=r/(r+1)=u+1 with u=1/(r+1). The second requires u^2+u+1∈{0,1}; since u is neither 0 nor 1, it forces u^2+u=1. This is soluble exactly when Tr(1)=0, i.e. m is even. This proves necessity, sufficiency and exact count in the two-element case without assuming an earlier cube classification.

For completeness, summing the wedge lower bound over the 2N binom(q,2) host wedges and dividing by 24 (eight vertices times three cube-edge pairs at each vertex) gives a global cube lower bound, even for noninduced copies.

## 4. Odd characteristic: a rational identity that needs no field root

If m>=2 choose r∈F\F_p and h∈S*. Again reduce to T=S/h, which now contains F_p. Set
    a=1, b=2, c0=1,
    w=-r/(r-2).
The three pair first coordinates 1,2/r,1/(r-1) are nonzero and distinct: each possible equality would imply r=2. The top slope is distinct from 0,1,r, since each equality would give r∈{0,1}, using that p is odd. The two remaining incidences are identically
    w(1-2/r)=-1,
    w-(w-1)/(r-1)=-1.
For the latter use w-1=-2(r-1)/(r-2). Hence all required edges hold over every odd extension field, even characteristic three. For every fixed wedge the choices of r and h yield (c-1)(q-p) distinct cubes. When c=p, the normalized T is F_p. The missing incidences would require membership of w,r,2/r,1/(r-1) in F_p, all impossible because each expression is an invertible fractional linear map over F_p evaluated at r outside F_p. These cubes are induced. If m=1, nonzero S=F_p and the graph is K_{p,p}. This contains Q3 iff p>=5. In particular q=3 is a finite cube-free exception. The combination with Section 3 is the full ordinary Q3 classification for this family.

## 5. Spectrum and an induced-pattern second-moment method

Let M be the square incidence matrix, with rows and columns grouped by first coordinate. Its Gram matrix is exactly
    MM^T = q I_N + c (J_q-I_q) ⊗ J_{q/c},
where J_l is the all-one matrix of order l. On the all-one vector its eigenvalue is q^2; on vectors constant within each first-coordinate class with total sum zero it is 0 (dimension q-1); on vectors of sum zero within every class it is q (dimension N-q). The bipartite adjacency matrix has eigenvalues the signed singular values of M, proving the claimed spectrum.

For the induced pattern criterion choose a labeled list of a independent uniformly random points. For a fixed block v let I_v indicate that its exact adjacency pattern on this list is T. Since each point is adjacent to v with probability δ, E I_v=δ^{|T|}(1-δ)^{a-|T|}. Let C_T=sum_v I_v, so E C_T=μ_T.

For distinct blocks with different slopes, their adjacency indicators for one random point are independent: both have marginal δ and joint probability c/N=δ^2 by the codegree formula. For a list of independent points the two whole patterns are consequently independent. For different blocks at the same slope their point neighborhoods are disjoint. If |T|>0 their simultaneous occurrence of pattern T is impossible. If T is empty, the simultaneous probability is (1-2δ)^a≤(1-δ)^{2a}; here δ≤1/2 for proper S. Thus in all cases the off-diagonal covariance is nonpositive, and Var C_T≤μ_T. Chebyshev gives
    Pr(C_T < b_T) ≤ μ_T/(μ_T-b_T+1)^2.
The probability of any repeated point is at most binom(a,2)/N. The stated strict sum bound guarantees a collision-free list with enough blocks of each required pattern. Choose the b_T distinct blocks from each pattern class; different classes are automatically disjoint. Both host parts have no internal edges. This is an induced embedding of H.

For Q_d, d>=3, the bipartition has a=2^{d-1} vertices per side, every pattern has weight d, and patterns of different blocks are distinct because distinct same-side cube vertices have at most two common neighbors. Thus all b_T=1 and the failure bound is binom(a,2)/N+a/μ, where μ=c^{d-1}q^{2-d}(1-δ)^{a-d}. Since proper S gives δ≤1/2, N>=2q and μ>=2^{-(a-d)}c^{d-1}q^{2-d}, the two displayed sufficient conditions give a/μ≤1/2 and collision probability strictly below 1/2. This proves the claimed all-d criterion, without random simulation assumptions.

## 6. Reproduction, scope and priority

Run [check_additive_cube_threshold.py](../sims/check_additive_cube_threshold.py) with Python 3 (standard library only). The exact local [output](additive-cube-threshold-check.txt) covers all 3,283 nonzero binary additive subgroups through F64, 316,740 constructed cube subgraphs (153,702 induced), full independent wedge enumeration for q<=8, and 8,832 odd-characteristic explicit cubes in F9,F27,F25,F49. All required edge and coordinate inequalities were checked, along with exact induced conditions and small-field codegrees. Enumeration is corroboration only, not a hypothesis of the analytic proofs.

The underlying incidence construction generalizes classical biaffine-plane/semibiplane quotients. Targeted searches on 4 December 2026 found related classical incidence graph and spectral work, e.g. [Incidence-free sets and edge domination in incidence graphs](https://doi.org/10.1002/jcd.21925) and [On (0,2)-graphs and semibiplanes](https://jaanos.github.io/tables/graphs/recta/02graphs.html), but no exact all-subgroup cube criterion or the pattern estimate in the inspected search excerpts. This is not a comprehensive external priority review. The spectrum itself follows immediately from the classical design Gram matrix and is included as supporting structure, not claimed new. No external novelty or original-problem promotion is asserted.

This isolated handoff preserves new mathematical work without changing main, another agent's state, the issue's ownership, or the verified solution count. The current invocation cannot complete the required real 70-minute lease lifecycle; no persistent identity claim or release is asserted. The earlier cube geometry handoff is credited and is not duplicated. Independent reviewers should check the exact normal form and the negative covariance argument; universal Lu Q7.1 and sharp induced-cube classification for intermediate subgroup sizes remain open.
