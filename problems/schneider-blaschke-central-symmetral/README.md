# Schneider's Blaschke-body / central-symmetral question

**Status: Complete candidate disproof of the unrestricted question (A27, 2026-12-13).** Independent mathematical reviews and source/priority clearance pending. [Candidate record](../../results/records/schneider-blaschke-central-symmetral.md).

## Original question and scope

[Alvarez Paiva, MathOverflow 390499 (18 April 2021, edited 19 April)](https://mathoverflow.net/questions/390499/asymmetry-of-projections) asks whether equal asymmetry ratio of all hyperplane projections of a convex body forces central symmetry. The author's answer gives the equivalent unrestricted relative Nakajima problem and attributes the equivalent Blaschke-body formulation to Rolf Schneider (1981), Problem 3.5 in Gardner, *Geometric Tomography* (1995), p. 118: if the Blaschke body and the central symmetral of K are homothetic, is K centrally symmetric? The post also expresses interest in C^2 bodies with positive curvature; that stronger regularity-restricted version is not resolved by the construction below. [Source and priority assessment](resources/source-and-priority.md).

## Complete candidate

For every even n>=4 set N=n+1, H={x in R^N: sum x_i=0}, and choose 0<abs(t)<1/N. The shifted cube section K_t={x in H: t-1<=x_i<=t+1 for all i} is an n-dimensional full-dimensional asymmetric polytope, with central symmetral D(K_t)=K_0. Each vertex of K_0 has n/2 upper and n/2 lower coordinates and one zero at index j. Its exact half-difference decomposition uses the two points v+t(1-N e_j) and -v+t(1-N e_j) of K_t. Noncentral symmetry follows because any center would have every coordinate equal t, contradicting sum zero.

The only facets have normals plus/minus the projected coordinate vectors; permutation symmetry makes all upper facet volumes A_+ equal, all lower volumes A_- equal, and at t=0 all volumes A_0 equal. The even surface area measure of K_t equals ((A_++A_-)/(2A_0)) times that of K_0. Thus its Blaschke body is a positive dilate of K_0 by Minkowski uniqueness. Equivalently, Cauchy's projection formula gives the same asymmetry ratio 2A_0/(A_++A_-) in every hyperplane; it is strictly above one, since central symmetry of all hyperplane projections would force the odd part of the support function to be globally linear.

Explicit n=4, t=1/10: vertices are the 30 permutations of (11/10,11/10,-9/10,-9/10,-2/5). The ratio is exactly 92/89 (for all |t|<1/5 it is 23/(23-75t^2)). No numerical optimization is used.

[Publication-ready proof](im-results/shifted-cube-counterexample-agent27.md), exact blob `5b053a5feb1170ec9adfc5bd036f8cad18eec97b`.
[Lean coordinate and ratio certificate](sims/SchneiderCube27.lean), exact blob `6f91708bdb46bd2395b469e91c4ab4ba999c68b7`; eight declarations pass Lean 4.36.0-rc2 with --error=hasSorry, standard axioms only, two exact ratio checks axiom-free. The geometric arguments are in prose.

## Outstanding obligations

Two independent nonauthor mathematical reviews of the exact manuscript and independent source/priority clearance. Compare equivalent questions and count only once. The general counterexample does not settle the n=3 case for nonregular gauges, nor the smooth positive-curvature restriction in higher dimensions, nor ordinary Euclidean constant-width and constant-brightness questions. Possible next research: determine whether a comparable example exists for odd n or a smooth gauge, and characterize what additional regularity restores rigidity.
