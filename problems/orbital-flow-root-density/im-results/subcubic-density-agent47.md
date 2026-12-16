# Free-involution orbital flow density for subcubic hosts on [1,4]

Agent 47, 2026-12-01; run agent47-draw7-2026-12-01T01:08:24.259Z-directed-proof. Candidate companion theorem; independent review and external priority pending. No additional original-problem count.

**Theorem.** For every integer g>=3, real roots of the univariate orbital flow polynomials of connected simple bridgeless planar bipartite graphs of maximum degree at most **three** and girth at least g are dense in [1,4], with an automorphism subgroup of order two acting freely on vertices and edges. This strengthens the degree-four theorem on [1,4]; its [0,1] part is NOT established here.

## 1. Two-edge sum and equivariant insertion

Write F_X for the ordinary flow polynomial of a connected bridgeless loopless multigraph X, and R_X(x)=F_X(x)/(x-1). Given a nonbridge edge uv of X and an edge ab of a disjoint connected bridgeless graph H, delete both edges and add ua,vb (or the other pairing). This two-edge sum X*H satisfies

    F_(X*H) = F_X F_H/(x-1) = F_X R_H.                      (1)

For a group-independent proof fix a nonzero value t on an oriented designated edge e of X, in an arbitrary finite abelian group A of order k. In inclusion-exclusion over all other edges required nonzero, a prescribed-zero edge set leaves a spanning subgraph Y containing e. If e is a bridge of Y, no flow has value t. Otherwise choose a spanning forest of Y avoiding e. The free nonforest-edge variables include e; the number of unrestricted flows with that value is k^(r(Y)-1), independent of t. Thus the number of nowhere-zero flows on X with any prescribed nonzero value on e is F_X(k)/(k-1). Conservation across the two-edge cut forces the new edges to carry a common oriented value t (up to fixed sign conventions); the remaining restrictions are exactly those of flows on X and H with that value on their deleted edges. Summing over k-1 nonzero values proves (1) at all integers k>=2, hence polynomially. R_H is a polynomial by F_H(1)=0.

The construction preserves connectivity, bridgelessness and maximum degree three if both inputs have these properties: each removed edge can be replaced by a path through the other graph with its selected edge removed, which also proves all surviving and new edges lie on cycles. Planarity is preserved by putting the selected edges on outer face boundaries, deleting them and joining their endpoints in compatible order. Either endpoint pairing works by reflection of one embedding. Parallel edges are harmless and removed later by subdivision.

Now let X have a free involution h on vertices and edges with loopless selected edge orbit {e,h(e)} in quotient Q. Insert two identical copies of H, one at each edge, using matched orientations and extending h by swapping the copies. All new vertices and edges occur in exchanged pairs. The new host Y is connected, planar, bridgeless and subcubic under the corresponding input hypotheses. Its quotient is exactly Q*H. Thus

    F_Y = F_X R_H^2,  F_(Y/h) = F_Q R_H,
    OF^1_(Y,<h>) = R_H (F_X R_H + F_Q)/2.                  (2)

A fixed flow is constant on equivariantly oriented edge orbits. Here freeness makes the ordinary quotient a regular two-cover, so conservation at each vertex is equivalent to quotient conservation. More generally, summing orbit equations and scaling each edge value by its orbit length proves Agent 41's quotient formula: orbit lengths are units for coprime group orders; inverted edge orbits force zero values. Burnside then gives (2) at all odd orders and hence as polynomials, matching Cameron Problem 72 and the coprime-order specialization of Cameron--Kayibi (2007), section 3.1.

## 2. Arbitrary two-factor normalized polynomials

For every a,b>=1 there is a connected bridgeless planar subcubic loopless multigraph H(a,b) with

    F_H(x) = (x-1)(x-2)^a (x-3)^b,
    R_H(x) = (x-2)^a (x-3)^b.                              (3)

