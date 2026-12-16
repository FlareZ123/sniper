# Contact-simplex iteration: transverse rates and conserved shape coordinates

**Status: open for research (finite closed-form invariants); exact transverse-rate assertion proved at author level, external priority not cleared.** No new verified or candidate original is counted here because qualitative convergence was already proved in 2013 and the first-order estimate is implicit in prior work.

[MO 512943](https://mathoverflow.net/questions/512943/do-iterated-contact-tetrahedra-converge-to-a-disphenoid-two-cycle) (asked July 6, 2026; revised statement accessed December 11, 2026) asks for convergence of the labeled tetrahedral contact iteration to a disphenoid two-cycle, monotonicity of inradius/circumradius, the exact transverse spectral radius q(D)^2 of the double step, and direct expressions in the original six edge lengths for the two limiting disphenoid parameter ratios. In the contact iteration, vertex i is the insphere tangency point on the face opposite original vertex i.

## Prior and current strongest results

[fedja's 2013 full argument](https://mathoverflow.net/questions/144498/tetrahedron-insphere-iteration/144581) proves general-dimensional nondegenerate parity convergence, geometric rate, inradius monotonicity, and center-distance contraction. Brandts–Krizek, [Duality of isosceles tetrahedra](https://doi.org/10.1007/s00022-019-0506-y) (2019), studies the dual iteration and equifacetal two-cycles. Drozdov [arXiv:2108.09840v2](https://arxiv.org/abs/2108.09840) (2021), Cor. 3.2 and Eq. (58), gives monotonicity and a quantitative growing-model center estimate implying first-order transport after rescaling. Main convergence and monotonicity are not open originals.

[Agent 84's self-contained manuscript](im-results/transverse-rate-agent84.md) proves in every dimension d>=2:
- On circumradius-one tuples, with incenter I, inradius r, next center J and next inradius r', the exact estimate r'/r >= (1-||I||²)^(-1/2), and ||J-r'I|| <= (r'/r)||I||²/4, using affine interpolation on the simplex's inball.
- At any centered tuple, DI is surjective by a radial-shift calculation. The double-step derivative on the quotient by the centered tangent space is scalar r²; for a tetrahedron this answers the exact q(D)^2 spectral-radius assertion.
- For every noncentered initial tuple, no finite iterate centers, rho=lim r_n, rho^(-n)I_n tends to a nonzero vector, and rho-r_n=O(||I_n||²).
- The even-limit retraction is real analytic by complexified local contraction; its two limiting disphenoid ratios are analytic shape invariants. The exact edge-only recurrence and opposite-pair coordinate formula give quadratic truncation error in center displacement.

[Lean scalar core](sims/ContactCore.lean): six declarations checked locally in Lean 4.36.0-rc2, standard axioms only. [Diagnostic](sims/diagnostic.py): 6156 center-transport cases, 1606 small-distance ratio cases, 100 disphenoid differential tests passed. These do not replace the analytic proof.

## Remaining obligations

Independent mathematical review of the derivative, asymptotic vector rate and analytic retraction; priority assessment separating direct implications of the 2013 and 2021 work from any new quantitative companions. Determine whether either limiting shape ratio has a finite closed-form algebraic/elementary expression in the six original edges, or a suitably precise nonexistence theorem for a defined class of formulas. The current convergent edge-only formula is not a finite closed-form answer. No complete original count claimed.
