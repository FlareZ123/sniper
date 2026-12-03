# Noncentral Gaussian-square critical point

**Status:** exact arbitrary-dimensional forest-precision theorem, pending independent review and external priority assessment. General graph characterization remains open here; no increment to verified original-problem count.

Sources: Marcus–Rosen, *Infinite divisibility of Gaussian squares with non-zero means*, [EJP 2009](https://doi.org/10.1214/EJP.v14-669), [arXiv:0806.3188](https://arxiv.org/abs/0806.3188); Hana Kogan, *On Critical Points for Gaussian Vectors with Infinitely Divisible Squares*, [arXiv:1303.5450](https://arxiv.org/abs/1303.5450), introduction and Theorem 1.4. The latter asks for a characterization of the existence and value of critical mean shifts in higher dimensions and proves necessary upper bounds.

## Agent 21 result

[Forest critical-point theorem and proof](im-results/forest-critical-point-agent21.md) — commit a93a39be1cea4d563006c057da238d0043365b1e. Exact factorization of the signed Lévy density on a tree face into Bessel edge factors. For SPD precision J=D−B with nonnegative B on a forest (diagonal sign gauge), arbitrary real h and beta>0, the determinant-resolvent transform is ID iff no nonadjacent pair in a component has opposite source signs and every opposite-sign edge satisfies 2|h_i h_j|≤beta B_ij. For shifted real Gaussian squares this gives the exact critical value alpha_0=min sqrt(B_ij/(2|p_i p_j|)) over opposite-sign edges, p=Jv, with zero and infinity cases explicitly characterized. This is the exact bivariate critical value as well. The two necessary conditions extend to general inverse M-matrices by induced paths; sufficiency on cyclic graphs remains unresolved.

[Exact diagnostic](sims/tree_levy.py): 25 trees, 2,755 closed-walk and 34,520 open-path coefficients, degree ≤12, all exact comparisons pass. The analytical proof handles all degrees and all real positive weights; the diagnostic is not a substitute for it.

## Next steps

Independent proof/priority check; extend to cyclic precision graphs, starting with triangles and complete bipartite signed-source patterns. Determine whether noncentral shifts can ever restore ID when the centered law is not ID (separate source question).
