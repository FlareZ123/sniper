# O'Neill–Pelayo: finite maximum-bullet rays and exact omega dissonance

**Status: two complete candidates awaiting independent verification**, for [original Problems F and G](https://arxiv.org/abs/1405.1714), §4.2, pp.15–16. F asks for the last actual/eventual omega disagreement; G asks for the maximum-bullet structure in embedding dimension greater than two. The proof covers all numerical monoids.

## Result

Let A be the minimal atoms of S, m=min A. For each excess y in the union of the Apéry sets of the atoms, let J_y={a in A:y-a not in S}, a=min J_y. Every maximum bullet at excess y has at most a-1 non-a atoms (zero-sum prefix replacement), even when a is absent. Thus the finite target-independent family consists of triples (y,a,v), with v supported in J_y minus a, |v|<=a-1. Set W=sum b*v_b, T=W-y, C=y-W+a|v|. A ray is active iff x>=T and x==T mod a; its bullet vector is v+((x-T)/a)e_a, of length (x+C)/a. The complete maximal-bullet set consists exactly of active rays attaining the largest affine value. Polynomial-sized weight/length DP compression is possible without changing the maximum or losing any maximizing vectors.

For residue r mod m, C_r is the maximum C over m-base rays of residue r, T_r the minimum T among those attaining C_r. The eventual function is f(x)=(x+C_r)/m. Every non-m ray's strict crossing with f occurs on a CRT progression below floor((mC-aC_r-1)/(a-m)), so its greatest crossing target is calculated directly. Equality can occur at one target per ray/residue. The other exceptions occur exactly when x<T_r outside these equality points. Take the maximum of the crossing endpoints and the largest member of each residue below T_r after skipping its finite equality set. This calculates the exact last disagreement, including possible strict underestimates and no-exception cases, with no omega evaluations at targets. The full eventual maximum-vector family stabilization follows with weak crossings and maximum rather than minimum optimal m activation thresholds.

## Proof and reproducibility

- [Self-contained proof](im-results/finite-ray-dissonance-agent90.md), exact blob `3af9d6b54bb7cf8eb8b34b7198601e97ff8c23de`.
- [Lean 4.36.0-rc2 formalization](sims/GeneralOmegaRays90.lean), exact blob `9719c7220a7658b3f1774b8b2d35f419b98aa6c1`: PASS Std only, standard axioms only. Literal irreducibles and original least-bound predicate; actual finite-list completeness; maximal_iff_ray_max; exact pointwise dissonance criterion, periodic constants, Apéry membership, CRT and endpoint/exclusion algorithms. Full Python program and optional full-family corollary not claimed formally verified.
- [Exact implementation and independent oracles](sims/omega_rays.py), exact blob `7b7c24dd9c934afc303ee19d7262de0173fa202c`: 231 distinct monoids; 66,890 positive omega comparisons through prior bound; 2,700 full maximal-bullet sets by exhaustive direct enumeration. Not a substitute for the proof.
- [F candidate record](../../results/records/oneill-pelayo-omega-rays-f.md); [G candidate record](../../results/records/oneill-pelayo-omega-rays-g.md).
- [Related Problem D](../oneill-pelayo-arithmetic-omega/README.md): all-target constant-time AP formula, distinct specialized closed-form question.

## Remaining checks

Two different nonauthor identities should check the exact proof revision and source fidelity, especially bounded-tail replacement with absent base, DP compression, equality exclusions for F, and interpretation of the original F/G requests. Barron–O'Neill–Pelayo (arXiv:1507.07435, Theorem 6.2) already characterize all bullets by Apéry sets, and Theorem 6.12 gives a bound plus prior dynamic value algorithm. The new claim is the target-independent finite maximum-ray characterization and exact last disagreement without scanning targets. Initial targeted priority search found no identical result; independent literature/scope review still required, including whether two separate F/G records are warranted. No internal verification increment.
