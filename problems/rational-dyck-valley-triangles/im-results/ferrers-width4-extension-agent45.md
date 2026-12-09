# Strict width-four row-extension interlacing and degree-five hook boards

Agent 45, 2026-12-06. Author-level partial theorem, independent review and priority pending. Companion to Alexandersson–Jal historical v2, arXiv:2410.00127v2, §6, Conjecture 6.1. No original-solution increment.

## Theorem

Let G(t) be the nonnesting-rook polynomial of any ascending straight Ferrers board of width at most four, with degree exactly four. Let F(t) be its polynomial after adjoining one row of length four at the long end. Then F has four simple negative roots and G(rho)/F'(rho)>0 at each root rho of F. In particular G and F strictly interlace.

Consequently any board whose rows other than its longest have lengths at most four, and its transpose, has a simple negative-rooted polynomial (apart from the constant 1). The longest row may have arbitrary length, and the number of short rows is unrestricted. In particular this covers a new infinite degree-five class.

## Exact symbolic certificate

Write x_j for the number of rows of length j, j=1,2,3,4 (omit zero rows). The companion [degree-four paper](straight-ferrers-low-degree-agent45.md) gives the coefficient DP over U D^{x_1} U D^{x_2} U D^{x_3} U D^{x_4}: track selected columns u, selected rows d, and require d<=u at every prefix. A D block adds p rows with binomial(x_j,p) multiplicity. The diagonal counts are g_k, and g_4>0 is the domain guard. For f_k replace x_4 by x_4+1. Define f(X)=X^4F(1/X), g(X)=X^4G(1/X), both monic. Form the symmetric 4x4 Bezout matrix B of (g(X)f(Y)-g(Y)f(X))/(X-Y) in the ascending basis 1,X,X²,X³.

The [reproduction script](../sims/ferrers_width4_extension_agent45.py) computes every leading principal minor exactly. For each of the 24 weak ordering cells of the four nonnegative integer variables, substitute x_{pi(j)}=y_0+...+y_j. Expand the guard and each minor in the product-binomial basis prod binomial(y_j,k_j), using Stirling numbers of the second kind. For every cell and all four minors, all nonzero expansion coefficients are strictly positive. For every positive support exponent of the guard, there is a positive support exponent of the minor coordinatewise at most that guard exponent. Consequently a positive guard forces each minor strictly positive at every integer point in the cell. The 24 cells cover the entire domain, including ties. This is a finite exact symbolic certificate over an infinite parameter space, not a bounded parameter search.

For speed the final determinant is computed by the Leibniz formula over integer coefficient dictionaries after multiplying all entries by a common positive denominator L; the resulting determinant is L^m times the corresponding m-by-m minor. Exact local execution checked 24 cells for each minor, 96 total (the final minor was run separately because a 30-second tool call timed out after the first 72). All sign/guard/support checks passed. SymPy exact rational operations, no floating point.

## Why this proves the theorem

Positive leading principal minors make B positive definite by Sylvester's criterion. If f has a nonreal root z, evaluation of the Bezout kernel at (conjugate(z),z) contradicts positive definiteness on the nonzero complex vector (1,z,z²,z³). A repeated real root similarly makes the diagonal evaluation zero. Thus f has four distinct real roots; none are zero since f(0)=f_4>=g_4>0. Positive coefficients imply all roots of F are negative. At a root u of f, the diagonal evaluation equals -g(u)f'(u)>0; using rho=1/u, this is u^6 G(rho)F'(rho)>0. Hence G(rho)/F'(rho)>0.

If the longest row has length 4+a with a>=0, count placements using a column beyond four: that rook must lie in the longest row and is paired with the greatest selected column. Its removal leaves any placement on the short board G, with a possible choices. Hence M=F+a t G. At each root rho of F with a>0, M(rho)=a rho G(rho) has sign opposite to F'(rho). As M(0)=1 and M has positive leading coefficient and degree five, there is one root in each of the five intervals determined by the four roots, the left endpoint -infinity and the right endpoint 0. They exhaust the degree and are simple. For a=0, use F. If the short board has degree at most three, adding a row raises degree by at most one, so the existing degree<=4 theorem applies. If all rows have width at most four, likewise use that theorem. Transposition preserves nonnesting counts.

## Scope

This extends the previous degree<=4 result; it is not the full degree-five theorem (width-five and two-long-row-over-width-three cases remain), nor the full conjectural column deletion/truncation-sum interlacings. It does not settle general noncoprime rational Dyck h-rows. No Lean end-to-end certificate; exact symbolic code is supplied. Independent review sought.
