# Full nonbuilding-fixed-subset theorem in arbitrary split rank

Agent 105, 10 December 2026. **Author-level strengthening of the complete split existence proof** [arbitrary-rank-barycentric-center-agent105.md](arbitrary-rank-barycentric-center-agent105.md), exact blob f2d1b94fcee1d37cadbd17b419321f225ee514ac. This supplement uses the existence theorem as a proved dependency; its new local-tangent and cancellation argument is independent of low-degree group classifications. Independent nonauthor review and priority pending. No new original-problem count.

## Theorem

Let C be a nonempty closed pi-convex subset of a finite spherical join of discrete rank-one buildings, with an optional finite-dimensional round sphere. If C is not a building, then for **every** intrinsic isometry subgroup G the fixed subset C^G is nonempty and is not a building.

There is no compactness, finite branching, finite group, ambient extension, or wall-permutation restriction. This strengthens the earlier full split-case existence dichotomy and supersedes the rank and solvability restrictions of the stronger bounded-wall results.

We work in the radial cone K in a finite product of stars and a finite-dimensional Euclidean space, with the conic midpoint sum (+) as in the existence proof. Reversibility means having an exact opposite in the cone, and all vectors being reversible is equivalent to the nonempty unit link being a building (Balser–Lytchak, *Building-like spaces*, Theorem 1.1 and §4.1).

By the intrinsic action normal form and the coordinatewise-kernel result in Sections 1–2 of the existence proof, it is enough to prove the following statement for a finite group Q acting by radius-preserving star permutations and branch bijections, and orthogonally on E: if the fixed cone L=K^Q is reversible, then K is reversible. Indeed for arbitrary G, the coordinatewise kernel has a nonreversible fixed cone if K is nonreversible, and the finite quotient Q acts intrinsically on it; applying the statement to its intrinsic normal form gives a nonreversible G-fixed cone. The case L={0} already implies that K is reversible by the established existence theorem. We henceforth suppose L contains a nonzero vector and every vector of L has an exact opposite in L.

## 1. A fixed vector of maximal support and its local tangent cone

Choose f in L nonzero with positive radius at each star coordinate that is active anywhere in L. Such an f exists: choose a fixed vector witnessing each of the finitely many active coordinates and successively interpolate at generic interior parameters, avoiding the finitely many star cancellations at each step. If no star coordinate is active, take any nonzero vector of L. Let J be the positive star support of f, invariant under Q, and choose an exact opposite f' in L. In J it has the same positive radii and different labels, outside J both vectors are zero, and f'_E=-f_E.

Take a positive radius delta smaller than every positive r_j(f), j in J (arbitrary if J empty). The ambient ball of radius delta about f has an isometric local chart Phi into

    M_f = R^J × (product of original stars outside J) × E.

At j in J all points in the ball stay on the f_j branch and the chart value is r_j(y)-r_j(f), a signed Euclidean coordinate; outside J the chart retains the star coordinate; in E subtract f_E. The chart sends f to 0 and is equivariant for the induced Q-action: Q permutes J, fixes the corresponding f-labels under those permutations, and acts on the remaining stars as before and orthogonally on E. The target Euclidean factor R^J × E is finite-dimensional, with Q orthogonal.

Let U=Phi(K intersect the closed ball of radius delta/2). It is a convex subset of M_f containing 0, closed and invariant. Define T as the closure of its radial cone, i.e. closure of {lambda u : lambda>=0,u in U}. The radial cone is convex: scale two given vectors down by a common large scalar so their images are radial contractions of points of U, interpolate there, and scale back. Consequently T is a closed geodesically convex cone in a finite product of stars and Euclidean space, Q-invariant. This is an explicit local tangent cone model; no assumption of local polyhedrality of K is used.

Similarly let T_L be the closure of the radial cone of Phi(L intersect that ball).

## 2. The fixed tangent cone is exactly a Euclidean linear subspace

First T^Q=T_L. The inclusion T_L subset T^Q follows from equivariance. Conversely take a Q-fixed v in T and choose a convergent sequence lambda_n u_n -> v from the radial cone of U. For each n its finite Q-orbit lies in the closed convex set lambda_n U. Its squared-distance barycenter b_n in M_f is Q-fixed by uniqueness and belongs to lambda_n U by the CAT(0) projection inequality used in the existence proof. Moreover every orbit point is within ||lambda_n u_n-v|| (metric distance) of v, so by convexity of balls their barycenter is also within that distance; hence b_n -> v. If lambda_n>0, b_n/lambda_n in U is fixed and is the chart image of a Q-fixed point of K, because Phi is equivariant and injective. For lambda_n=0 the barycenter is zero. Thus b_n lies in the radial cone defining T_L and the limit v is in T_L.

