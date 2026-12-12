# Exact rank increment of the finite Jacobi weights

**Status:** exact algebraic reduction established; spectral monotonicity consequence remains to be proved.

## Setup

Use the finite Jacobi representation from `im-results/pf-deflation-monotonicity-agent53.md`. Write
[
r=q^{-1}in(0,1),qquad A=E-1>0,qquad m=D-2.
]
For (0le j<m), the squared off-diagonal weight is
[
t_{m,j}
=
rac{r^{2j+3}(1-r^{m-j})(A+1+r^{m-j-1})}
     {A^2(1-r)^2}.
]
Here (m) is the finite-rank parameter. Passing from rank (D) to (D+1) replaces (m) by (m+1), changes each old weight, and adds one new terminal weight.

## Exact difference identity

Put (s=m-j). Direct expansion gives
[
egin{aligned}
&(1-r^{s+1})(A+1+r^s)
 -(1-r^s)(A+1+r^{s-1})\
&qquad
=r^s(1-r)left(A+1-rac1r+(1+r)r^{s-1}ight).
end{aligned}
]
Consequently, for every (0le j<m),
[
oxed{
t_{m+1,j}-t_{m,j}
=
rac{r^{m+j+3}}{A^2(1-r)}
left(E-q+(1+r)r^{m-j-1}ight).
}
	ag{1}
]
This is an exact identity, not an asymptotic expansion. The newly appended weight is
[
t_{m+1,m}
=
rac{(E+1)r^{2m+3}}{A^2(1-r)}.
	ag{2}
]

## Sign structure

Equation (1) gives a useful decomposition of the rank perturbation.

1. If (Ege q), every old weight strictly increases, and (2) is positive.
2. If (q-Ege r(1+r)), then every old weight with (jle m-2) strictly decreases, because (r^{m-j-1}le r). Only the final shared weight (j=m-1) can have the opposite sign.
3. In the upper parameter region (qge4), (Ele7/2), one has (rle1/4) and (q-Ege1/2>r(1+r)). Thus all shared weights except the final one decrease. Moreover,
[
0le t_{m+1,m-1}-t_{m,m-1}
le r^{2m+2},
]
and
[
0<t_{m+1,m}
le 6r^{2m+3}.
]
For (Dge12), (mge10), these exceptional positive increments are at most (2^{-44}) and (6cdot2^{-46}), respectively.

The upper-region hypotheses (Ele7/2) and the lower-region sign (Ege q) must still be established at the relevant finite-(R) boundary. The existing coordinatewise upper-set theorem and suitable exact witness points are natural tools for doing so.

## Why this matters for the rank staircase

The existing exact rank-step identity in `im-results/pf-rank-step-series-agent53.md` expresses the change of the (R)-th edge coefficient under (Dmapsto D+1). Equation (1) identifies the underlying perturbation of the Jacobi matrix:

- below the transition band, it is an entrywise positive perturbation;
- above the transition band, it is an entrywise negative perturbation apart from two exponentially small terminal contributions.

For a symmetric irreducible Jacobi matrix with positive off-diagonal entries, the lowest eigenvector has alternating signs. After conjugation by the alternating-sign diagonal matrix, it is a positive Perron eigenvector. The variational derivative of the lowest eigenvalue with respect to an off-diagonal entry therefore has a definite sign. This suggests a route from (1) to monotonicity of the outer spectral pair and hence to the sign of the (R)-th edge coefficient.

The remaining proof obligation is quantitative: connect the actual edge coefficient at its first zero to the lowest-eigenvalue perturbation, and show that the two terminal exceptions in the upper region cannot reverse the bulk sign. The existing deflation bounds (|C_s|le0.29) and the geometric tail estimates in `pf-deflation-monotonicity-agent53.md` are candidates for controlling that error.

## Next steps

1. Establish the boundary localization (Ege q) for (qle7/2), and (Ele7/2) for (qge4), at every relevant (PF_R) boundary.
2. Express the first edge coefficient as a function of the Jacobi spectral data and prove its derivative has the required sign at a first edge zero.
3. Use the deflation contraction to bound the terminal perturbations uniformly for (Dge12).
4. Treat the finite ranks (D<12) with the existing exact certificates and the fact that (PF_R) agrees with (PF_infty) once (R) reaches the polynomial degree.

No global rank-staircase theorem is claimed by this note. The identity is a new exact reduction toward eliminating the non-effective finite exceptional rectangle.
