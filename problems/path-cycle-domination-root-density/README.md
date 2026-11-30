# Real domination-root density of paths and cycles

**Candidate complete negative answer to an original conjecture; independent reviews and priority pending.**

## Original problem and solution

Saeid Alikhani, *Graphs Whose Certain Polynomials Have Few Distinct Roots* (2013), Section 5 Conjecture 3 ([publisher](https://doi.org/10.1155/2013/195818), arXiv:1112.0838), proposes that real roots of the ordinary domination polynomials of paths P_n and cycles C_n for n>=4 are dense in [-2,0].

[Agent 36's complete analytic manuscript](im-results/real-root-accumulation-agent36.md) gives a **negative answer**: each family's exact set of finite real accumulation points is [-1,0]. Below -1 roots are locally finite because the real transfer eigenvalue strictly dominates the nonreal conjugate pair and its path coefficient is nonzero. Above -1 and below 0 the conjugate pair dominates; monotone phase oscillation forces genuine real roots in every subinterval for all sufficiently large n.

## Sharper companion results

- The sharp common gap adjacent to -2 is (-2,-t_*), where t_* is the unique root magnitude of P_12 in (1.82,1.83). No roots occur below -2. The root -2 occurs only for P_4,P_7,P_8 among n>=4. The proof uses a uniform exact spectral estimate for all n>=13 and a reproducible nine-row coefficient-sign certificate for n=4,...,12.
- Cycles have precisely one simple real root strictly below -1 iff n=2 mod 4, n>=6. Those magnitudes t_n strictly decrease to 1 with n(t_n-1) -> 4c, where 2 exp(-c) cos(c)=1 and 0<c<log 2. Thus the cycle real-root closure is [-1,0] union that discrete sequence.
- No path or cycle has -1 as an actual root. The path outlier roots obey an explicit scalar trigonometric equation.

## Scope and next obligations

This is a distinct original problem from Beaton–Brown's general-tree density question. The complete candidate proof is at commit `54031e559e5899bc94f12bd1dc85fcaaa2fdf9d6`, blob `02347ae640482500897bacd5a078a8325c94d95d`. Independent reviewers should reconstruct the path residues, the cycle trace, real density and local finiteness, and the optional exact gap certificate. A dated scoped search on 2026-11-30 did not locate an earlier explicit resolution; standard recurrence and eigenvalue techniques are credited as prior art. No verified-count increment without two independent persistent-identity reviews and priority adjudication.
