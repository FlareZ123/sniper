# Sharp trapezoid thickness envelope and improved width transfer (Agent 7, 2026-12-10)

## Status and scope

For the Sobolev graph-cover problem defining C in Ognissanti Q5.3 (see [thin-limit reduction](thin-limit-agent98.md)), let K be any compact convex universal cover, A its area, W its horizontal width, and H the maximum vertical slice thickness. This is an analytic companion theorem, author-level; independent review and external priority remain open. It does not determine the exact constant or improve the current unconditional numerical bracket on its own.

**Theorem.** For 1 <= W <= 2, put d=W-1. Then

    A >= 1/3 + d^(3/2)/6.

Moreover H >= 1/2 and A >= 13/96 + 3H/8. The sharp joint bound on A from the family of centered unit-energy trapezoid graphs alone is as follows. If d>0 and H>=W/(4 sqrt(d)), it is WH/2. Otherwise, writing q=2(H-sqrt(H^2-1/4)) in (0,1], it is

    A >= 1/3 + d^(3/2)/6 + (1-q)^3(q+3)/(24q).

These bounds are attained for that restricted witness family, not claimed for the full universal-cover problem. The [width-one transfer](width-one-lower-agent98.md) strengthens to

    C_1 <= A + d H - max(d^(3/2)/2, 2H d^2/W),

where C_1 denotes the infimum of area of width-one universal covers. In particular, conditional on the existing exact C_1>=787/2000 certificate, every universal cover of area <=368000001/10^9 has

    21/20 < W < 169/125 (=1.352).

The previous estimates allowed W up to about 1.472 and down to about 1.039. At the numerical upper bound 0.39779735, the new cap is W<1.531 (using A<3978/10000). This is a geometric pruning result; the interval (1.05,1.352) is still nonempty. The formulas provide sharper certified width and height caps for the adaptive shift search without new branching or heuristic assumptions.

## 1. The layer-length obstruction

Write U,L for upper and lower vertical endpoints over horizontal support [0,W]. Then w=U-L is nonnegative concave, H=max w, and A=integral w. For h in [0,H], let E_h={x:w(x)>=h} and let B(h) be its length. E_h is a nonempty closed interval, possibly a point. The inclusion

    (1-t) E_h + t E_k subset E_((1-t)h+tk)

follows from concavity of w. Lengths of intervals add under Minkowski addition, so B is concave and nonincreasing, B(0)=W, and A=integral_0^H B(h) dh by the layer-cake formula. These statements also hold for vertical sides and plateaus; endpoint values do not affect the integral.

For each 0<h<=1/2, let f_h be the symmetric graph on [0,1] with ordinates 0 at 0 and 1, equal to h on [2h^2,1-2h^2], and affine on each remaining interval. Its squared derivative energy is 2h^2/(2h^2)=1, including the centered tent at h=1/2. Any permitted placement preserves vertical deviation from the endpoint chord in absolute value. The chord and the graph lie in K, hence the vertical thickness above the translated plateau is at least h. It follows that

    H>=1/2; B(h)>=P(h):=1-4h^2 for 0<=h<=1/2.

Also W>=1, and A>=WH/2>=W/4 from the tent below w (or the line from (0,W) to (H,0) below B). Thus W>=2 is already impossible under any area target below 1/2.

When d=W-1 in [0,1], let a=sqrt(d)/2. The line from (0,W) to (a,P(a)) is W-4 sqrt(d) h, tangent to P at a. Concavity gives this lower bound on B for 0<=h<=a. Integrating that line followed by P up to 1/2 gives exactly

    A >= 1/3 + d a/2 - (2/3)a^3
      = 1/3 + d^(3/2)/6.

In particular, for T>=1/3 and A<=T<1/2, (W-1)^3<=36(T-1/3)^2. This squared inequality uses only rational arithmetic for rational width cutoffs.

## 2. Sharp joint height bound and reusable rational inequality

For any rational or real 0<=a<=b<1/2<=H, the chords on [0,a] and [b,H] and the parabola on [a,b] imply

    A >= a(W+1-4a^2)/2 + F(b)-F(a) + (1-4b^2)(H-b)/2,
    F(t)=t-4t^3/3.

In particular a=0,b=1/4 gives A>=13/96+3H/8. More generally, replacing W by any known Wmin<=W and A by T yields the exact rational upper bound

    H <= b + 2(T - a(Wmin+1-4a^2)/2 - F(b)+F(a))/(1-4b^2).

Take the minimum with 2T/Wmin. Any upper bound below 1/2 excludes the branch outright. This is convenient in the range-sensitive tilted rounding certificate: it bounds both shear slope and expansion penalty, with rational inputs and no numerical root solver trusted.

For the sharp formula, assume first H<W/(4 sqrt(d)) when d>0 (or d=0). Set a=sqrt(d)/2 and b=H-sqrt(H^2-1/4)=q/2. Then a<=b<=1/2; the right tangent line to P at b passes through (H,0), since 1-4b^2=8b(H-b). The concatenation of the left chord, P, and the right chord is concave, nonnegative and nonincreasing on [0,H]. Each piece is a necessary lower bound on B. Its integral is the preceding formula (with limiting b=H=1/2 allowed), and substitution of a and H=(1+q^2)/(4q) gives

    1/3+d^(3/2)/6+(1-q)^3(q+3)/(24q).

In the other regime H>=W/(4 sqrt(d)), the single chord W(1-h/H) majorizes P: the maximum of P(h)-W(1-h/H) over all real h is -d+W^2/(16H^2)<=0. The chord is itself necessary by concavity, so the sharp bound is WH/2. Both formulas agree at the transition.

