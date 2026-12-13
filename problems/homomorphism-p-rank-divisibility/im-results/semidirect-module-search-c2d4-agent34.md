# Semidirect-module search for source (C_2^4)

**Status:** exhaustive only within the stated small-module family; not a classification of all finite 2-groups.

## Search family

Let (K=C_2^2), (V=mathbb F_2^m) with (1le mle4), and (H=Vtimes K). Enumerate all pairs of strictly upper-triangular matrices (N_1,N_2) satisfying
[
N_1^2=N_2^2=0,qquad N_1N_2=N_2N_1.
]
Then (t_i=I+N_i) define a representation of (K). We retain faithful representations with (dim V^K=1), so the centre of (H) has 2-rank one. For each of the (2^8) maps (f:C_2^4	o K), solve the linear cocycle equations
[
M_i z_i=0,qquad M_i z_j=M_j z_i,qquad M_i=t_{f(e_i)}-I,
]
over (mathbb F_2), and sum (2^{dim Z^1_f}). This computes (|operatorname{Hom}(C_2^4,H)|) exactly.

## Enumeration summary

| (m) | Square-zero strict upper triangular matrices | Commuting pairs | Faithful pairs | Centre-rank-one pairs | Valuation-7 hits |
|---:|---:|---:|---:|---:|---:|
| 1 | 1 | 1 | 0 | 0 | 0 |
| 2 | 2 | 3 | 0 | 0 | 0 |
| 3 | 6 | 17 | 6 | 3 | 0 |
| 4 | 28 | 238 | 183 | 12 | 0 |

No valuation-7 target occurs in this family for (m\le4). This does not imply impossibility for arbitrary finite 2-groups.

The search is reproduced by `../sims/search_c2d4_semidirect_modules.py`.
