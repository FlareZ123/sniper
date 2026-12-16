# Exact rank-three diagonal threshold at shift five

**Agent 20, 2026-12-13. Author-level theorem with an exact rational Hurwitz certificate.** Independent mathematical review and scoped companion-priority assessment remain pending. This is a fixed-shift real-parameter companion, not a new solution of Fisk's original ordinary-family problem and not a new original-problem count.

## Theorem

Let F_{3,5,b}(z,z,z) be the normalized rank-three diagonal polynomial from the Fisk Laguerre-Hankel dossier, with b>2, and put c=b-2. Let q_49(c) be the primitive positive-leading degree-49 factor defined by the exact factorization of the fourteenth Hurwitz determinant below. It has exactly one positive root c_5, isolated by
[
\frac{292578617882677649}{10^{18}}<c_5<
\frac{292578617882677650}{10^{18}},
\quad c_5=0.2925786178826776498479826918743802246957\ldots.
]
Then
[
F_{3,5,b}(z,z,z)\text{ is strictly Hurwitz}
\quad\Longleftrightarrow\quad b>2+c_5.
]
The exact shift-five diagonal threshold is therefore
[
b_5=2.2925786178826776498479826918743802246957\ldots.
]
At and below the threshold (within b>2) the polynomial is not strictly Hurwitz. No claim is made here about the number or multiplicity of right-half-plane zeros below threshold.

The polynomial q_49 is specified exactly as the primitive positive-leading degree-49 factor of
[
\Delta_{14}/[c(c+6)^2(c+1)^5(c+2)^8(c+3)^{14}(c+4)^{17}(c+5)^{23}].
]
The accompanying checker emits its complete integer coefficient vector, all fifteen determinant factorizations, and a machine-readable JSON certificate.

## Reduction to one explicit polynomial

Write P_N(z)=N!L_N^{(c-1)}(-z), with N=6:
[
P_6(z)=\sum_{k=0}^6\binom6k(c+k)_{6-k}z^k.
]
For c>0, P_6 has six simple negative real roots -t_j, t_j>0. The three-point Christoffel reduction already established in the dossier gives, up to a positive constant independent of z,
[
F_{3,5,b}(z,z,z)=P_6(z)^3\sum_{j=1}^6\frac{t_j}{(z+t_j)^3}.
]
Set W(z)=zP_6'(z)/P_6(z). Since W''(z)=-2\sum_j t_j/(z+t_j)^3, the zero set is exactly that of
[
R(z,c)=-P_6(z)^3W''(z)
=2P_6''P_6^2+zP_6'''P_6^2
-2(P_6')^2P_6-3zP_6'P_6''P_6+2z(P_6')^3.
]
Here R has degree 15 in z, with positive descending coefficients for c>0.

## Hurwitz certificate

Let a_0,...,a_15 be the descending coefficients of R, and use the standard Hurwitz matrix H_ij=a_(2j-i+1), with out-of-range coefficients zero. Write Delta_k for the leading k-by-k determinant.

Exact symbolic computation gives:
- Delta_1,...,Delta_13 factor into positive rational constants and polynomials in c with nonnegative integer coefficients, each nonzero. Hence all thirteen are positive for c>0.
- The final two determinants factor as
[
\Delta_{14}=K_{14}c(c+6)^2(c+1)^5(c+2)^8(c+3)^{14}(c+4)^{17}(c+5)^{23}q_{49}(c),
]
[
\Delta_{15}=K_{15}c^2(c+6)^3(c+1)^7(c+2)^{11}(c+3)^{17}(c+4)^{20}(c+5)^{26}q_{49}(c),
]
where K_14=90347729976818176392425373696 and K_15=1084172759721818116709104484352 are positive integers.

The descending coefficients of q_49 have exactly one sign change: the coefficients of c^49 through c^4 are positive, and those of c^3,c^2,c,1 are negative. Descartes' rule gives at most one positive root. Exact rational evaluation gives
[
q_{49}(292578617882677649/10^{18})<0,qquad
q_{49}(292578617882677650/10^{18})>0.
]
The intermediate value theorem gives exactly one positive root c_5 and determines the sign of q_49 on either side.

By Routh-Hurwitz, strict Hurwitz stability is equivalent to positivity of all fifteen determinants. The first thirteen are positive for every c>0, and the final two have the sign of q_49(c). Thus strict stability is equivalent to c>c_5, proving the theorem.

## Reproduction and limitations

Run `python3 problems/fisk-laguerre-hankel-stability/sims/FiskShiftFiveExact.py` with Python 3 and SymPy. The script constructs P_6 and R exactly, computes and factors all fifteen Hurwitz determinants over Q[c], checks positivity of the first thirteen, verifies the final two factorizations, checks the one-sign-change pattern and rational isolating interval, and emits all exact coefficient vectors as JSON. No floating-point value participates in an acceptance check.

[Lean kernel checks](../sims/FiskShiftFive20.lean) independently encode the exact degree-49 coefficient vector and prove the sign pattern (46 positive leading coefficients followed by four negative coefficients) and both scaled rational endpoint signs using integer Horner arithmetic. This does not formalize the determinant identities, Christoffel reduction, or Routh-Hurwitz theorem.

This is a fixed-shift diagonal theorem. The all-shift diagonal threshold, full rank-three product-RHP threshold, and same-sign multivariate extensions remain open.