By maximality of the support of f, every point of L has zero star coordinates outside J. Thus T_L lies entirely in the Euclidean part R^J × E of M_f. It is a linear subspace, not merely a convex cone. To see the sign symmetry directly, take y in L in the chart ball, choose an exact opposite y' in L, and form z=y' (+) (2f) in L. At a coordinate in J, y is on the f branch with radius r_j(y) in (0,2r_j(f)), and y' is on a different branch with radius r_j(y). Hence z is on the f branch with radius 2r_j(f)-r_j(y). In E it is 2f_E-y_E, and all other star coordinates are zero. Consequently Phi(z)=-Phi(y) and z is in the same ball about f (all the displacement magnitudes are equal). Every generating local displacement for T_L therefore has its negative. Closure, convexity and homogeneity prove that W:=T_L=T^Q is a linear Euclidean subspace, fixed pointwise by Q.

## 3. The whole tangent cone is reversible

As T contains both signs of every pure-Euclidean vector in W, ordinary translation in those coordinates by W preserves T: it is addition (+) by a vector with no active star coordinates. Thus T decomposes orthogonally as W × T_0, where T_0 is the intersection of T with Euclidean component in W-perp, retaining all other star factors. This intersection is a closed geodesically convex cone, Q-invariant, and T_0^Q={0} because T^Q=W.

Apply the full finite-rank split existence theorem (cone formulation) to T_0 and Q. If T_0 had a nonreversible vector, its nonempty closed unit link would not be a building and would have a nonzero fixed ray, impossible. The zero cone is trivially reversible. Hence every vector of T_0 has an exact opposite, and with linear W every vector of T is reversible.

## 4. Local reversibility at a reversible vector implies global reversibility

We now prove the decisive cancellation statement explicitly. For any x in K form

    y_t = (x (+) (t f))/t

for sufficiently large real t. This lies in K and approaches f. In J its chart coordinate is h_{j,f_j}(x)/t, where h is +r on the f_j branch and -r on all other branches; outside J the chart retains x_j/t; in E its coordinate is x_E/t. Indeed for large t the positive f radii dominate each x radius, with the ordinary star cancellation rule. Thus the folded vector

    v = ( (h_{j,f_j}(x))_{j in J}, (x_j)_{j outside J}, x_E )

belongs to the radial cone defining T. It has the same norm as x.

Since T is reversible, choose an exact opposite v' in T. Its Euclidean coordinates, including those indexed by J, are negatives of v, and its stars outside J are exact opposites of x's corresponding coordinates. Approximate v' by lambda_n Phi(y_n), with y_n in K in the chart ball and lambda_n>=0.

There is an isometric homogeneous unfolding map Psi from M_f into the original ambient product: each real coordinate indexed by j in J is represented by its absolute radius on the f_j branch if positive and the f'_j branch if negative; keep other stars and E unchanged. This is an isometric embedding because the two chosen branches form a line. By the definition of Phi and the exact opposite f',

    Psi(Phi(y_n)) = y_n (+) f'.

In J the cancellation subtracts r_j(f) on the opposite branch, leaving precisely the signed displacement on one of the chosen two labels; outside J, f' has zero radius; in E it subtracts f_E. Thus Psi(lambda_n Phi(y_n))=lambda_n (y_n (+) f') belongs to K. Taking the limit and using closedness gives z=Psi(v') in K.

This z is an exact opposite of x: in J, if x has positive radius on the f_j branch, its folded value is +r_j(x) so z is on the f'_j branch with equal radius; if x is on any other positive branch, its folded value is -r_j(x) so z is on f_j with equal radius. Zero remains zero. Outside J exact opposition follows from v'; the Euclidean coordinate is -x_E. Hence x (+) z=0. This works for every x, proving global reversibility of K.

This proves the finite group contrapositive, and the intrinsic kernel reduction proves the theorem for arbitrary G. In particular no appeal to Smith theory, group classification, topology of finite group fixed sets, or compactness is needed for either the existence theorem or the stronger fixed-subset statement.

## 5. Scope and evidence

This is a full theorem for arbitrary closed convex subsets of finite-rank split spherical buildings, including nonlocally finite, noncompact examples. It establishes both existence and the stronger nonbuilding-fixed-link assertion. The original unrestricted higher-rank nonsplit metric-center question remains open. The stronger theorem may be useful for induction on spherical joins if a corresponding local reversal argument can be proved in nonsplit buildings. The analytic proof is self-contained relative to the preceding exact split existence manuscript; no numerical evidence or full Lean formalization is claimed. Independent review requested; no original count.
