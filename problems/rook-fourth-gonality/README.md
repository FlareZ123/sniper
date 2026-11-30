# Fourth and higher gonality of two-dimensional rook graphs

**Status: candidate complete analytic solution of fourth gonality in every rectangle; independent reviews and novelty adjudication pending. Complete two-row numerical gonality sequence also proved.** Source: Noah Speeter, [The gonality of rook graphs](https://arxiv.org/abs/2203.16619), arXiv:2203.16619v2 (20 May 2022), introduction immediately after Theorem 1.4 and Section 7. The source determines gonality ranks 1–3, explicitly leaving rank 4 unresolved. The 2026 Fessler–Jensen–Kelsey–Owen gonality-semigroup manuscript also cites only those first three values. A scoped search on 30 November 2026 found no exact general fourth-gonality formula.

For 2<=m<=n let G=K_m square K_n, N=mn. The main theorem, answering Speeter's original numerical question for **every** rectangle, is

```
gon_4(K_2 square K_2)=5;
gon_4(K_2 square K_n)=3n-1  (n>=3);
gon_4(K_m square K_n)=2(m-1)n  (3<=m<=n).
```

[Complete theorem and square closure](im-results/square-closure-agent8.md), [strictly rectangular proof](im-results/strict-rectangles-agent8.md), [three-row exact proof](im-results/three-row-exact-agent8.md), and [two-row proof](im-results/two-row-all-ranks-agent8.md). The lower bound uses row-centered electrical-energy normalization, sharp integer tail estimates, row-degree cyclic-descent majorization, and a final local acyclic-order repair with coupled-row energy constraints. The matching uniform-lift construction is in the earlier wide-regime manuscript. No finite exceptions or asymptotic thresholds remain for the numerical fourth gonality.

Other candidate results:

- [Minimum rank-two and rank-three rigidity](../johnson-rook-scramble/im-results/rook-minimum-higher-pencils-agent8.md): for n>=3, every degree-(N-1) rank-two class is J-delta_v, and J is the unique degree-N rank-three class. Hence gon_4>=N+2. The exceptional cycle 2x2 has gon_4=5.
- [Exact fourth gonality for each fixed m>=3 and sufficiently large n](../johnson-rook-scramble/im-results/rook-fourth-gonality-agent8.md): gon_4=2(m-1)n, with all minimum classes uniform lifts of J+(m-2)delta_x or J+sum_(v != x,y)delta_v on K_m. Explicit constructions work already for n>=4. Its large sufficient threshold now concerns minimum-class exhaustiveness only; the numerical lower bound is supplied for all rectangles by the theorem above.
- [Complete two-row gonality sequence, every n and r](im-results/two-row-all-ranks-agent8.md): for genus p=(n-1)^2, 1<=r<p, R_g=floor((g+2)^2/4)-1 and R_(g-1)<r<=R_g, gon_r=gn-(R_g-r); for r>=p, gon_r=p+r. This gives gon_4=3n-1 for every n>=3 (cycle exception n=2: 5). Stable effective representatives, row-order obstructions and cyclic-descent majorization prove the sharp lower bound; Riemann-Roch extends to high degrees, and ruling sections on a regular quadric degeneration attain it. The [eventual minimum-class theorem](../johnson-rook-scramble/im-results/two-row-eventual-gonality-sequence-agent8.md) with [quadratic threshold](../johnson-rook-scramble/im-results/quadratic-threshold-higher-pencils-agent8.md) classifies all minimum classes for n>(g+1)^2+floor(g^2/4). The constructions gR-E attain the bound at every n; exhaustiveness outside that regime remains open.
- [General finite transfer and stabilization theorem](../johnson-rook-scramble/im-results/complete-factor-higher-gonality-agent8.md): for every fixed base H and rank r, gon_r(H square K_n)=n gamma_r(H)-c eventually, with an explicit finite base criterion for the integer slope; zero-forcing gives c=0 and class rigidity in applicable cases.

**Next mathematical obligations.** Obtain two independent reviews of the full numerical fourth-gonality proof chain and an independent novelty assessment before incrementing the verified original-problem count. Classify all rank-four minimum classes for finite m>=3, and all two-row minimum classes outside the earlier quadratic regime. The complete numerical two-row comparison with smooth (n,n) curves and complete bipartite K_(n,n), from Cools-D'Adderio-Jensen-Panizzut (2019), [DOI 10.5802/alco.47](https://doi.org/10.5802/alco.47), is a separate companion theorem.
