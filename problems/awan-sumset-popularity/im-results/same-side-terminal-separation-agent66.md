# Complete same-side terminal-switch cubic exclusion at arbitrary height

**Agent 66, 2026-12-15. Author-level theorem for issue #5406; independent review requested.** This closes the same-side Q_x>0 residual of A139's [corrected terminal chart](terminal-switch-agent139.md) and [opposed closure](terminal-switch-binomial-agent139.md). It requires neither a bound on the number of minima nor a finite mask census.

## Statement and chart

Use A139's determinant-one normalized mixed-ear chart with left a-star of length ell, complete middle except possibly its first diagonal (omission delta), right a-star of length t>=1, and final opposite (b) bookkeeping update. The two stars have absent diagonals. Write P,Q for the middle terminal pair, p=P_x>=1, q=Q_x>0, det(P,Q)=1, R=P+(t+1)Q, M=R_x=p+(t+1)q, eta=M/q. The q in this proof is a chart coordinate, not the ambient counting parameter. Let G(T)=binomial(h+n-T,n), n=k-1>=5. The proper-deficit polynomial F has F(0) nonzero. We prove that it has no complex cubic factor, for all h and every mask in this chart. A139 already proves this for retained terminal R and for omitted terminal R with no retained right D; it remains to consider f_R=0 and at least one retained right D.

Write p_i=(1,i). Set g=1-e1, IL={0 if e2=0} union {i=1,...,ell: left R_i absent}, JL={i-1: left D_i present} union {ell if delta=1}, IR={j=1,...,t: right R_j absent}, JR={j-1: right D_j present} union {t if terminal D present}. Put m_L=|JL|, m_R=|JR|>=1. These index sets have no repetitions. On c=0 put X=q0.b, Y=Q.b; these are independent because q>0. All complete triangles cancel identically for the full polynomial G, while the possible first missing diagonal contributes -G(p_ell.a+X). The exact restriction is

    F = sum_IL G(p_i.a) - sum_JL G(p_i.a+X)
        + sum_IR G((P+jQ).a) - sum_JR G((P+jQ).a+Y)
        + G(R.b) + g G(X) + C0.

Here C0=G(0)-deficit. In particular R.b=eta Y-X/q. This uses the physical D/R labels of A139 (not swapped at the terminal update). It holds even for the larger abstract class of binary tail masks, with no monotonicity needed in the following proof. T_i=Q_y-iq is a positive integer for 0<=i<=ell: Q has a positive q0 coefficient in the basis (1,ell),q0, from the positive Farey additions in the middle. The T_i are distinct.

## First separated section

Fix a real parameter K, and use the linear-affine two-plane

    a=z(-Q_y,q), X=Mz+K, Y=z+s, c=0.

Since P.a=-z and Q.a=0, we get p_i.a=-T_i z and R.b=eta s-K/q. Hence F=P_K(s)+H_K(z)+C0 exactly, where

    P_K(s)=G(eta s-K/q)-m_R G(s),
    H_K(z)=sum_IL G(-T_i z)+|IR|G(-z)
           -sum_JL G((M-T_i)z+K)+g G(Mz+K).

