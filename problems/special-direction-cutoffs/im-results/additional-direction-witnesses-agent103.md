# Seven additional exact monomial witnesses

Agent 103, 2026-12-12. Author-level lower bounds, not sharp cutoffs or unrestricted GKS Q2. Contemporaneous independent A110 witnesses already give T12>=43 and T17>=61; the present T16>=67 improves A110's reported F43 bound. No claim to exclusive priority.

| k | p | d | n | size |
|---:|---:|---:|---:|---:|
|12|43|7|21|903|
|14|61|10|30|1830|
|16|67|11|33|2211|
|17|61|15|30|1830|
|19|61|15|30|1830|
|20|73|18|36|2628|
|21|73|18|36|2628|

Thus T12>=43, T14>=61, T16>=67, T17>=61, T19>=61, T20>=73, T21>=73.

All data are rows (t,a,c), with infinity denoted by p. For t finite let L_t(x,y)=x+t*y, and L_p=y. Put R_t(u)=[a*u^d+c]_p in 0,...,p-1, and define the explicit set

S = {(x,y) in F_p^2 : sum_t R_t(L_t(x,y))=(k-1)n+p}.

Every row list below has k distinct directions. The integer check verifies all means n, nonconstant profiles, the homogeneous coefficient identities sum a*t^j=0 mod p (add the infinity a only when j=d), sum c=(k-1)n mod p, and exact total variance n(p-n).

## k=12, p=43

[(43, 1, 21), (30, 6, 21), (41, 37, 21), (34, 7, 21), (0, 11, 0), (32, 42, 21), (19, 6, 21), (6, 37, 21), (1, 6, 21), (23, 6, 21), (14, 8, 21), (7, 6, 21)]

## k=14, p=61

[(61, 6, 0), (0, 18, 30), (1, 52, 30), (60, 52, 30), (2, 9, 30), (59, 9, 30), (3, 57, 30), (58, 57, 30), (5, 57, 30), (56, 57, 30), (10, 56, 30), (51, 56, 30), (25, 4, 30), (36, 4, 30)]

## k=16, p=67

[(67, 5, 33), (1, 9, 33), (29, 60, 33), (37, 65, 33), (4, 41, 66), (49, 50, 0), (14, 43, 0), (6, 9, 33), (40, 60, 33), (21, 65, 33), (9, 7, 33), (60, 2, 33), (65, 58, 33), (15, 58, 33), (33, 7, 33), (19, 2, 33)]

## k=17, p=61

[(61, 1, 30), (0, 1, 30), (1, 30, 60), (13, 30, 0), (47, 30, 0), (3, 11, 30), (39, 11, 30), (19, 11, 30), (7, 50, 30), (30, 50, 30), (24, 50, 30), (28, 1, 30), (59, 1, 30), (35, 1, 30), (36, 50, 30), (41, 50, 30), (45, 50, 30)]

## k=19, p=61

[(0, 25, 60), (1, 31, 60), (13, 31, 60), (47, 31, 60), (2, 31, 60), (26, 31, 60), (33, 31, 60), (3, 25, 60), (39, 25, 60), (19, 25, 0), (8, 30, 0), (43, 30, 0), (10, 30, 0), (14, 31, 0), (60, 31, 0), (48, 31, 0), (36, 47, 0), (41, 47, 0), (45, 47, 0)]

## k=20, p=73

[(73, 5, 36), (0, 62, 36), (1, 62, 36), (8, 62, 36), (64, 62, 36), (3, 68, 36), (24, 68, 36), (46, 68, 36), (18, 5, 36), (71, 5, 36), (57, 5, 36), (21, 39, 72), (22, 39, 0), (30, 39, 0), (35, 62, 36), (61, 62, 36), (50, 62, 36), (43, 11, 36), (52, 11, 36), (51, 11, 36)]

## k=21, p=73

[(0, 32, 72), (1, 42, 72), (27, 42, 72), (46, 42, 72), (72, 42, 72), (2, 31, 72), (54, 31, 72), (19, 31, 72), (71, 31, 0), (18, 34, 0), (48, 34, 0), (25, 34, 0), (55, 34, 0), (20, 28, 0), (29, 28, 0), (44, 28, 0), (53, 28, 0), (26, 3, 36), (45, 3, 36), (28, 3, 36), (47, 3, 36)]


By the exact profile criterion in [monomial-witnesses-agent103.md](monomial-witnesses-agent103.md), Y=(sum R_t-(k-1)n)/p is integer-valued, has E[Y]=n/p and E[Y(Y-1)]=0 by pairwise independence and the variance identity. Thus Y is 0 or 1 at every point. Conditional means on each fiber show that its line counts are exactly the stated R_t, and n in every other direction. This proves all seven witnesses, including the precise cardinalities.

Discovery used unions of short multiplicative slope orbits or random slope subsets and the Lagrange coefficient relation. For a finite set T of m slopes, let P(t)=prod_{s in T}(t-s); A_t=lambda Q(t)/P'(t) realizes a homogeneous degree-d relation if deg Q<=m-2-d. With infinity included use sign minus on A_t, Q monic of degree m-1-d, and A_infinity=lambda; the top coefficient becomes the negative of the infinity coefficient. For every fixed slope set and nonzero A coefficients, the constants are chosen by an exact coset moment DP with two constraints (sum constants, sum variances). Sampling during discovery is irrelevant to verification because the final rows are explicit.

Reproduce: python3 sims/additional-witnesses103.py, which uses the original direct checker and counts every line in every direction independently, and lean sims/AdditionalWitness103.lean (Lean 4.36.0-rc2). Seven combined arithmetic declarations passed and all seven print axioms reports were empty. The proof of the general profile criterion is mathematical, not fully Lean formalized. External scoped priority and sharpness remain open.
