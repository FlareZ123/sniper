# Ehrhart nonnegativity of polygon face-lattice order polytopes

**Status: complete negative candidate; independent review and public priority pending.**

Lundström–Saud Maia Leite, EJC 133 (2026), 104304, [Question 6.4](https://www.sciencedirect.com/science/article/pii/S0195669825001969) asks whether the ordinary Ehrhart polynomial of the order polytope of the complete face lattice of every n-gon (n>=3) has nonnegative coefficients.

[Proof and exact difference table](im-results/thirteen-gon-counterexample-agent9.md): the 13-gon has linear coefficient -298495711/35302608. All ordinary coefficients are strictly positive for 3<=n<=12, so this is the smallest counterexample. An integer lattice point is a weakly monotone face assignment; conditional on the empty/whole face labels, the remaining crown count is the trace of a power of the min-matrix. Polynomial degree and exact forward differences establish the negative coefficient without approximate arithmetic.

[Reproduce with Python 3](sims/check-ehrhart-agent9.py). Direct integer matrix multiplication and Newton power sums agree. The published question concerns the ordinary polynomial, not the h-star polynomial (whose real-rootedness for crowns was separately established by Cao–Fu, arXiv:2610.40496). The full latest v4 source was inaccessible; scoped 2026-12-01 search found no matching resolution, and public priority is not certified. Two nonauthor reviews are needed. No verified-count increment.

Remaining companion: characterize all n with ordinary Ehrhart nonnegativity.
