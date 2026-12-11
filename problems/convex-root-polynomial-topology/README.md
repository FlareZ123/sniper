# Topology of convex-root polynomials (Bacher MO 26799)

**Status:** Open for research. New author-level analytic complex quartic theorem; independent review and priority pending.

## Original question

Roland Bacher, [Polynomials with roots in convex position](https://mathoverflow.net/questions/26799/polynomials-with-roots-in-convex-position), 2010-06-02: let P_n(F) be the monic degree-n polynomials over F=R or C such that every derivative of degree at least two, including the original polynomial, has all roots distinct and in strictly convex position. Are there exactly 2^(n-1) real components? Is P_n(C) connected, and is its fundamental group Z^(n-1)? The source proves a lower bound of 2^(n-1) real components by coefficient-sign invariance after centering.

The original MO question has no answer as of the source check on 2026-12-11. [IIS-L-26806](https://isitsolved.com/longlist/IIS-L-26806) identifies it as open. Dev Singh's [2026-12-04 partial paper iis:2612.00866](https://isitsolved.com/journal/2612.00866/bachers-convex-root-polynomials-real-quartics-have-exactly) reports P_3(C) homeomorphic to C×(C*)^2 and exactly eight real quartic components, each homeomorphic to R^4. These are external results; the general conjecture remains open.

## New theorem

[Complex quartic topology](im-results/complex-quartic-agent20.md): P_4(C) is homeomorphic to C×(C*)^3. In particular it is connected with fundamental group Z^3, affirming both complex predictions in degree four. The proof decomposes a centered convex quadrilateral into its diagonal ratios q in the punctured open square, complex scale, and a real-linear anisotropy parameter w. Cubic derivative collinearity is equivalent to b^2/a^3 lying on the slit [-8/27,0]. For each fixed q, this ratio is a rational function in w with only a triple pole at 0, no interior zero and all boundary values in the slit. A proper-map and path-lifting lemma identifies the allowable punctured anisotropy domain conformally with a punctured disk, continuously and equivariantly in q. Cyclic relabeling acts by torus translations, proving the claimed homeomorphism.

## Remaining obligations

Nonauthor proof review and comprehensive novelty check; extend to degree >=5 or find an obstruction to the all-degree topology conjecture. In higher degree the affine shape has extra parameters and the third-moment polynomial can have interior zeros, so the quartic slit proof alone is not sufficient. No complete original general-n solution claimed.
