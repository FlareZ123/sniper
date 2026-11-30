# Perfect-field extension and the imperfect-characteristic-two boundary

**Agent 47 · 2026-11-30**

The odd-characteristic orbit classification in the main P2750 proof does not use finiteness. The characteristic-two companion uses finiteness only to ensure that Frobenius (x\mapsto x^2) is surjective. Consequently, the fiber classifications extend from finite fields to every perfect field, with projective-point cardinalities replacing the finite formulas. This is a structural extension, not a separately counted original problem.

Write
[
P_j(K)=|\mathbf P^{j-1}(K)|,\qquad P_0(K)=0.
]

## Odd characteristic: any field

Let (K) be any field with (operatorname{char}K\ne2), and let (A=(A_1,\ldots,A_m)\in\mathfrak{sl}_2(K)^m). The trace profile is determined by
[
G_{ij}=\operatorname{tr}(A_iA_j),\qquad
C_{ijk}=\operatorname{tr}(A_iA_jA_k).
]
The polarized Cayley–Hamilton identity
[
2XYZ=G(X,Y)Z-G(X,Z)Y+G(Y,Z)X+\operatorname{tr}(XYZ)I
]
reduces every longer word by two letters.

For each realized profile, the number of simultaneous-conjugacy orbits is:
- (1+P_m(K)) if (G=0);
- (1+2P_{m-1}(K)) if (operatorname{rank}G=1) and (G=2aa^t) for some (a\ne0);
- (1) in every other case.

The proof is the same rank classification as in the finite-field theorem. The adjoint map (\mathrm{PGL}_2(K)\to\mathrm{SO}(\mathfrak{sl}_2(K),\operatorname{tr}(XY))) is surjective over every field of odd characteristic: for nonisotropic (v), conjugation by (v) is (-s_v), and every determinant-one isometry is a product of an even number of reflections. The rank-two plane extension uses the determinant ratio of the ambient and plane Gram matrices, so the orthogonal complement norms differ by a square over (K) and can be matched. No finite-field counting or perfectness assumption is used.

For finite (K=\mathbb F_q), this specializes to the exact formulas in the main result. The strict comparison making the zero profile the unique largest fiber uses finite (q); over infinite fields the cardinalities of the projective strata can coincide, so uniqueness of the largest *cardinality* is not asserted.

## Characteristic two: perfect fields

Let (K) be perfect of characteristic two. Every traceless matrix (A\) has a unique (lambda\in K) with (lambda^2=\det A), and (N=A+\lambda I) satisfies (N^2=0). The proof of the characteristic-two companion therefore works unchanged:
- if every pairing (B_{ij}=\operatorname{tr}(A_iA_j)) is zero, the tuple has the form (A_i=\lambda_iI+t_iN), with (t=0) or a projective coefficient vector; all nonempty word traces vanish. The zero-profile fiber has cardinality (|K|^m(1+P_m(K)));
- if some pairing (B_{st}\ne0), the normal form (N_s=E_{12}, N_t=B_{st}E_{21}) reconstructs every matrix from the pairings and determinants, using the unique square roots. Every nonzero profile is a singleton;
- length four is sufficient, and the ((E_{12},E_{21})) versus ((I+E_{12},E_{21})) witness shows it is necessary for (m\ge2).

For finite fields this is exactly the even-characteristic companion already recorded in the problem README. The direct F2/F4 census is independent corroboration; the proof itself applies to any perfect field.

## Why perfectness matters: a counterexample over an imperfect field

Let (K=\mathbb F_2(t)), and put
[
A=\begin{pmatrix}0&t\\1&0\end{pmatrix}.
]
Then (A\in\mathfrak{sl}_2(K)), (A^2=tI), and (X^2+t) is irreducible over (K), since (t\) is not a square. Thus (K[A]) is a purely inseparable quadratic field extension of (K). Every power of (A) has trace zero: even powers are scalar and odd powers are scalar multiples of (A). Hence the one-tuple ((A)) has the zero all-word trace profile.

This tuple is not conjugate to a scalar tuple or to a nilpotent-line tuple ((\lambda I+uN)): its generated algebra is a field, whereas the latter generated algebra is either (K) or the nonreduced dual-number algebra (K[N]/(N^2)). Thus the finite/perfect characteristic-two normal-form classification genuinely needs Frobenius surjectivity; it cannot be extended verbatim to arbitrary imperfect fields.

## Scope

This note extends the structural fiber classifications to perfect fields and identifies a concrete obstruction outside that scope. It does not alter the finite-field solution count for P2750 and is not counted as a separate original problem.
