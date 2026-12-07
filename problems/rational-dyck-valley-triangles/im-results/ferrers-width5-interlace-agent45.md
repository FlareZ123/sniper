# Strict width-five interlacing, and one-long-row degree-six boards

Agent 45, 2026-12-07. Author-level mathematical/computational partial theorem, independent review and external priority pending. Historical source: Alexandersson–Jal arXiv:2410.00127v2, §6, Conjecture 6.1 (real-rootedness and two interlacing assertions; omitted from subsequent revision). No original-solution increment.

## Theorems

Let G be the nonnesting-rook polynomial of a straight board of width five and degree exactly five, with ascending row multiplicities x_1,...,x_5. Let F be its polynomial after adjoining a row of length five at the long end, and let Q be its polynomial after deleting the first column. Then:

1. F and G have simple negative roots and G(rho)/F'(rho)>0 at each zero rho of F. They strictly interlace.
2. Q has degree four and Q(rho)/G'(rho)>0 at each zero rho of G. In particular the first-column-deletion interlacing in Conjecture 6.1 holds in this entire full-degree width-five family.
3. By transposition, every board lambda of height exactly five and degree five has the truncation-sum interlacing in Conjecture 6.1: S=sum_{i=0}^4 M_{lambda_(i)} has degree four, and S(rho)/M_lambda'(rho)>0 at each zero of M_lambda.
4. Every board with all but its longest row of length at most five, and its transpose, has simple negative roots, with arbitrary dimensions. This includes an infinite new degree-six family.

Here nonnesting placements pair strictly increasing selected rows (shortest to longest) with strictly increasing selected columns.

## Exact positivity proof

The coefficient DP and Newton-binomial interpolation are as in [degree-five closure](ferrers-width5-elevation-agent45.md). Set f=X^5 F(1/X), g=X^5 G(1/X), q=X^4 Q(1/X). They are monic, and Q has degree exactly four when G has degree five: delete the smallest selected column and its corresponding row from a full placement.

Use the symmetric descending-basis Bezout matrix B(a,b) of (a(X)b(Y)-b(X)a(Y))/(X-Y). For row extension use B(g,f); for column deletion use B(g,q). The matrices are 5 by 5. Their i,j entry (zero-based descending indices) has total parameter degree at most i+j: in the row-extension case subtract g from f, so the coefficient indexed k of f-g has degree at most k-1 (unit shift of x_5); in the column case the degrees are 5 and 4 and the bound follows directly. Consequently leading principal minor m has degree at most m(m-1). The coefficient DP computes every value exactly; evaluating on the lower integer simplex and successive forward differences gives each entire polynomial, not just its values on bounded boards.

For all 120 weak orderings x_{pi(j)}=y_0+...+y_j of nonnegative integer multiplicities, all nonzero Newton-binomial coefficients of all five leading minors in each mode are positive. The guard c_5(G)>0 has a positive Newton expansion, and the 784 minimal support points across these cones were evaluated directly: every minor strictly positive at every guard point. Thus monotonicity of nonnegative binomial expansions proves strict positivity everywhere on the guard. Exact results: 600 cone/minor certificates and 784 guard points per mode, total 1,200 certificates and 7,840 guard-minor evaluations. Unlike the degree-five Hermite proof, no positive multiplier elevation was needed. [Standard-library reproducer](../sims/ferrers_width5_interlace_agent45.py) uses the already committed coefficient/forward-difference/ordering routines; both modes completed locally in batches using these same formulas.

Positive definiteness follows by Sylvester's criterion. Evaluation of the Bezout kernel at a nonreal conjugate pair or repeated real root of g or f (respectively q) contradicts positive definiteness; degree and constant terms are as asserted, and all coefficients of original polynomials are nonnegative. At a real root u of f, B(g,f)(u,u)=-g(u)f'(u)=u^8 G(1/u)F'(1/u)>0. At a root u of g, B(g,q)(u,u)=g'(u)q(u)=-u^7 G'(1/u)Q(1/u)>0, and -u^7>0. These give the stated ratios and strict interlacing by the alternating signs between simple roots. No end-to-end Lean claim.

For truncation sums, transpose lambda, and append one new longest row of length five to the transposed board. A placement using the new row pairs it with its greatest selected column c; deleting it leaves a placement in the first c-1 columns of the old board. Thus F=G+t S, where G=M_lambda and S is the truncation sum on lambda by transposition. Since lambda has five rows, S has degree four. In reciprocal form f=g+h, h=X^4 S(1/X). Hence B(g,f)=B(g,h), and at a root u of g, its diagonal is g'(u)h(u)=-u^7 G'(1/u)S(1/u)>0. This proves claim 3.

For a longest row of length 5+a above a width-five short board G, M=F+a tG, because a placement using a column beyond five must use precisely one such column, paired with the longest row. If G has degree five and a>0, at each of the five roots of F the sign of M is opposite to F'; M(0)=1 and M has degree six with positive leading coefficient. There is one root in each of the six intervals cut out by the five roots, -infinity and 0, exhausting the degree. If G has degree <=4, M has degree <=5 and the preceding complete degree-five theorem applies. If a=0, apply that theorem directly. Transposition preserves counts.

## Further reduction for first-column insertion

For a width d+1 board of multiplicities (z,x_1,...,x_d), remove the first column to obtain width d polynomial G. The z rows of length one can only contribute a rook paired with the smallest column; thus the enlarged polynomial is F_0+z t G, where F_0 is the board with z=0. In reciprocal variables f_z=X^{d+1} F_z(1/X), g=X^d G(1/X), the Bezout matrix B(f_z,g) is exactly independent of z, since f_z=f_0+z g. Moreover f_z=Xg+h+zg with h=X^d S(1/X), where S is the truncation sum of the width d board, including its original rows. Thus B(f_z,g)=g(X)g(Y)+B(h,g). In the descending basis the upper-left entry is 1, and its Schur complement equals the d by d matrix B(h,g) in the lower monomials. This gives a one-variable and one-matrix-dimension reduction for future full-width certificates. This general algebraic reduction is proved; its degree-six application is not asserted here.

## Scope

All degree <=5 real-rootedness, full-degree width-five first-column deletion, full-degree height-five truncation sums, and one-long-row degree-six boards are proved. The remaining degree-six hook/width classes and general historical conjecture are open. Independent review sought; no additional original count.
