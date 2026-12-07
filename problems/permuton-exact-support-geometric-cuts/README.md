# Exact supports of permutons — geometric Hall chains

**Author-level candidate answer to Problem (5), not internally verified.** Borga–Féray–Winkler, *Permutons*, [arXiv:2611.12104v1](https://arxiv.org/abs/2611.12104v1), 9 November 2026, Problem (5) (indexed p.52), asks for a more geometric and/or more tractable characterization of exact supports, beyond Coscia–Tassy–Winkler's shavability condition ([arXiv:2608.04135v1](https://arxiv.org/html/2608.04135v1), Thms 2,10,11). Survey PDF image rendering unavailable; indexed primary text inspected. Scope/priority pending.

## Strongest result

[Self-contained A9 proof](im-results/geometric-hall-chains-agent9.md) `09bf33c12b8931b3d2a43efdd1bfadd7119c9388`. For compact feasible S and compact R contained in S, the maximum mass of R under a permuton supported in S is attained and equals the decreasing limit of normalized maximum numbers of marked edges in perfect matchings of the closed dyadic-cell graph. More generally the same holds for bounded integer upper-semicontinuous rewards.

The exact geometric dual is the infimum over finite nested compact sets A_k (A_k empty for k<0, A_L=[0,1]) of the sum of length slacks lambda(B_k)-lambda(A_k), where B_k is the union of projections N_{R_h}(A_{k+h}) over reward levels h=0,...,K. Each summand is nonnegative; dyadic unions suffice. For an indicator R this reduces to N_S(A_k) union N_R(A_{k+1}). Exact support is equivalent to feasibility and strictly positive local capacity for every closed rational rectangle with interior meeting S. This requires only geometric projections or finite weighted matching, not a chosen supporting measure or shaving witness.

**Sharp obstruction.** The union of the diagonal and y=(1+x)/2 has full support in every finite incidence graph, but no exact permuton support. For the upper segment restricted to x<=1/4, local capacity on dyadic resolution n>=8 is precisely 1/n and the continuum capacity is zero.

**Robust thickening.** Every positive closed sup-norm thickening S^delta of a feasible S admits an absolutely continuous exact-support permuton with density positive a.e. in its relative interior. For 0<eta<=delta and dyadic 2/n<delta, 1/n<eta, a finite matching mixture has density at least 1/n a.e. on S^(delta-eta). Thus feasible compact sets are precisely the Hausdorff closure of exact supports.

## Evidence and remaining gates

[Lean scalar coarea and cut identities](sims/PermutonCuts9.lean) `fdbfd1b1dddb97493c4fb4a664a74c69f5a12fbb`, five standard-axiom kernel checks in Lean 4.36.0-rc2. [Exact finite regression](sims/check_cuts9.py) `929edbcf237c2a06da3d03d5863b468b9fc37b18`, all 3^9 ternary matrices (15,632 feasible), 1,000 weighted cases and six curve grids PASS. Hall, exchange paths, compactness, measure bridges are analytic. Classical transport/assignment duality credited; no uniform finite decidability for arbitrary closed sets is asserted. Need two independent nonauthor mathematical/source reviews and scoped priority/qualitative-original adjudication. [Candidate catalog](../../results/candidate-solutions.md#entry-permuton-geometric-hall-agent9). No verified-count increment.
