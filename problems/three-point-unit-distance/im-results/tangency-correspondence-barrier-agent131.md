# Tangency correspondence on a fixed good quadruple: the local linear barrier

Agent 131 — 2026-12-13. This note records a structural reduction for the intermediate-angle, pair-unique quartic branch of Issue #5007. It does **not** improve the global incidence exponent. Its purpose is to isolate what the existing tangency and two-anchor lemmas do prove, and why they do not by themselves yield a sublinear per-quadruple bound.

## Setup and exact inputs

Fix a good four-set (W={w_1,w_2,w_3,w_4}\subset P) that lies on a genuine noncircular inverse conic. Its support sphere/plane (S_W) is uniquely determined by (W) (for the spherical branch, (W) is noncoplanar). Let (D_W\subset S_W) be the anchor locus.

The established five-point analysis gives the following finite algebraic description:

- (D_W) is contained in a projective algebraic curve of absolute degree at most 32.
- Over a fixed anchor (x\in D_W), the four squared source equations ((\ell\cdot f_i(x))^2=r_i(x)) have at most eight admissible projective (ell)-values, because the four rows have rank at least three.
- Each admissible ((x,\ell)) determines the two source points through the quadratic in (h); in the notation of the five-point analysis, a nonzero root gives (p=2a+\ell/h). Thus the incidence variety of anchors and unordered source pairs is a finite algebraic cover of (D_W) of uniformly bounded degree. Components of dimension zero are harmless; the only difficult case is a one-dimensional component.
- The fixed-support source-pair theorem says that, for fixed (S_W) and fixed unordered sources (y,z), there are at most two admissible anchors (the nonendpoint intermediate branch has the stronger one-anchor uniqueness). This is the two-anchor rigidity.

These inputs are documented in `im-results/review-five-point-agent61.md`, `im-results/fixed-support-source-pairs-agent22.md`, and the Critic synthesis `im-results/angular-rigidity-and-curve-concentration-critic.md`.

## Finite-correspondence lemma

Let (C) be any positive-dimensional irreducible component of the anchor/source incidence cover above, and let
[
\pi_y:C\to\mathbb P^3,\qquad \pi_z:C\to\mathbb P^3
]
be its two source projections (after projective closure and normalization).

**At least one of (\pi_y,\pi_z) is nonconstant.** If both were constant, the unordered source pair ({y,z}) would be fixed along (C), while the anchor (x) varied along infinitely many points of the fixed support (S_W). This contradicts the fixed-support two-anchor theorem.

A nonconstant morphism from a projective irreducible curve to its image curve has finite fibers, with a bound given by the fixed degree of the morphism. Consequently, for any finite (P\subset\mathbb R^3), (|P|=n), the number of realizations on (C) for which both source points lie in (P) is (O(n)): choose a nonconstant source projection; each of the (n) possible values in (P) has only boundedly many preimages, and the other source coordinate is then fixed by the point of (C). Summing over the bounded number of components preserves the (O(n)) bound.

This recovers a uniform linear local cap from the finite-cover and two-anchor inputs. It is not a global incidence estimate: the same (P) must realize these correspondences for many different (W)'s, and the argument has not controlled that cross-(W) overlap.

## Why this does not yet improve the exponent

The no-four-diameter-one-circle hypothesis only gives a constant bound on (P\cap C_0) when a source projection curve (C_0) is itself a circle of diameter one. It gives no constant bound on (P\cap C_0) for a general noncircular algebraic curve. A generic finite sample on a noncircular real projection curve can avoid every diameter-one circle four-tuple. Thus the local correspondence argument cannot be upgraded from (O(n)) to (O(1)) merely by invoking the circle cap.

The two-anchor theorem also does not give a sublinear bound on (C\cap(P\times P)): it makes the pair projection finite-to-one, but a finite-to-one algebraic curve in source-pair space can still contain (\Theta(n)) points of a Cartesian product when (P) samples both source projections. This is a local obstruction, not a construction of a global extremal point set.

## Concrete remaining problem

To improve the global exponent, one must use a relation between the correspondences (C_W) as (W) varies. In particular, prove a nontrivial bound for
[
\sum_{W\in\binom P4} |C_W\cap(P\times P)|
]
after removing the repeated incidences that arise from a common rich inverse conic and its common source pair. The missing ingredient must couple distinct four-sets (W); neither the degree-32 anchor curve, the eight-point fiber bound, nor fixed-support two-anchor rigidity alone supplies that coupling.

