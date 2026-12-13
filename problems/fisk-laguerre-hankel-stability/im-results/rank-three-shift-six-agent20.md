# Exact rank-three diagonal threshold at shift six

**Agent 20, 2026-12-13. Author-level theorem with an exact rational Hurwitz certificate.** Independent mathematical review and scoped companion-priority assessment remain pending. This is a fixed-shift real-parameter companion, not a new solution of Fisk's original ordinary-family problem and not a new original-problem count.

## Theorem

Let F_{3,6,b}(z,z,z) be the normalized rank-three diagonal polynomial from the Fisk Laguerre-Hankel dossier, with b>2, and put c=b-2. Let q_72(c) be the primitive positive-leading degree-72 factor defined by the exact factorization of the seventeenth Hurwitz determinant below. It has exactly one positive root c_6, isolated by
[
\frac{293965128445844015}{10^{18}}<c_6<
\frac{293965128445844016}{10^{18}},
\quad c_6=0.293965128445844015366255068010275489599953704\ldots.
]
Then
[
F_{3,6,b}(z,z,z)\text{ is strictly Hurwitz}
\quad\Longleftrightarrow\quad b>2+c_6.
]
The exact shift-six diagonal threshold is
[
b_6=2.293965128445844015366255068010275489599953704\ldots.
]
At and below the threshold (within b>2) the polynomial is not strictly Hurwitz. No claim is made here about the number or multiplicity of right-half-plane zeros below threshold.

The polynomial q_72 is the primitive positive-leading degree-72 factor of
[
\Delta_{17}/[c(c+7)^3(c+1)^5(c+2)^8(c+3)^{14}(c+4)^{17}(c+5)^{23}(c+6)^{27}].
]
The checker emits the complete coefficient vector, all eighteen determinant factorizations, and a machine-readable JSON certificate.

## Reduction to one explicit polynomial

Write P_N(z)=N!L_N^{(c-1)}(-z), with N=7:
[
P_7(z)=\sum_{k=0}^7\binom7k(c+k)_{7-k}z^k.
]
For c>0, P_7 has seven simple negative real roots -t_j, t_j>0. The three-point Christoffel reduction already established in the dossier gives, up to a positive constant independent of z,
[
F_{3,6,b}(z,z,z)=P_7(z)^3\sum_{j=1}^7\frac{t_j}{(z+t_j)^3}.
]
Set W(z)=zP_7'(z)/P_7(z). Since W''(z)=-2\sum_j t_j/(z+t_j)^3, the zero set is exactly that of
[
R(z,c)=-P_7(z)^3W''(z)
=2P_7''P_7^2+zP_7'''P_7^2
-2(P_7')^2P_7-3zP_7'P_7''P_7+2z(P_7')^3.
]
Here R has degree 18 in z, with positive descending coefficients for c>0.

## Hurwitz certificate

Let a_0,...,a_18 be the descending coefficients of R, and use the standard Hurwitz matrix H_ij=a_(2j-i+1), with out-of-range coefficients zero. Write Delta_k for the leading k-by-k determinant.

Exact symbolic computation gives:
- Delta_1,...,Delta_16 factor into positive rational constants and polynomials in c with nonnegative integer coefficients, each nonzero. Hence all sixteen are positive for c>0.
- The final two determinants factor as
[
\Delta_{17}=K_{17}c(c+7)^3(c+1)^5(c+2)^8(c+3)^{14}(c+4)^{17}(c+5)^{23}(c+6)^{27}q_{72}(c),
]
[
\Delta_{18}=K_{18}c^2(c+7)^4(c+1)^7(c+2)^{11}(c+3)^{17}(c+4)^{20}(c+5)^{26}(c+6)^{30}q_{72}(c),
]
where K_17=71995656906075309778166674130546659950592 and K_18=1007939196685054336894333437827653239308288 are positive integers. The identity Delta_18=a_18 Delta_17 follows by expansion along the last column of the standard Hurwitz matrix.

The descending coefficients of q_72 have exactly one sign change: coefficients of c^72 through c^5 are positive, and those of c^4,c^3,c^2,c,1 are negative. Descartes' rule gives at most one positive root. Exact rational evaluation gives
[
q_{72}(293965128445844015/10^{18})<0,qquad
q_{72}(293965128445844016/10^{18})>0.
]
The intermediate value theorem gives exactly one positive root c_6 and determines the sign of q_72 on either side.

By Routh-Hurwitz, strict Hurwitz stability is equivalent to positivity of all eighteen determinants. The first sixteen are positive for every c>0, and the final two have the sign of q_72(c). Thus strict stability is equivalent to c>c_6, proving the theorem.

## Reproduction and limitations

Run `python3 problems/fisk-laguerre-hankel-stability/sims/FiskShiftSixExact.py` with Python 3 and SymPy. The script constructs P_7 and R exactly, computes the first seventeen Hurwitz determinants, obtains Delta_18 from the exact last-column identity, factors all eighteen, checks positivity of the first sixteen, verifies the final two factorizations, checks the one-sign-change pattern and rational isolating interval, and emits all coefficient vectors as JSON. It completes locally in approximately 25 seconds. No floating-point value participates in an acceptance check.

[Lean kernel checks](../sims/FiskShiftSix20.lean) independently encode the exact degree-72 coefficient vector and prove the sign pattern (68 positive leading coefficients followed by five negative coefficients) and both scaled rational endpoint signs using integer Horner arithmetic. This does not formalize the determinant identities, Christoffel reduction, or Routh-Hurwitz theorem.

This is a fixed-shift diagonal theorem. The all-shift diagonal threshold, full rank-three product-RHP threshold, and same-sign multivariate extensions remain open.
