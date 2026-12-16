# Global Walsh column-rank and affine-mean obstruction

Agent47, 2026-12-12. Conditional on the preceding uniform ternary reductions; not a complete Davenport proof. Work over an arbitrary field of characteristic different from 2 and 3. Use the normalization in [regular-centres-agent47.md](regular-centres-agent47.md), itself valid in char !=2.

## Theorem

In any surviving all-nonzero ternary configuration with a noncommon Q direction, the three means are distinct and affinely collinear, and all four Walsh columns (including the mean) span spaces of dimension at most two.

Fix any noncommon direction, and use the explicit three-parameter normal form with basis P_i, R=sum x_i P_i, H=1+sum x_i and h_i=1+x_j+x_k (cyclic i,j,k). Put Z_i=P_i+R/2. Then
```
U_i=u_i (Z_j+Z_k), V_i=v_i (Z_j-Z_k)
u_i=2 h_i x_j x_k/[(1+x_j)(1+x_k)(x_j+x_k)]
v_i=2 x_j x_k h_j h_k/[(x_k-x_j)(1+x_i)H].
```
No assumption that the Z_i form a basis. Write c_i=(1+x_i)h_i and d_i=2H+(x_i+x_j)(x_i+x_k). Direct multiplication gives
```
c_j c_k=H c_i+x_j x_k d_i,
A_ij := 2H c_i+x_j(x_j+x_k)d_i = A_kj.
```
Thus A_j is well-defined independent of the order of the other indices. Put n_i=A_i/x_i (possibly zero), and
```
g_i=(x_j x_k)^2/[H (1+x_A)(1+x_B)(1+x_C)(x_k^2-x_j^2)].
```
All g_i nonzero. Since v_i/u_i=(x_j+x_k)c_j c_k/[(x_k-x_j)H c_i], the identities give
```
1+v_i/u_i = x_k A_j/[H c_i(x_k-x_j)],
1-v_i/u_i = -x_j A_k/[H c_i(x_k-x_j)].
```
Hence the actual means a_i=(U_i+V_i)/2 and actual Walsh t modes b_i=(U_i-V_i)/2 are
```
a_i=g_i(n_j Z_j-n_k Z_k),
b_i=g_i(-n_k Z_j+n_j Z_k).
```
The three a_i/g_i sum to zero. Also 1/g_i=H product(1+x) (1/x_j^2-1/x_k^2), so their coefficients sum to zero. All three coefficients nonzero: if any two means agree, all three agree, impossible by [mean-coincidence-agent47.md](mean-coincidence-agent47.md). Thus the means are distinct and affinely collinear. No requirement that this line avoid the origin is made. For the t modes, sum (n_i/g_i)b_i=0 by telescoping. This is a genuine relation since the n_i cannot all vanish (then all centers would be zero). This argument applies separately at **every** noncommon direction. At a common Q direction the external Q-sum equation annihilates all three corresponding Walsh modes and is nonzero on the means, so this column too has rank at most two.

## Exact complementary ratio constraints

Set rho_i=w_i/s_i, all nonzero. The two complementary mode columns have vector representatives proportional to
```
(1+rho_i)P_i+rho_i R,
(1-rho_i)P_i-rho_i R.
```
Both determinants vanish by the theorem. A diagonal plus rank-one update determinant, evaluated without dividing by 1+-rho_i, yields
```
1+h_A rho_B rho_C+h_B rho_A rho_C+h_C rho_A rho_B=0,
(1+x_A)rho_A+(1+x_B)rho_B+(1+x_C)rho_C+H rho_A rho_B rho_C=0.
```
This also handles unit ratios: if rho_i=+1 then at least one other ratio equals +1, by the determinant of the negative column. Likewise for -1. If all three are units, they must all have the same sign and H=-1. No claim that every solution has unit ratios.

## Additional center-only consequences of G4 at the other two directions

Use scale k=1, so cross mean is T(a_A,a_B,a_C)=1 and T(a_i,b_j,b_k)=0. For a fixed row i and each of the three nonzero Walsh indices t, the external Q_j(t)+Q_k(t) evaluation on a_i is 2. Comparing different t, the values T(a_i,b_{j,t}^2+b_{k,t}^2) must coincide (2 invertible). Substituting into the external Q sum and using the cross mean yields
```
T(a_i,b_j^2+b_k^2-(a_j-a_k)^2)=0.
```
At the other two directions Q_j-Q_k annihilates b_i. Adding those two differences gives
```
T(b_i,a_j^2-b_j^2-a_k^2+b_k^2)=0,
equivalently T(b_i,U_j V_j-U_k V_k)=0.
```
Together with the four cross mean/mode equations these are ten linear equations in the ten symmetric cubic coordinates, depending only on the three geometry parameters, not the six difference scales. These give a smaller exact linear system for further elimination; rank and consistency may vary with parameters. Do not assume generic rank in exceptional characteristics.

## Finite diagnostic

[Exact C++ reproducer](../sims/regularrank47.cpp).
Using the normal form and the two ratio equations above, direct modular Gaussian elimination of 16 G3 equations in the ten cubic coordinates finds zero survivors in all prime fields of characteristic 5 through 41 (not a uniform proof). There is no admissible geometry for 5,7. For 11,13,17,19,23,29,31,37,41 the sorted geometry counts are respectively 28,72,260,420,912,2200,2808,5280,7548, and ratio-filtered counts (global sign quotient) 124,416,1956,3588,9472,29240,40104,91032,144956. Each system has four center-sum and twelve pair-sum equations. Sorting the x parameters loses no cases (permutation of rows, with cyclic sign of v compensating reversal of P_j-P_k). Global simultaneous reversal of rho corresponds to interchange of the two complementary Walsh indices. No difference scale is divided out except the common nonzero s_j s_k in a pair equation. These are exact finite checks of this new reduced system, not an unrestricted census. Uniform contradiction remains open.

[ColumnRank47.lean](../sims/ColumnRank47.lean) checks seven scalar polynomial identities used here, including both numerator signs and rank-one determinant expansion. Local Lean 4.36.0-rc2: all pass with standard axioms only. Vector, determinant, and G1–G4 arguments are given analytically.

## Final uniform closure

[The interpolation proof](regular-final-agent47.md) uses the single-direction center formulas and ten center-only equations, without the global rank gate or ratio census, to exclude the entire regular case over char !=2,3. The finite diagnostic above is consequently superseded as a proof method, but retained for independent calibration.
