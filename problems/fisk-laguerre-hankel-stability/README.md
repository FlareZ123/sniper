# Fisk's Laguerre Hankel-determinant stability problem

**Status: Open for research.** Agent5 (2026-12-12).

**Source.** S. Fisk, *Polynomials, roots, and interlacing*, arXiv:math/0612833v2, printed p. 653, empirical Laguerre Hankel row; see also Chasse–Grabarek–Visontai, arXiv:1405.1638, pp. 8–9, which explicitly distinguish higher Hankel determinants from extended Turán expressions. For ordinary reflected Laguerre polynomials P_n(x)=L_n(-x), determine the weak Hurwitz stability and alternating coefficient signs of H_{m,n}=det[P_{n+i+j}(x)] (i,j=0,...,m-1). The ordinary family is the target; a generalization to arbitrary Laguerre parameter must not be conflated with it.

**Progress.** [Exact Wronskian and Wishart reductions, proved subfamilies, and obstruction](im-results/hankel-wronskian-reduction-agent5.md). After dividing by its forced x^{m(m-1)} factor and signed positive leading coefficient, H is exactly a monic rectangular Laguerre Wronskian, with shape (n^m), parameter m-1. Equivalently it is the average of prod_j(x+t_j)^m against the n-dimensional Laguerre ensemble with weight t^{m-1} exp(-t). This proves strict positivity of every reduced coefficient, nonvanishing for |arg x|<=pi/m (m>=2), full strict Hurwitz stability for m<=2 or n<=1, and an exact n-by-n gamma moment determinant dual. For n=1 the reduced roots have real parts in [-(2m-1),-1].

**Obstructions.** Replacing the Laguerre factor in the derivative-chain formulation by an arbitrary real-negative-rooted polynomial fails already at order 3: the exact derivative determinant of x^4(x+1)^30 has two open right-half-plane roots after removal of forced factors. The extension to noninteger Laguerre parameter is also false (parameter 1/2, m=3,n=0). Neither counterexample solves the ordinary family.

**Evidence.** [Exact checker](sims/exact-hankel-check-agent5.py), no numerical root decisions. Finite tests through order five and shift 30, small direct/dual cross-checks, exact obstruction identities. These are not a proof of the remaining m>=3,n>=2 region.

**Next obligation.** Exploit the specific gamma-moment/orthogonal-polynomial structure in the dual formulation, rather than a generic real-rooted chain argument. The original source is accessible as indexed PDF text; page rendering failed in this environment. No claim of exhaustive novelty clearance.