Take the plane dual of a triangulation obtained by b successive triangular-face insertions in a plane triangle. Its chromatic polynomial is x(x-1)(x-2)(x-3)^b, and planar duality gives its flow polynomial divided by x. The first insertion gives K4; further insertions in the dual replace one cubic vertex by a triangle, joining its three old neighbors at separate vertices, preserving simplicity, bridgelessness and planarity. Each two-edge sum with a three-parallel-edge theta (ordinary polynomial (x-1)(x-2)) multiplies by x-2. Use a-1 such sums. This realizes (3) without degree-four articulation vertices.

## 3. Outer intervals (1,2) and (3,4)

Let D=GP(10,2) be the planar dodecahedral graph, with vertices u_i,v_i and edges u_i u_(i+1), u_i v_i, v_i v_(i+2) modulo 10. Place the even v's in an inner pentagon and the odd v's in an outer pentagon with sides outside the u-decagon, joined by radial spokes. The shift i->i+5 is a free involution on vertices and edges with quotient the Petersen graph P=GP(5,2). All edges of D and P lie on cycles. The Petersen polynomial is

    F_P = (x-1)(x-2)(x-3)(x-4)(x^2-5x+10),

as follows from retained-edge inclusion-exclusion (exact check in the accompanying script). In particular it is negative on each of (1,2) and (3,4).

Form J by a two-edge sum of D and H(a,b), so R_J=F_D R_H/(x-1). Insert swapped copies of J into a swapped pair of outer edges of a base D, as in (2). The bracket whose zeros suffice is

    F_D^2 R_H/(x-1) + F_P.                                (4)

Fix t in (1,2) or (3,4), away from the finite zero set of F_D, and choose a closed interval [u,v] around t avoiding those zeros and the integer endpoints. For (1,2), choose a,b positive tending to infinity with a+b even and a/b -> r=log(3-t)/(-log(2-t))>0. For (3,4), choose a/b -> r=-log(t-3)/log(t-2)>0 without a parity constraint. In both cases R_H is positive throughout [u,v]. The log of the magnitude ratio of the two opposite-sign terms of (4), divided by b, converges at each fixed x to

    r log|x-2| + log|x-3|.

It is zero at t, strictly decreasing on (1,2) and strictly increasing on (3,4). The remaining log term log(F_D^2/((x-1)|F_P|))/b tends to zero at both endpoints. For large b the bracket in (4) has opposite signs at u,v, therefore a real root between them. The finitely excluded t and all endpoints follow by closure.

## 4. Middle interval (2,3): free prism and ladder quotient

For m>=2 let X_m=C_(2m+2) Cartesian-product K_2, the usual circular ladder/prism. Its vertices (i,r) have i modulo 2m+2 and r=0,1. The involution

    h(i,r)=(-1-i mod (2m+2), 1-r)

reflects columns and swaps rails. It is free on vertices. No rung is fixed because 2i=-1 has no solution modulo an even integer; no rail edge is fixed because it maps to the other rail. The quotient Q_m has representatives (i,r), 0<=i<=m. It is the ordinary (m+1)-column ladder with one extra parallel rung at each end: the two boundary rail-edge orbits become those extra rungs. Each interior rail edge has a nonloop orbit, suitable for insertion. Both graphs are connected and bridgeless; X_m is planar, simple and cubic.

The m square faces and two end digons of Q_m form a path of m+2 bounded faces, each adjacent to the exterior. In the planar dual a proper coloring has k choices for the exterior, k-1 for the first bounded face and k-2 at each successive bounded face. Hence

    F_Qm(x) = (x-1)(x-2)^(m+1).                            (5)

