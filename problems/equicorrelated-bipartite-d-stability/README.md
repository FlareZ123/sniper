# Equicorrelated bipartite D-stability (MO 518328)

**Open for research.** Source: [MO 518328](https://mathoverflow.net/questions/518328/d-stability-for-a-structured-bipartite-sign-pattern-is-this-characterised), Nezih, Nov 30, 2026; reference request concerning D-stability, diagonal Lyapunov criteria and P0 sufficiency for equicorrelated bipartite incidence matrices.

**Prior public answer:** [Dec 2, 2026 gist](https://gist.github.com/siddsg7/5fbf59408d1b98da3b2a7217692205e3) already proves a 4x4 stable strictly-P non-D-stable example at correlation 1/2, minimality by dimension <=3, diagonal stability sufficiency, exact correlation-zero symmetrization and low-rank imaginary-contact criterion. No original count claimed for this.

**A61 stronger author-level theorems** ([proof](im-results/uniform-side-and-all-rho-agent61.md), [rational and symbolic checker](sims/check-agent61.py)):
- Complete incidence and one constant-weight group: D-stability iff P0 and positive full determinant, all dimensions. Includes all possible singleton-side incidence patterns. Boundary example is D-stable but admits no strict diagonal Lyapunov multiplier.
- Complete incidence with both groups' smallest weight at least rho times their full-group ratio: positive stability iff D-stability, including many nonuniform groups.
- Every 0<rho<1 and n,m>=2 has a strictly-P positive-stable non-D-stable example, already with complete incidence. Thus the universal implication from P0 + positive determinant for *all* weights/incidences at fixed parameters holds exactly when rho=0 or min(n,m)=1. Schur-complement cubic instability gives the general construction; rational rho=3/4 quartic Hurwitz example and exact symbolic checks supplement the proof.

**Remaining:** explicit characterization of arbitrary nonuniform groups/incidences, independent review and broader priority of the extensions. Source reference scope and prior answer prohibit new verified original count at this point.