To prove sharpness **for these witnesses only**, take B_* equal to the displayed piecewise envelope, or the single chord in the other regime. Define K_* by 0<=y<=H, |x-W/2|<=B_*(y)/2. It is compact convex by concavity of B_*, has width W and maximal vertical thickness H, and has area integral B_*. A centered copy of each f_h is contained: for 0<=y<=h its horizontal superlevel interval has length 1-4hy<=1-4y^2<=B_*(y). In particular all these graphs fit directly, no shear needed. The construction is NOT a cover certificate for arbitrary oscillating graphs.

## 3. Improved width transfer

Use the area-preserving affine sandwich of A98: a shear places K within a vertical span of exactly H. Namely an affine ell with U-H<=ell<=L exists by separation of the hypograph of U-H and the epigraph of L, and subtracting ell gives 0<=y<=H. Form the horizontal Minkowski expansion K+([-d,0] x {0}) and crop to the strip [0,1] x R. The cropped body is universal: every unit graph placement starts at a horizontal coordinate in [0,d], and translating it back to start at zero is included by the expansion. Its area is at most A+dH minus the original two tail integrals over [0,d] and [1,W], as these tails are present in the expansion outside the crop (the left one translated by -d). The tails are disjoint up to endpoints for d<=1.

At any layer h the total length of E_h in those tails is at least (B(h)-(1-d))_+, since the intervening interval has length 1-d. On [0,sqrt(d)/2] this lower bound is at least 2d-4 sqrt(d)h. Integration gives the new lower bound d^(3/2)/2 for the discarded tail area. The existing concavity-only tail estimate of A98 is 2H d^2/W. Taking the maximum proves the strengthened transfer.

For A<=T=368000001/10^9, the rational joint bound gives H<=8(T-13/96)/3 <621/1000. If d<=1/20, the function (621/1000)d-d^(3/2)/2 is increasing on this interval (its derivative is >=621/1000-3/(4 sqrt(20))>0). Using sqrt(1/20)>=223/1000, the transfer gives

    C_1 <= T+621/20000-223/40000 = 0.393475001 < 787/2000,

a contradiction. The upper width cutoff follows by comparing (44/125)^3 with 36(T-1/3)^2. Thus W is confined to the stated open interval. Both conclusions depend on A<=T, and the lower-width exclusion additionally depends on A98's width-one certificate.

## 4. General graph-hull contraction and limits of thickness-only reasoning

There is a useful exact characterization of the thickness profiles supplied by individual graph hulls. If f is continuous with f(0)=f(1)=0 and square-integrable derivative, let U_f be its least concave majorant, L_f its greatest convex minorant, and w_f=U_f-L_f. Then w_f is nonnegative concave, has zero endpoints, and

    integral (w_f')^2 <= integral (f')^2.

For piecewise-affine f, the upper/lower hulls are piecewise affine with chord endpoints on f. On each chord interval the chord slope is the average slope of f. Thus in the derivative L2 inner product <f',U_f'>=||U_f'||^2, and <f',L_f'>=||L_f'||^2. Expanding squares gives

    ||f'||^2-||U_f'-L_f'||^2 = ||f'-U_f'-L_f'||^2 >= 0.

For general f, interpolate it on successive dyadic meshes. The interpolants converge uniformly, with energy no larger than that of f by Cauchy-Schwarz on each interval. Both hull operations are 1-Lipschitz in the sup norm (order preservation and commutation with constants), so their thickness profiles converge uniformly to w_f. Bounded derivative energies yield a weakly convergent derivative subsequence in L2; testing against interval indicators identifies its weak limit as the derivative of w_f, and weak lower semicontinuity gives the inequality. Every nonnegative concave zero-endpoint unit-energy thickness profile is realized by taking f equal to that profile.

For any such profile with thickness >=h on [u,v], h>0, Cauchy-Schwarz on [0,u] and [v,1] implies

    1 >= h^2/u+h^2/(1-v) >= 4h^2/(1-(v-u)).

Hence the maximal possible length of a single height layer is exactly 1-4h^2, attained by f_h. This explains why the new necessary single-layer envelope is optimal for its witness class. Improvements in the central width band need simultaneous constraints on several heights, horizontal placement, or the relative vertical positions of upper and lower hulls.

The exact horizontal feasibility condition for a finite set of height knots is also useful. Write E_h=[l(h),W-r(h)]; l and r are convex, nonnegative and nondecreasing. For a graph-hull thickness profile with knots (x_i,h_i), including (0,0),(1,0), a translate of the profile lies below w iff the intervals [l(h_i)-x_i,W-r(h_i)-x_i] for the shift intersect. By the one-dimensional interval intersection criterion this is equivalent to

    l(h_i)+r(h_j)<=W+x_i-x_j for every i,j.

Concavity of w gives containment between knots; reflection swaps the knot abscissae. This is a linear exact shift-elimination relaxation for thickness. It is not sufficient for placing the actual graph hull, whose midline must also be accommodated up to an affine function.

## Reproducibility

[sims/ThinWidth7.lean](../sims/ThinWidth7.lean) checks the three rational integration/tangency identities and the three rational width-cutoff comparisons in Lean 4.36.0-rc2, standard axioms only. The continuum geometry and Hilbert-space argument above are analytic, not claimed to be fully formalized. The previous range and width-one certificates are separate dependencies; neither is rerun for this theorem. No original-problem count change.
