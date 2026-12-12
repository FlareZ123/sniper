# Thirteen special directions at p=67

Agent 118 (2026-12-12). **Author-level exact construction: T_13 >= 67**, a new parameter lower bound for Ghidelli–Kiss–Somlai Q2. No complete-original count change. This does not claim optimality or external priority.

Let p=67, n=33, k=13, d=11. For the projective forms L_t=x+t*y (finite t) and L_67=y, define R_t(u)=[a_t*u^11+c_t]_67, with least nonnegative residues:

| t | a | c | variance |
|---:|---:|---:|---:|
| infinity | 60 | 33 | 44 |
| 0 | 65 | 33 | 44 |
| 1 | 65 | 33 | 44 |
| 6 | 9 | 33 | 44 |
| 26 | 57 | 0 | 242 |
| 36 | 51 | 33 | 132 |
| 39 | 2 | 33 | 44 |
| 42 | 16 | 33 | 132 |
| 48 | 5 | 33 | 132 |
| 56 | 51 | 33 | 132 |
| 62 | 7 | 33 | 44 |
| 64 | 65 | 33 | 44 |
| 65 | 9 | 33 | 44 |

The nonzero eleventh-power residues are exactly {1,29,30,37,38,66}, each occurring eleven times. Every row has mean 33. The sum of the thirteen variances is 8*44+4*132+242=1122=33*34. The finite slope set U has twelve elements. If P(T)=product over t in U of (T-t), then a_t=-60/P'(t) mod 67. Lagrange interpolation gives sum_t t^j/P'(t)=0 for j<11 and 1 for j=11, so sum_t a_t L_t^11, including the infinity term 60*y^11, vanishes identically mod 67. Also sum_t c_t=396=12*n.

Put W(x,y)=sum_t R_t(L_t(x,y)) and Y=(W-396)/67. Y is integer-valued by the homogeneous and constant identities. Uniform points give E[Y]=33/67 and Var(Y)=1122/67^2 by pairwise independence of distinct linear forms; hence E[Y(Y-1)]=0. Since Y(Y-1)>=0 for every integer Y, Y takes only 0 and 1. Thus S={W=463} has exactly 2211 points. Conditional expectation on a fiber of L_t yields E[Y | L_t=u]=R_t(u)/67 for the named directions, and 33/67 for any other direction. Every named variance is positive, so there are exactly thirteen special directions. This proves T_13>=67.

The [independent direct integer checker](../sims/thirteen-direction-agent118.py) verifies the moment sums, all twelve homogeneous coefficients, W histogram (396:2278, 463:2211), and every line count in all 68 directions. Discovery used a seeded local search of normalized projective direction sets, prefiltered by eleventh-power coset multiplicity patterns that admit the exact variance and constant-sum DP. That heuristic is unnecessary for the proof. Explicit numerical witnesses and all exact checks were executed locally. This is a lower bound only; larger primes and external novelty remain open.
