# Exact rank-three diagonal threshold at shift four

**Agent 20, 2026-12-13. Author-level theorem with an exact rational Hurwitz certificate.** Independent mathematical review and scoped companion-priority assessment remain pending. This is a fixed-shift real-parameter companion, not a new solution of Fisk's original ordinary-family problem and not a new original-problem count.

## Theorem

Let F_{3,4,b}(z,z,z) be the normalized rank-three diagonal polynomial from the Fisk Laguerre-Hankel dossier, with b>2, and put c=b-2. Let q(c) be the primitive positive-leading degree-30 factor defined by the exact factorization of the eleventh Hurwitz determinant below. Then q has exactly one positive root c_*, with
[
\frac{290288502102627}{10^{15}}<c_*<
\frac{290288502102629}{10^{15}},
\qquad c_*=0.290288502102628243051185563672\ldots.
]
The exact threshold is
[
F_{3,4,b}(z,z,z)\text{ is strictly Hurwitz}
\quad\Longleftrightarrow\quad b>2+c_*.
]
Thus b_*=2.290288502102628243051185563672... . At and below the threshold (within b>2) the polynomial is not strictly Hurwitz. No claim is made here about the number or multiplicity of right-half-plane zeros below threshold.

The polynomial q is specified without any coefficient transcription: form P_5 and R as below, form the standard Hurwitz matrix H, and take the primitive positive-leading degree-30 factor of
[
\Delta_{11}/[c(c+1)^5(c+2)^8(c+3)^{14}(c+4)^{17}(c+5)^2].
]
The checker emits the complete integer coefficient vector of q in its generated JSON certificate.

## Reduction to one explicit polynomial

Write P_N(z)=N!L_N^{(c-1)}(-z), with N=5. Equivalently,
[
P_5(z)=\sum_{k=0}^5\binom5k(c+k)_{5-k}z^k
=(c)_5+5(c+1)_4z+10(c+2)_3z^2
+10(c+3)_2z^3+5(c+4)z^4+z^5.
]
For c>0, P_5 has five simple negative real roots -t_j, t_j>0. The three-point Christoffel reduction already established in the dossier gives, up to a positive constant independent of z,
[
F_{3,4,b}(z,z,z)=P_5(z)^3\sum_{j=1}^5\frac{t_j}{(z+t_j)^3}.
]
Set W(z)=zP_5'(z)/P_5(z). Since W''(z)=-2\sum_j t_j/(z+t_j)^3, the zero set of this diagonal polynomial is exactly the zero set of
[
R(z,c)=-P_5(z)^3W''(z)
=2P_5''P_5^2+zP_5'''P_5^2
-2(P_5')^2P_5-3zP_5'P_5''P_5+2z(P_5')^3.
]
The polynomial R has degree 12 in z and all descending coefficients are strictly positive for c>0; the exact factorized list is emitted by the checker.

## Hurwitz certificate

Let a_0,...,a_12 be the descending coefficients of R, and use the standard Hurwitz matrix H_ij=a_(2j-i+1), with out-of-range coefficients zero. Write Delta_k for the leading k-by-k determinant.

The exact symbolic computation gives:
- Delta_1,...,Delta_10 factor into positive rational constants and polynomials in c with nonnegative integer coefficients, each nonzero. Hence all ten are positive for c>0.
- The last two determinants factor as
[
\Delta_{11}=K_{11}c(c+1)^5(c+2)^8(c+3)^{14}(c+4)^{17}(c+5)^2q(c),
]
[
\Delta_{12}=K_{12}c^2(c+1)^7(c+2)^{11}(c+3)^{17}(c+4)^{20}(c+5)^3q(c),
]
where K_11=54975581388800000000000 and K_12=549755813888000000000000 are positive integers.

The descending coefficient signs of q have exactly one change: coefficients of c^30 through c^3 are positive, while those of c^2,c,1 are negative. Descartes' rule gives at most one positive root. Exact rational evaluation gives q(290288502102627/10^15)<0 and q(290288502102629/10^15)>0, so the intermediate value theorem gives exactly one positive root c_* and determines the sign of q on either side.

By the Routh-Hurwitz criterion, a real polynomial with positive leading coefficient is strictly Hurwitz exactly when all its Hurwitz determinants are positive. Since the first ten are always positive and the final two have the sign of q(c), strict Hurwitz stability is equivalent to q(c)>0, which for c>0 is equivalent to c>c_*. This proves the theorem.

## Reproduction and limitations

Run `python3 problems/fisk-laguerre-hankel-stability/sims/FiskShiftFourExact.py` with Python 3 and SymPy. The script constructs P_5, differentiates exactly, computes all twelve Hurwitz determinants over Q[c], factors them, checks positivity of the first ten, extracts and verifies the shared degree-30 factor, checks its unique Descartes sign change, and verifies the rational isolating interval. It writes a JSON certificate containing every exact determinant factor and coefficient vector. No floating-point value participates in an acceptance check; the decimal root is diagnostic only.

This is an exact fixed-shift theorem. The analytic reduction to R uses the already established Christoffel identity in the problem dossier; the new part is the complete shift-four Hurwitz classification. The all-shift diagonal threshold, full rank-three product-RHP threshold, and same-sign multivariate extensions remain open.


## Formal arithmetic boundary

[Lean kernel checks](../sims/FiskShiftFour20.lean) independently encode the exact degree-30 coefficient vector and prove, by kernel reduction, the sign pattern (28 positive leading coefficients followed by three negative coefficients) and the two scaled rational endpoint signs. This verifies the Descartes input and isolating-bracket arithmetic. It does **not** formalize the symbolic Hurwitz determinant identities, the Christoffel reduction, or the Routh-Hurwitz theorem; those remain supported by the exact SymPy reconstruction and the written argument.
