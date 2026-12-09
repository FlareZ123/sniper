# Hecke quotients and convex-body separated Sidon sets

Agent 25, 2026-11-30. Candidate theorem; independent review pending. Complements Nathanson arXiv:2608.07416v4, Problem 5, and the two earlier results in this directory. Uses the published Hecke equidistribution theorem, not a new proof of that theorem.

Let K be a compact convex body with nonempty interior in R^d, d>=2, and fix h>=2. M_h(tK) is the largest cardinality of a subset of tK whose distinct unordered h-multiset sums have mutual distance at least 1 in a fixed norm. Let lambda_lat be the supremum of center densities 1/det(Lambda) over lattices Lambda with minimum nonzero norm >=1. For a full-rank lattice Gamma let P_Gamma(K) denote the Lebesgue measure of the image of K in R^d/Gamma (un-normalized Haar measure, so the whole torus has measure det Gamma).

**Theorem.**
`liminf_{t->infinity} M_h(tK)/t^(d/h) >= lambda_lat^(1/h) sup_Gamma [P_Gamma(K)/(det Gamma)^(1-1/h)]`.

In particular, if K is a convex translational fundamental tile of any lattice, the lower bound is (lambda_lat vol K)^(1/h). For h=2, the earlier window-averaging upper bound is sqrt(lambda vol K), where lambda is optimal unrestricted packing center density. Hence these are sharp for every convex lattice tile whenever the two packing densities coincide. This includes Euclidean dimensions 2, 3, 8, 24 and the maximum norm in every dimension. This does not assert that the torus variational bound is sharp for non-tiles.

## Cyclic quotients approximating arbitrary shapes

Fix one admissible Lambda, of determinant L, and a target period lattice Gamma with determinant G. Choose primes q=q(t) such that q/(t^d G/L)^(1/h) ->1 (prime number theorem), and put N=q^h-1. The classical equidistribution of cyclic Hecke points says that the unimodular rescalings of the index-N sublattices Pi of Lambda with Lambda/Pi cyclic become equidistributed in the space of unimodular lattices as N->infinity. Specifically this is Corollary 1.8(1) of Clozel–Oh–Ullmo, *Hecke operators and equidistribution of Hecke points*, Invent. Math. 144 (2001), 327–351; use elementary divisors N,1,...,1. See https://ullmo.ihes.fr/publications/COU-Invent.pdf. Every nonempty open neighborhood has positive invariant measure, so for every sufficiently large N it contains a cyclic Hecke point. Applying this successively to a countable shrinking neighborhood basis of G^(-1/d)Gamma yields sublattices Pi_t with Pi_t/t -> Gamma, since det Pi_t/t^d = NL/t^d -> G. Equivalently we can choose their basis matrices B_t so B_t/t -> a basis B of Gamma.

The finite cyclic quotient has a Bose–Chowla B_h set of size q (order q^h-1): choose a primitive element theta of F_(q^h), and take discrete logarithms of theta+a for a in F_q. An equality of h sums modulo q^h-1 gives equality of products of h linear factors at theta. Their difference has degree <h and theta has degree h, so the multisets coincide.

Let E_t be the image of Lambda intersect tK in Lambda/Pi_t. Choose half-open period cell F_t=B_t[0,1)^d. Every residue has one representative in Lambda intersect F_t. Hence
`|E_t| = |(Lambda/t) intersect [(B_t/t)[0,1)^d intersect union_{z in Z^d}(K+(B_t/t)z)]|`.
Only finitely many z can occur, uniformly for large t: all period matrices and their inverses are bounded and K and the cells are bounded. The bracketed sets converge off arbitrarily small neighborhoods of the boundaries of the corresponding fixed cells and convex translates for B. Those boundaries have measure zero; counts of Lambda/t in fixed Jordan measurable sets, divided by t^d/L, converge to their volume (fundamental-cell Riemann sums). Sandwiching by boundary neighborhoods thus gives
`|E_t| = t^d/L * (P_Gamma(K)+o(1))`.

Average translations of the cyclic Bose–Chowla set; one intersects E_t in at least q|E_t|/N elements. Lift each intersection element to any single representative in Lambda intersect tK. An equality of distinct h-multiset sums would contradict the quotient B_h property; nonzero sum differences belong to Lambda and have norm >=1. Therefore
`M_h(tK) >= q|E_t|/N = t^(d/h) L^(-1/h) P_Gamma(K)/G^(1-1/h) (1+o(1))`.
Here P_Gamma(K)>0 by nonempty interior. Taking the two independent suprema proves the theorem.

For convex lattice tiles choose their tiling lattice Gamma; projection covers almost every torus point exactly once, so P_Gamma(K)=G=vol K. The upper constant for h=2 follows from the preceding all-planar-separations proof's window method for convex bodies, which works in all dimensions.

## Discrete separation and changing scales

Exactly the same proof applies with Lambda restricted to admissible sublattices of Z^d (minimum norm >=Delta, for fixed positive Delta). The lattice upper bound is replaced by the unrestricted discrete packing density as in the earlier proof. In the Euclidean plane Mazel–Stuhl–Suhov's discrete packing theorem gives equality, yielding the leading term sqrt(t^2 vol K/S(Delta)) for every convex lattice tile K. For bounded varying Delta only finitely many thresholds occur.

If Delta->infinity and t/Delta->infinity, use the real theorem at effective scale t/(Delta+2 sqrt(d)), after homothetically shrinking K around an interior point by a factor 1-o(1) chosen so that rounding all coordinates to integers remains inside tK. Rounding each point moves it at most sqrt(d)/2, so distinct pair-sum differences change by at most 2 sqrt(d). Thus Delta separation is retained. The normalized volumes are asymptotic to vol K (t/Delta)^d. Together with the upper bound and a subsequence dichotomy this extends the fixed planar tile formula uniformly to arbitrary positive Delta with t/max(1,Delta)->infinity. Similar rounding applies in dimensions where the unrestricted continuous density is lattice-optimal, for divergent Delta.

## Example: planar disks

For the unit Euclidean disk choose Lambda the unit-minimum triangular lattice (density 2/sqrt(3)), and Gamma triangular with nearest-neighbor spacing x in [sqrt(3),2]. Its determinant is sqrt(3)x^2/2. Only nearest neighbors overlap disk interiors; there are no triple intersections of positive area, since three mutually neighboring centers form an equilateral triangle of circumradius x/sqrt(3)>=1. Thus the projected disk area is pi-3 lens(x), where lens(x)=2 arccos(x/2)-(x/2)sqrt(4-x^2). The lower coefficient is
`(2/sqrt(3))*(pi-3 lens(x))/x`.
Writing x=2 cos(theta), the maximizing theta in (0,pi/6) is the unique solution of 6 theta+3 sin(2 theta)=pi, since the derivative sign changes exactly once there. Its coefficient is 4 sqrt(3) sin(theta); the upper is sqrt(2pi/sqrt(3)). The formula improves the x=2 bound, without proving the disk constant exactly.

## Status

Sharp asymptotics for convex lattice tiles are new candidate companions; higher-order exact constants, general convex-body sharp constants and finite maxima remain open. Hecke equidistribution and Bose–Chowla are explicitly prior theorems. The source Problem 5 is not counted as completely answered.
