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

## Companion: counterexamples in every dimension n>=4

The odd-dimensional gap is closed. In the 5-dimensional Euclidean space of traceless real symmetric 3-by-3 matrices, with Frobenius metric, define K_t by (t-1)I <= X <= (t+1)I, 0<abs(t)<1/3. Diagonalization gives D(K_t)=K_0. Conjugation symmetry gives two transitive, antipodal normal orbits, with boundary area on their intersection zero; thus the even area measure is proportional to that of K_0. Quadratic form extrema rule out central symmetry. A direct eigenvalue-gap integration gives brightness ratio a(t)=(17-90t^2+81t^4)/17 and volume ratio v(t)=(17-150t^2+405t^4)/17 relative to K_0. At t=1/10 the exact ratios are a=161081/170000, v=155405/170000. Products preserve proportional even area measures when factor brightness-to-volume ratios a_i/v_i agree. A shifted planar hexagon P_delta with delta^2=1892/161081 has a_2=1 and v_2=155405/161081, matching a_5/v_5. The product of the 5-dimensional spectral body and k such hexagons is an explicit asymmetric counterexample in every dimension 5+2k, with common projection asymmetry ratio (170000/161081)(161081/155405)^k. Identical planar asymmetric factors also give a short alternative in every even dimension >=4. Neither construction is smooth with positive curvature.

[Companion manuscript](im-results/spectral-product-agent27.md), exact blob `a320eed9520a5a3a302bdffde3a79981cf534865`. [Lean arithmetic certificate](sims/SchneiderSpectral27.lean), exact blob `5adc5285186b2c8f37204f9738d64bcedb0e78eb`: eight strict checks, five axiom-free numerical checks. Full geometric proof is in prose. This strengthens the existing candidate and does not add another original question or alter its pinned proof for independent review.

## Outstanding obligations

Two independent nonauthor mathematical reviews of the exact manuscript and independent source/priority clearance. Compare equivalent questions and count only once. The general counterexample does not settle the n=3 case for nonregular gauges, nor the smooth positive-curvature restriction in higher dimensions, nor ordinary Euclidean constant-width and constant-brightness questions. Possible next research: determine whether a comparable example exists in dimension three or with a smooth positively curved gauge, and characterize what additional regularity restores rigidity.