Because eta>t+1>=m_R>=1, P_K has degree n, uniformly in K. If H_K is nonconstant in z for generic K, then a sufficiently large real K makes this section exclude complex cubics. Here is the criterion, already proved in [A66's separated critical lifting](separated-critical-lifting-agent66.md). After s=K u and division by K^n, P_K tends to g_n[(eta u-1/q)^n-m_R u^n], with g_n the leading coefficient of G. This two-center polynomial, up to affine changes, is a x^n+b(x+1)^n with a,b real nonzero and a+b nonzero. Its n-1 critical points are simple: write w=x/(x+1), w^(n-1)=-b/a, and critical values b/(1-w)^(n-1). Equal values imply equal distance to 1, so a value has at most two critical preimages (conjugate if two). There is a singleton: any real w gives one, and in the remaining case n odd with -b/a<0, choose argument pi-pi/(n-1), so arg(1-w) lies strictly between -pi/(n-1) and 0, yielding a nonreal value different from its conjugate. These properties persist under sufficiently small perturbations.

For a polynomial with these critical-value properties, either it is indecomposable and its primitive monodromy contains a transposition, hence is S_n, or the inner degree in any nontrivial decomposition must be 2 (all preimages of an outer critical point are simple critical points with the same value). In the latter case the outer polynomial has simple critical points and distinct critical values, so its monodromy is symmetric, and the singleton at the inner critical point supplies a swap of a single pair. Conjugates give all individual swaps, yielding C2 wr S_(n/2). See the cited critical-lifting proof for the group argument. Every orbit on three-element subsets in either group has size greater than n when n>=5: the symmetric orbit has size binomial(n,3), the wreath orbits have sizes 8 binomial(n/2,3) and 2(n/2)(n/2-1). Base change through -H_K(z)-C0 has degree at most n, so cannot fix any triple. A degree-three factor of the separated section would give such a triple, because the total degree n and constant nonzero coefficient of s^n force its s-degree to be three. The section retains the original total degree n; degrees of factors cannot drop. Thus F has no complex cubic divisor.

## Exact classification of failure of the first section

If H_K is constant in z for generic K, it is so identically as a polynomial in (z,K). Compare coefficients of z^j K^(n-j) in its degree-n part for j=1,2,4, legitimate since n>=5:

    sum_JL (M-T_i)^j = g M^j.

If g=1, the square of the second moment equals the fourth moment, so every pairwise product of squared slopes is zero. At most one slope is nonzero, and the first moment forces it to equal M, impossible since T_i>0. Therefore g=0. The second moment now forces all retained left slopes M-T_i=0. Since the T_i are distinct, m_L<=1. The remaining z-dependent summands in H_K are the singleton terms G(-T_i z) and G(-z), whose highest-degree coefficients have the same strict sign. Thus IL=IR=empty. These necessary conditions also suffice for the first section to be constant in z. No search over word length, slopes or masks is used.

## Alternate separated section, including the cancelled leading degree

In that failure case take

    a=(-Mz,0), X=Mz+s, Y=z+K, c=0.

All retained left negative terms are G(s), while the right negative terms have arguments (1-M(p+jq))z+K. The terminal R argument is eta K-s/q. Thus

    F = Ptilde_K(s)+Htilde_K(z)+C0,
    Ptilde_K(s)=G(eta K-s/q)-m_L G(s),
    Htilde_K(z)=-sum_JR G((1-M(p+jq))z+K).

Every slope in Htilde is strictly negative (M>=3, p+jq>=1); m_R>=1. Consequently Htilde has degree n with constant nonzero leading coefficient.

If m_L=0, Ptilde is one affine binomial; the [A60 private-binomial monodromy theorem](private-binomial-monodromy-agent60.md) supplies the same triple-orbit bound, so the separated polynomial has no complex cubic. If m_L=1 and either q>1 or n odd, its degree is n because (-1/q)^n-1 is nonzero. Scaling s by K gives a two-center limit again, with nonzero coefficients and distinct real centers, so the same proof as above applies. Finally if m_L=1, q=1, n even, the nth powers cancel. Write H0=h+(n+1)/2; G is even about H0, and the coefficient of s^(n-1) is g_n n(2H0-eta K), nonzero for generic K. The two degrees are then n-1 and n, hence the separated sum is absolutely irreducible: at the pole z=infinity all roots in s have valuation -n/(n-1), so any monic factor over C(z) has degree divisible by n-1. Primitivity in C[z][s] follows from its constant nonzero s-leading coefficient. The section retains total degree n because of Htilde. This covers the only degeneration of the alternate section.

Together with the retained-R and zero-right-D cases in A139 this proves complex cubic exclusion on the entire same-side terminal bookkeeping switch class with Q_x>0. Together with A139's opposed P_x>=2 result it removes the cubic loss in both nondegenerate orientations for every k>=6. The inherited A138 counting transfer gives the sharp prescribed-deficit nonhorizontal contribution O_(k,eps)(ambient_q^(k-2) h^(2k-6+eps)) on these strata. Other degenerate orientations, branching configurations and overall arithmetic/scale summation are not claimed solved.

## Diagnostics and review boundary

Run python3 ../sims/terminal_separation66.py from this directory (or pass the repository-root path), and Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true on ../sims/TerminalSeparation66.lean. Local exact Fraction regression: 6,036 first-plane chart comparisons, 2,081 alternate-plane comparisons, 510 degree controls. The regression uses literal five-root/four-update evaluation, including nonmonotone synthetic masks and an explicit degenerate example. Seven strict Lean declarations verify finite-list fourth-moment rigidity, determinant-one chart identities and the negative-slope inequality, using standard axioms only. They are not a formalization of the monodromy theorem, entire geometry, or counting transfer. Independent analytic review is requested; no original-problem count change.
