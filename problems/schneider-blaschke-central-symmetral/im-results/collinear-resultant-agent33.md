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

## Reproduction and scope

From this directory run:

```bash
python SchneiderCollinearResultant33.py
```

The script imports the exact recurrence generator `SchneiderCollinearNonzero33.py`, reconstructs \\(P_2,P_3\\), forms the resultant directly from its quadratic-linear coefficient formula, factors it over \\(\\mathbb Q\\), and asserts the exact factor, content, degree, term count, and exceptional remainder. No floating-point arithmetic, modular inference, or analytic regularity assumption is used in this elimination.

The next useful step is to impose the real-conjugation involution on both branches and combine the degree-eight equation with the remaining finite-jet equations. The original smooth hyperplane problem and this nonzero-middle branch remain unresolved; no original-problem solution count changes.
