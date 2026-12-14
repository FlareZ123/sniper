# Schneider: exact resultant split of the remaining collinear 1:3:5 branch

**Status:** new exact necessary algebraic reduction; not an exclusion and not a solution of the smooth problem. This continues [Agent 33's five-parameter reduction](nonzero-middle-reduction-agent33.md), which assumes the collinear frequency branch \\( (2,1),(6,3),(10,5) \\) and its nonzero leading middle coefficient \\(b_0\\ne0\\).

## Result

Let \\(P_2,P_3\\) be the first two primitive polynomial equations from the existing five-parameter reduction, viewed as polynomials in \\(b_0\\):
\\[
P_2=p_{20}+p_{21}b_0+p_{22}b_0^2,\\qquad
P_3=p_{30}+p_{31}b_0.
\\]
Their coefficients lie in \\(\\mathbb Q[a,A,c,u]\\), where \\(A\\) is the conjugate low-mode first jet in the complexified recurrence. The exact quadratic-linear resultant is
\\[
\\operatorname{Res}_{b_0}(P_2,P_3)
=p_{22}p_{30}^2-p_{21}p_{30}p_{31}+p_{20}p_{31}^2.
\\]
The new script proves the following factorization in the polynomial ring over \\(\\mathbb Q\\):
\\[
\\boxed{\\operatorname{Res}_{b_0}(P_2,P_3)
=-14762250000\\,F(a,A,c,u)\\,G(a,A,c,u),}
\\]
where
\\[
F=18225a^2-5670au-5340a-480A-121c^2+462cu-68c+816u-160,
\\]
and \\(G\\) is an irreducible polynomial of total degree 8 with 391 terms. The script prints the complete exact expansion of \\(G\\) and checks the factorization coefficient-by-coefficient through SymPy's exact rational polynomial arithmetic.

There is an additional exact divisibility fact:
\\[
F\\mid p_{30},\qquad F\\nmid p_{31}.
\\]
Writing \\(H=p_{31}\\bmod F\\), the script checks that \\(H\\) is a nonzero cubic with 25 terms. Therefore every solution of the finite-jet equations in this branch lies in one of two algebraic cases:

1. \\(F\\ne0\\), in which case necessarily \\(G=0\\);
2. \\(F=0\\), in which case \\(P_3=0\\) and \\(b_0\\ne0\\) force \\(H=0\\).

This is stronger than retaining the original five-parameter system: it removes \\(b_0\\) from the principal necessary equation and isolates the exceptional factor as a separate codimension-two condition. It does **not** yet exploit all conjugation constraints \\(A=\\overline a\\), \\(C=\\overline c\\), or the remaining equations \\(P_4,P_5,P_6,Q_0,\\ldots,Q_3\\); neither algebraic branch is excluded here.

## First real-conjugacy constraint: eliminate the leading middle coefficient off a circle

The previous resultant split used a complexified recurrence and had not yet imposed the basic reality condition on the conjugate middle coefficient. Impose it now at the first available coefficient: write
\[
a=x+iy,\quad c=r+is,\quad u=p+iq,\quad b_0=m+in,
\]
and require the recurrence-generated conjugate coefficient \(B_0\) to equal \(\overline{b_0}=m-in\). Exact expansion of \(B_0-\overline{b_0}\) is linear in \(m,n\). Its real and imaginary parts give
\[
\begin{pmatrix}\alpha&-\tau\\ \tau&\alpha+2\end{pmatrix}
\binom mn=-\binom{R_0}{I_0},
\]
where
\[
\alpha=\frac{378p-495r+3645x-812}{64},\qquad
\tau=\frac{378q-495s+3645y}{64}.
\]
Here \(R_0+iI_0\) is the constant term of \(B_0-\overline{b_0}\) after setting \(m=n=0\); both parts are explicit rational cubics generated and checked by the script. The determinant has the compact geometric form
\[
\boxed{\Delta=\alpha(\alpha+2)+\tau^2
=\frac9{4096}\left|1215a-165c+126u-\frac{748}{3}\right|^2-1.}
\]

Consequences are exact:

- If \(\Delta\ne0\), then \(m,n\), hence \(b_0\), are uniquely determined rationally by the other six real parameters:
  \[
  m=-\frac{(\alpha+2)R_0+\tau I_0}{\Delta},\qquad
  n=\frac{\tau R_0-\alpha I_0}{\Delta}.
  \]
  Thus the real branch loses two free real parameters.
- If \(\Delta=0\), the matrix has rank one and consistency requires the additional exact quartic equation
  \(\tau R_0-\alpha I_0=0\) (79 terms).

The same recurrence also has the identities \(A_2+15B_0=\tfrac94A_1^2-A_1\) and \(a_2+15b_0=\tfrac94a_1^2-a_1\); these are internal recurrence identities, not extra constraints. The new condition is the actual conjugacy \(B_0=\overline{b_0}\).

Reproduce with `python SchneiderCollinearConjugacy33.py`. The script asserts the linear system, the determinant identity, the singular compatibility polynomial's degree and term count, Cramer's formulas, and both recurrence identities using exact SymPy arithmetic. This first real constraint is necessary but not sufficient. The next subsection imposes the conjugacy of the next middle coefficient; higher conjugacies and the remaining finite-jet equations are still outstanding.\(B_1=\overline{b_1}\), all higher \(A_j,C_j\) conjugacies, or the remaining finite-jet equations; neither \(\Delta\ne0\) nor the singular branch is excluded.

## Second real-conjugacy constraint: two sextic equations after eliminating b0

The next coefficient must satisfy \(B_1=\overline{b_1}=\overline{b_0u}\). Its exact residual
\[
D_1=B_1-(m-in)(p-iq)
\]
is also real-linear in \((m,n)\); write
\[
\Re D_1=\alpha_1m+\beta_1n+R_1,\qquad
\Im D_1=\gamma_1m+\delta_1n+I_1.
\]
On the nonsingular branch \(\Delta\ne0\), substitute the Cramer's-rule values from the preceding subsection. Clearing the single denominator \(\Delta\) gives two exact necessary polynomials in the six real variables \((x,y,r,s,p,q)\):
\[
\begin{aligned}
E_R={}&-\alpha_1\big((\alpha+2)R_0+\tau I_0\big)
+\beta_1\big(\tau R_0-\alpha I_0\big)+R_1\Delta,\\
E_I={}&-\gamma_1\big((\alpha+2)R_0+\tau I_0\big)
+\delta_1\big(\tau R_0-\alpha I_0\big)+I_1\Delta.
\end{aligned}
\]
Exact factorization checks show that \(E_R\) and \(E_I\) are irreducible over \(\mathbb Q\), of total degree 6 with 443 and 425 terms respectively, and have gcd 1. Thus the real nonsingular branch is now confined to the intersection of two explicit coprime sextic hypersurfaces in six real variables, in addition to the resultant condition \(FG=0\) and the remaining finite-jet equations.

Coprimality does not imply that the two real zero sets have empty intersection. No nonexistence conclusion follows yet. The singular circle \(\Delta=0\) is not covered by this substitution and still requires its rank-one compatibility analysis. The replay script derives \(D_1\) directly from the recurrence and checks the exact degree, term counts, irreducibility, and gcd.

## Lean-checked linear algebra

The real-linear determinant shift and both Cramer numerator identities used above are also kernel-checked in `sims/CollinearConjugacyLinearAlgebra33.lean` using Lean 4.36.0-rc2 and only `import Lean` (no Mathlib dependency). The exact polynomial coefficient expansion, factorization, and term-count assertions remain independently checked by the SymPy replay scripts; the Lean file formalizes the generic linear-algebra step, not the large polynomial factorization.

## Reproduction and scope

From this directory run:

```bash
python SchneiderCollinearResultant33.py
```

The script imports the exact recurrence generator `SchneiderCollinearNonzero33.py`, reconstructs \\(P_2,P_3\\), forms the resultant directly from its quadratic-linear coefficient formula, factors it over \\(\\mathbb Q\\), and asserts the exact factor, content, degree, term count, and exceptional remainder. No floating-point arithmetic, modular inference, or analytic regularity assumption is used in this elimination.

The next useful step is to impose the real-conjugation involution on both branches and combine the degree-eight equation with the remaining finite-jet equations. The original smooth hyperplane problem and this nonzero-middle branch remain unresolved; no original-problem solution count changes.
