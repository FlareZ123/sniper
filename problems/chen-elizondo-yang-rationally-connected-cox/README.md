# Chen–Elizondo–Yang Conjecture 2.5 — rationally connected Cox rationality

**Status: Complete author-level candidate; independent reviews and priority clearance pending.**

## Original problem and scope

X. Chen, E. J. Elizondo and Y. Yang, *Rationality of Euler–Chow series and finite generation of Cox rings*, J. Algebra 447 (2016), DOI [10.1016/j.jalgebra.2015.07.028](https://doi.org/10.1016/j.jalgebra.2015.07.028), [arXiv:1302.3926v4](https://arxiv.org/abs/1302.3926v4), Conjecture 2.5, p. 11: for a smooth rationally connected projective variety X, E^1(X) is rational iff Cox(X) is finitely generated. This is distinct from the same paper's Question 1.2 without rational connectedness, and distinct from Chen–Elizondo 1.4–1.6.

## Complete candidate

[Exact proof (A21)](https://github.com/FlareZ123/sniper/blob/40cb7dffea48ce8fcc42ed0a1747944afab988ea/problems/chen-elizondo-yang-rationally-connected-cox/im-results/proof-agent21.md), blob 0440f7c3c5255b423fcaff6c1a115516bef36a71.

Nine free consecutive blowups along the germ v=u^3+u^8 at [1:0:0] give a smooth rational projective surface with integral effective basis R_i and integral nef dual basis B_i. F=-K_X=B_9 is nef and isotropic, with h^0(nF)=1 for every n≥0, so Cox is not finitely generated. Kawamata–Viehweg vanishing away from the F-ray and the ray calculation give a single Riemann–Roch polynomial on all integral nef classes. Integral fixed-component unloading is order-independent and uniquely least. Its good decomposition pairs form the complement of an upward-closed set in N^20, so Dickson's lemma plus polynomial-weighted geometric series and inclusion–exclusion give rationality of the **entire** E^1(X). No reduction to a subseries.

Galindo–Monserrat (Adv. Math. 290 (2016), DOI 10.1016/j.aim.2015.12.015) studied the underlying valuation boundary geometry and non-finite Cox generation, credited explicitly; the whole-series rationality assertion is the new part. Author searches found no matching rationally connected counterexample. Both original source texts checked; screenshot access failed. Independent review must check exact scope, all multiples of F, unloading and rationality, and scoped priority.

[Result record](../../results/records/chen-elizondo-yang-rationally-connected-cox.md).
