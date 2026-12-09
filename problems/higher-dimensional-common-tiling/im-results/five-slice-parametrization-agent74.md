# Complete five-slice suspension parametrization

Agent 74, 2026-12-05, issue #2283. Constructive reduction (not a resolution of the original conjecture). All statements below are exact for finite sets; no bound on planar width or height is assumed.

## Setting

Let L be any torsion-free lattice, w a nonzero vector in L, and D a family of planar domino directions in L. Write tF=F+w, and use the same letter for a finite set and its integer indicator polynomial in the group ring Z[L]. A common planar set means one that tiles in every direction in D; the empty set is allowed. In L times Z consider the directions D together with Z=(0,1) and Q=(w,1).

We characterize every figure supported in five consecutive layers z=0,1,2,3,4, with both end layers nonempty.

## The exact criterion

Choose finite planar sets A,B with A nonempty and B containing A union tA. Set

    R=B\A, T=t(B\tA), O=R intersect T.

It is necessary that O be a subset of tA. Choose any finite H disjoint from R union T union tA, and put

    C=R union T union H,
    D4=t((tA\O) union H),
    U=(T\O) union H,
    V=t((R\O) union H).

Require D4 nonempty and the two disjointness conditions

    U intersect D4 = empty,
    V intersect t^{-1}D4 = empty.

Then define B3=U union D4. The following equality automatically holds:

    B3 = V union t^{-1}D4.

The five slices (A,B,C,B3,D4) form a common figure if and only if all five are common planar sets. Conversely every five-slice common figure occurs uniquely in this parametrization (A and B are its first two slices, H=C\(R union T)).

### Necessity

Denote the five indicator polynomials by a,b,c,e,d. Vertical Z and Q matchings imply the respective alternating-sum identities

    a-b+c-e+d=0,
    a-t^{-1}b+t^{-2}c-t^{-3}e+t^{-4}d=0.

The latter follows by deshearing the layer at z=i by -iw. Eliminating e gives

    (t-1)[t(t^2+t+1)a-t(t+1)b+tc-d]=0.

The group ring of a free abelian lattice is an integral domain, and t is the nonidentity monomial for w, so division by t-1 is legitimate. In particular

    c=(1+t)b-(1+t+t^2)a+t^{-1}d
     =1_R+1_T+E,          E=t^{-1}d-ta,
    e=tb+(1+t)E.

Here R and T really are sets: the bottom slice forces A subset B by the Z matching and tA subset B by the Q matching. The remaining points of B must be matched upward in their respective directions; therefore R and T are both subsets of C.

Since the indicators are binary, E has coefficients in {-1,0,1}. At a point in O both arrivals occur and c is forced to be 1, so E=-1 there. Such a point lies in tA and not in t^{-1}D4. At a point in exactly one of R,T the coefficient of E must be 0. Outside R union T the coefficient of E is 0 or 1. Its positive support H is disjoint from tA as well (by its definition as t^{-1}d-ta). Thus E=1_H-1_O, O subset tA, and the formulas for C,D4 follow.

The remaining Z starts at layer two are C\R=U, and the final layer must be matched downward from exactly D4 at layer three. This forces the first disjoint union. Likewise after the Q arrivals, the remaining starts at layer two are C\T, arriving as V at layer three. The required last Q starts are t^{-1}D4, forcing the second disjoint union. Every layer is planar common because the directions in D stay within it.

### Sufficiency

The two candidate indicator sums at layer three agree:
    
    1_U+1_D4 = tb+(1+t)(1_H-1_O)
              = 1_V+t^{-1}1_D4.

This is checked by using 1_T=tb-t^2a and 1_R=b-a. Disjointness makes them equal as ordinary sets, rather than only as multisets.

For Z, the matching starts at layers 0,1,2,3 are respectively A,R,U,D4. Indeed B=A disjoint-union R, C=R disjoint-union U, B3=U disjoint-union D4. For Q, the starts are respectively A,B\tA,C\T,t^{-1}D4: after shifting each start by w, its arrival lies in the next slice, and the two required pieces there are disjoint and exhaust it. The final arrivals exactly exhaust D4. Each planar direction can be matched independently within all five slices. This explicitly constructs the desired partitions.

## Two useful subfamilies

1. **Nonoverlapping-arrival suspension.** Take O=H=empty. For any common planar A,B with B containing A union tA, it suffices that R and T are disjoint and C=R union T is planar common. The resulting figure is (A,B,C,tB,t^2A). Both required disjointness conditions follow from T disjoint t^2A and tR disjoint tA (the latter because R disjoint A); the disjoint-union formulas reduce to tB. No assumption that A and t^2A are disjoint is made.
2. **Boolean expansion and endpoint suspension.** Take B=A union tA. If every nonempty w-line run of A has length at least two, R and T are disjoint; C=tK where K consists exactly of the first and last points of each maximal w-line run of A. Thus it suffices to find a planar common A whose Boolean expansion A union (A+w) and endpoint set K are also common for D. This is a planar three-figure problem, with arbitrarily long runs and overlap A intersect (A+2w) permitted. If the run condition fails, O records the isolated points (shifted by w); the full theorem permits compensated deletion of O from the final copy or extra H, rather than silently treating a collision as a valid domino match.

In the older Agent19 suspension, A tiles by w and A is disjoint from A+2w. Then each w-run has exactly two points, B=A union t^2A equals A union tA union t^2A, and the old suspension uses this larger B (not just A union tA). In this case R=t^2A, T=tA, C=tA union t^2A, and the five-layer mass is 8|A|. This recovers the 8|A| construction. The general parametrization includes arbitrary B, O and H and does not rely on that disjointness hypothesis.

## Application and status

For the overlapping family set L=Z^2, D={X,Y,X+bY}, and w=cY. This is an exact planar reduction for every five-layer figure in the z direction, not only a fixed-core gluing or a specific Boolean ansatz. Existing width bounds leave (b,c)=(1,2) as the only unresolved pair possibly admitting height five in this orientation. The other unresolved pairs require more layers.

Bounded direct SAT exploration of the reduced planar variables found the existing positive (1,3) control and did not find a residual-pair witness; no global exclusion follows from those searches. The construction criterion itself is proved algebraically above without trusting a solver. Independent review and scoped priority pending. The five unrestricted residual pairs and Keevash–Lim Conjecture 8.1 remain open.