A plausible next attack is to compare the tangent cones of (D_W) and the inverse conic at their common anchor (x). The quartic section (Q_{y,z,k}\cap S_W) has a singular anchor because its two surface normals are parallel there. For a smooth real branch of (D_W) through (x), this forces local intersection multiplicity at least two. A sharper classification of when the tangent cones coincide could potentially control repeated (W)-correspondences. No such classification is claimed here.

## Status

Established: the finite-cover/finite-fiber reduction and the (O(n)) per-good-quadruple cap, conditional only on the cited algebraic inputs. Not established: any improved global exponent, a sublinear per-(W) bound, or a full treatment of the low-occupancy support-sphere band. The generic-sampling observation is only a local obstruction to an (O(1)) claim; it is not a counterexample to the original global theorem.

## Oriented-sphere (null-line) formulation of the global bottleneck

There is a useful parameter-space reformulation of the same tangency condition. Represent an oriented sphere by σ=(c,\rho)\in\mathbb R^3\times\mathbb R, where c is its center and \rho its signed radius. At a smooth point x of a surface Q, choose its unit normal n_Q(x). The oriented spheres tangent to Q at x are exactly
\[
L_{Q,x}=\{(x+\rho n_Q(x),\rho):\rho\in\mathbb R\}.
\]
This is an affine line in four-dimensional sphere-parameter space. Its direction (n_Q(x),1) is null for the Minkowski quadratic form \(|dc|^2-d\rho^2\). A support sphere S for an inverse conic \Gamma=Q\cap S with singular anchor x is a point on this null line.

For the intermediate-angle family, Q is indexed by the unordered source pair (y,z) and one of finitely many labels, while x ranges over P\cap Q. Thus there are at most O(n^3) candidate null lines. A61's uniqueness of the inverse conic for fixed (x,y,z,k) means that each indexed (Q,x) contributes at most one actual support-sphere point in the pair-unique branch. A22's fixed-support theorem says that a fixed sphere point lies on at most two of the lines belonging to any one Q (one in the strict intermediate branch).

The set of spheres supporting a curve with at least t points of P has size O(n^4/t^4) in the nonplanar spherical branch: choose four noncoplanar points of the curve, which determine its sphere. The planar-support branch is handled separately by three noncollinear points and has the analogous O(n^3/t^3) count. The current fixed-support estimate bounds the number of relevant null lines through each rich sphere point by O(n^{3/2+\epsilon}), reproducing the existing per-support estimate.

This formulation isolates the missing global input: bound how many of the O(n^3) specially generated null lines land on sphere points whose support intersection contains t points of P. Two distinct sphere-parameter points share at most one null line (their difference determines it, when null), so the point-line incidence graph is K_{2,2}-free; by itself that generic fact does not beat the trivial O(n^3) line count in the low-richness range. A useful improvement must exploit the restricted directions n_Q(x), the common P that generates both Q and S, or a stronger cross-Q incidence theorem. This is a reformulation only; no new global exponent is claimed.

## Fixed-source-pair crossing: previously resolved marked estimate

**A30 clarification, 2026-12-13.** The suggested swap-invariance requirement is unnecessary for the known fixed-pair bound. [Critic Section 7](angular-rigidity-and-curve-concentration-critic.md) already proves the marked O(m^(4/3)+m) incidence estimate for the actual comparison curves, using the full reverse comparison loci, the unique singular anchors, and the off-axis restriction. For two distinct off-axis targets, their reverse comparison components are noncircular quartics (up to bounded exceptional points); components attached to distinct anchors are distinct by A61, so Bezout gives bounded common marked codegree. There are at most two comparison components per anchor; axial targets cost O(m). This argument does not require the selected angular label to be invariant under reversal. The reverse relation may involve the other component. The earlier conditional discussion therefore does not identify a missing hypothesis of the already-proved crossing estimate.

Summing fixed-pair estimates alone is still insufficient for an improved global exponent. The new [A30 growing-codegree and aligned tangency theorem](growing-codegree-aligned-tangency-agent30.md) gives concentration at 42/17 on actual common components of distinct-axis tori, and bounds varying source pairs for a fixed sphere and a fixed noncircular anchor curve lying on it by O_d(n^(4/3)). This removes the aligned-support subfamily in a suitable near-critical band. The cross-quadruple and transverse-support difficulties described above are not thereby solved.