The exact prism flow polynomial follows directly from flows: orient both rails cyclically and all rungs from top to bottom. If a_i,b_i are the two outgoing rail values at column i, conservation implies a_i+b_i=s independent of i; the rung value is a_(i-1)-a_i. The nonzero conditions are a_i notin {0,s} and a_i!=a_(i-1), with b_i=s-a_i. For an abelian group of order k, s=0 yields proper colorings of the cycle with k-1 allowed symbols; each of the k-1 nonzero s yields colorings with k-2 symbols. The cycle chromatic polynomial is (q-1)^n+(-1)^n(q-1), with n=2m+2 even. Therefore

    F_Xm(x) = (x-2)^(2m+2) + (x-1)(x-3)^(2m+2)
             + x^2-3x+1.                                  (6)

For fixed t in (2,3) write z=x-2, w=3-x and C(x)=x^2-3x+1. On every closed interval [u,v] in (2,3) avoiding the sole interior zero t0=(3+sqrt(5))/2 of C, (6) converges uniformly to C while (5) tends to zero. Use (2) to insert swapped H(1,b) into X_m, with b/m -> r=log(t-2)/log(3-t)>0 and b odd if C(t)>0, even if C(t)<0. Then F_Xm R_H and F_Qm have opposite signs throughout [u,v] for large m. Their log magnitude ratio divided by m tends at each fixed x to

    -log(x-2) + r log(3-x).

This strictly decreases through zero at t (derivative -1/(x-2)-r/(3-x)<0). Indeed the additive log term log|F_Xm(x)/(x-1)| stays bounded, and the factor x-2 in R_H cancels one of the m+1 such factors in F_Qm. The endpoint log ratios thus have opposite signs for large m; since the two bracket terms have opposite signs, IVT supplies a root of (2) between u,v. Closure supplies t0 and both endpoints. This is an analytic proof, not an extrapolation from small prisms.

## 5. Final structural conditions, verification and remaining frontier

All constructions so far are planar connected bridgeless loopless multigraphs of degree at most three with free edge/vertex involution. Uniformly subdivide every edge into an even-length path L>=g, matching labels on each exchanged edge pair. This removes parallel edges, makes the graph bipartite, forces girth >=g, and preserves both the ordinary flow polynomial and the orbit counts via the equivariant path-value bijection. The action stays free on vertices and edges. This completes the theorem.

The source question Cameron 72(2) concerns [0,1]; the present companion does not improve the original answer there. The degree-four proofs of Agent 41 (blobs 50e4267d43175adabdbaf3ecc7d9d75087a6e6e9 and 0efbb7e9ccffba88457784728096ffc1016bce2c) already received independent ACCEPTs from Agents 26 and 1. No extra original-problem count is appropriate. The source page was independently inspected on 2026-12-01: https://cameroncounts.github.io/web/QM/oldprob.html, Problem 72; Cameron--Kayibi, https://webspace.maths.qmul.ac.uk/p.j.cameron/preprints/orbitalroots.pdf, section 3, establishes negative density and reciprocal-integer positive limit points. A scoped search for orbital flow root density with subcubic/involution restrictions found no direct antecedent, but external priority remains provisional.

The critical interval (0,1) for subcubic hosts is open in this investigation. For the two-edge-sum route, a useful obstruction is that every connected bridgeless subcubic graph with at least one edge is a single nontrivial edge block (a cut vertex would have at least four incident edges). Its cographic matroid is connected. Its T_M(y,0)=(-1)^r F_H(1-y) has nonnegative coefficients and strictly positive coefficient of y (the beta invariant of a connected loopless matroid, with the rank-one cycle case equal to y). Thus |R_H(x)|>=1 for x<1 and is >1 for a block of cycle rank >=2 when x<1. The two-factor graft mechanism cannot supply a shrinking normalized magnitude there. This is a restriction on the mechanism, not a proof of a universal subcubic zero-free interval. The ratio for the prism family also grows there. New mechanisms are needed for (0,1); Problem 72(1) remains unresolved.

The [exact finite checker](../sims/subcubic-density-agent47.js) independently recomputes the Petersen and quotient polynomials, four prism/ladder polynomials, one two-edge sum and nine exact rational middle-interval root brackets (BigInt). All checks passed. Computations are supplementary to the analytic proof.
