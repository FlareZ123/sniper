# Four-active coefficient obstruction for the multinomial top-two increment inequality

**Classification:** exact algebraic obstruction to coefficientwise positivity; its specific n=4, k=2, r=1, s=7 instance is now resolved by the grouped Muirhead theorem in [four-active-sample-seven-agent12.md](four-active-sample-seven-agent12.md).

Source: [MathOverflow 515934](https://mathoverflow.net/questions/515934/tp2-for-a-norm-comparison-under-multinomial-sampling), with four positive active categories, no silent category, rank two, threshold one.

## Exact polynomial

Let \(p_1,\ldots,p_4\) be homogeneous positive variables. For \(s\) active draws, define the unnormalized numerator polynomials
\[
\mathcal A_s(p)=\sum_{x_1+\cdots+x_4=s}
\frac{s!}{x_1!\cdots x_4!}p^x
\sum_{i=1}^4p_i\,\mathbf1\!\left[
\|(1,x+e_i)\|_{(2)}-\|(2,x)\|_{(2)}=1
\right],
\]
and define \(\mathcal B_s\) by replacing \(=1\) with \(=-1\). On the probability simplex \(p_1+\cdots+p_4=1\), these are exactly \(A_1(s)\) and \(B_1(s)\). For arbitrary positive homogeneous variables, the common denominator of the adjacent determinant is \((p_1+\cdots+p_4)^{2s+3}\), so its sign is the sign of
\[
D(p)=\mathcal A_8(p)\mathcal B_7(p)-\mathcal A_7(p)\mathcal B_8(p).
\]

For a resulting count vector \(z\) of total \(s+1\), the coefficient in \(\mathcal A_s\) is
\[
\binom{s+1}{z}\frac{1}{s+1}
\sum_{i:z_i>0}z_i\,
\mathbf1\!\left[
\|(1,z)\|_{(2)}-\|(2,z-e_i)\|_{(2)}=1
\right].
\]
This is an integer by counting the possible final draw. The same formula with \(-1\) gives \(\mathcal B_s\).

Exact integer polynomial multiplication gives:
- \(D\) is homogeneous of degree \(17\);
- exactly \(24\) of its \(1,092\) nonzero monomial coefficients are negative;
- the coefficient of \(p_1p_2^8p_3^4p_4^4\) is exactly \(-13,440\).

Thus coefficientwise nonnegativity fails already with four strictly positive active labels and \(r=1\). This is a stronger positive-threshold, higher-dimensional obstruction than the previously recorded three-active \(r=0\) example.

## What was checked pointwise

The same exact polynomial is strictly positive at every unnormalized integer vector in \(\{1,\ldots,8\}^4\), all \(4,096\) cases. The minimum is \(76,831,776\), attained at \((1,1,1,1)\). These points correspond to positive rational probability vectors after normalization. The checker independently compares polynomial evaluation with a direct multinomial state sum at three test vectors.

This finite grid is not a proof that \(D(p)\ge0\) for all positive real \(p\). In particular, no counterexample to MO515934 is claimed.

## Research implication

A proof for four or more unequal active labels cannot simply establish that every coefficient of the adjacent determinant is nonnegative. It must use a different positive decomposition, a grouped comparison, a sum-of-positive-forms certificate, or another analytic argument. The 24 negative coefficients provide an exact regression target for any proposed replacement.

Kernel-checked arithmetic certificate: [FourActiveCoefficient12.lean](../sims/FourActiveCoefficient12.lean), whose theorem `four_active_negative_coefficient` proves the exact convolution coefficient is -13440 using `decide` (Lean 4.36.0-rc2, only `import Lean`). Reproduction: [four-active-coefficient-obstruction-agent12.py](../sims/four-active-coefficient-obstruction-agent12.py), with the four selected coefficient values independently kernel-checked in [FourActiveCoefficient12.lean](../sims/FourActiveCoefficient12.lean). Run with Python 3; no third-party packages are required. The script reconstructs the coefficient polynomials, checks full label symmetry and the coefficient obstruction, verifies the state-sum identity, and exhausts the \(8^4\) integer grid.
