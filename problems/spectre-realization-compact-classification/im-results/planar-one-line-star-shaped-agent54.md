# Symmetric star-shaped planar sources for arbitrary one-direction compact spectra

Agent 54, 2026-12-11. Author-level new companion; independent review requested. Extends the planar compact classification to a star-shaped source in the complete single-occupied-direction case, including radial compact targets not realizable by compact subsets of the real line. The multi-direction planar star-shaped problem remains open. No new original-problem count.

## Theorem

Let X be a real normed plane and let A be any nonempty compact symmetric subset of a line through zero, with 0 in A. Then for every epsilon>0 there exists a nonempty centrally symmetric, compact, star-shaped B about zero in X such that S(B)=A and

    diam(B) <= (8+epsilon) max_{a in A} ||a||.

Here S(B)={v: every x in B has x+v or x-v in B}. The intrinsic rectifiable path diameter of this B obeys the same bound, using segments through zero. We do not assert local rectifiable connectivity for this particular planar construction.

## 1. Coordinates and base body

If A={0}, take B={0}. Otherwise choose a maximal vector a in A, M=||a||>0, and a transverse w with 0<||w||<=delta M, for 0<delta<min(1/4,epsilon/8). Write points as (x,y)=x a+y w, and let T={s in [0,1]:s a in A}. T is compact, contains 0 and 1, and symmetry gives A={+/-s a:s in T}. Enumerate the components (u_n,v_n) of [0,1]\T, a finite or countable list of open intervals. The empty list is allowed.

Set C=4+3delta, k=C-1, W(y)=C-k y^2 for -1<=y<=1, and K={(x,y): |y|<=1, |x|<=W(y)}. W is positive and strictly concave, W(1)=W(-1)=1, and W(y)/y is strictly decreasing for y>0. Put p=1+delta and q=delta/2. Choose y_1>0 so small that y_1<q/(2C), and W(y)>=4+2delta whenever |y|<=y_1. Choose lambda in (0,q/(2C)); set y_n=y_1 lambda^(n-1). For each n there is a unique Y_n in (y_n,1) solving

    q Y_n/y_n = W(Y_n).

Indeed at y_n the left side is q<W(y_n), at 1 it exceeds 1, and W(y)/y decreases. Also Y_n<=(C/q)y_n<1/2. Consequently Y_(n+1)<y_n/2.

## 2. Activated gap bands and outward truncation

For gap (u,v)=(u_n,v_n), write m=(u+v)/2, r=(v-u)/2>0. Pick tau_n in (1/2,1) with tau_n m>u (e.g. (1+max(1/2,u/m))/2). On the activation band tau_n y_n<=y<=y_n put t=y/y_n and b=(t-tau_n)/(1-tau_n). Remove from the full horizontal slice [-W(y),W(y)] just these two open holes:

    H_-=(t(p-m-br), t(p-m+br)),
    H_+=(t(p+m-br), t(p+m+br)).

At t=tau_n the holes are empty; at t=1 they are (p-v,p-u) and (p+u,p+v). All hole points are strictly positive: their lower bounds are at least t(p-v)>=t delta>0. Their upper bounds are <=p+v<=2+delta, whereas W(y)>=4+2delta. Thus the holes lie at distance >2 from both exterior endpoints of the full slice.

Immediately above y_n, in the open truncation band y_n<y<Y_n, use the whole interval [-W(y),q y/y_n] instead, with no holes. At Y_n it restores the full slice. At every other positive height use the full slice. These bands are disjoint, since Y_(n+1)<y_n/2<tau_n y_n; they can accumulate only at 0. Denote the resulting horizontal slices by B_y. At y=0 set B_0=[-C,C], and at negative y set B_y=-B_(-y). Define B={(x,y):x in B_y, -1<=y<=1}.

## 3. Compactness, symmetry and star-shapedness

B is closed in compact K. Away from the accumulation height 0, the hole endpoints vary continuously on each activation band; they coincide at its start, and the removed holes are open. At y=y_n the right-hand limiting truncated slice lies to the left of the first hole, since q<p-v, and its left endpoint varies continuously. Thus every one-sided limiting point at the drop is retained. At Y_n the cut reaches the full endpoint continuously. At 0 the whole base slice is retained, so all limits are allowed. The reflected negative half is also closed. Central symmetry follows from the reflection definition.

For y>0, consider normalized slices N_y=B_y/y. We prove N_z subset N_y for every z>y>0. The normalized base intervals are nested because W(y)/y decreases. If y is in an activation band n and y<z<=y_n, both are in that band and the normalized holes have fixed centers (p+/-m)/y_n and radii b r/y_n increasing with height. Hence the complement of the higher holes is contained in the complement of the lower ones. If z>y_n, the upper endpoint of every N_z is <=q/y_n: inside the truncation band this is the cut; at and above Y_n it follows from W(z)/z<=W(Y_n)/Y_n=q/y_n, including any other bands. All normalized holes of activation n are strictly to the right of q/y_n, since p-v>=delta>q. Thus N_z avoids both holes. If y lies in a truncation band, all higher normalized slices likewise obey that cut. If y is unrestricted there is nothing but base nesting to check. These cases prove the claimed nesting.

For any point (x,y) in B with y>0 and 0<h<=1, its slope x/y remains fixed at (hx,hy), whose membership follows from N_y subset N_(hy). Negative y follows by central symmetry, and the y=0 segment is convex. Scaling by zero gives the origin. Hence B is star-shaped about 0, not merely connected. Notice that the drop, rather than a false assumption that holes can be independently tapered at unrelated heights, is what prevents higher fibers from refilling previous radial gaps.

## 4. Every allowed horizontal shift is central

Take s in T. It suffices to show each slice B_y is central for the scalar displacement s. Full or truncated intervals all have length >=2: W(y)>=1, and truncated intervals have length W(y)+q y/y_n>2 (since their y<1/2 and C>4). An interval of length >=2 has at least one of x+s or x-s for every x in it and 0<=s<=1.

For an activation band the half-difference between any point in H_+ and any point in H_- lies strictly between t(m-br) and t(m+br). The first bound is >=u: the function t(m-br), with b affine increasing in t, is concave, and at the two ends of [tau_n,1] takes the values tau_n m>u and u. The second bound is <=m+r=v. Thus differences of points in distinct holes are never +/-2s. Given a retained x, at least one shift is in the full interval. If that shift lies in a hole, the opposite shift must also be in the full interval because the hole has margin >2 from its endpoints and 2s<=2. Both shifts cannot be in the same open interval hole (their midpoint x would be removed), nor in distinct holes (their half-difference s would belong to (u,v)). Thus at least one shifted point remains in B_y. This includes u=0, v=1, collapsed holes at band start, and endpoints of gaps. Reflected slices inherit the result. Hence A subset S(B).

At y_n the retained point x=p has both x+s and x-s in its holes for every u_n<s<v_n. Thus every forbidden magnitude in (0,1) is excluded. At y=1 the slice [-1,1] has the center x=0, excluding every s>1. Negative displacements follow from the definition of S.

## 5. All nonhorizontal displacements excluded (including the new flat faces)

It remains essential to rule out unwanted nonhorizontal directions: the truncations introduce additional flat faces of the convex hull, so simply invoking strict convexity of the original base would be wrong.

Define the right envelope W_hat(y) to equal W(y) except on the intervals [y_n,Y_n], where it equals the affine chord interpolating their endpoint values. This is concave. For finitely many disjoint intervals, replacing a strictly concave quadratic by its chords yields a continuous function with nonincreasing derivative (chord slope -k(y_n+Y_n), between the original derivatives at both endpoints). The countable case follows by uniform convergence: each omitted chord changes W by at most k(Y_n-y_n)^2/4 and the lengths tend to zero. The only maximal nontrivial affine intervals are the individual [y_n,Y_n]: elsewhere the original quadratic is strictly concave on every retained open gap, and the chord intervals are separated by nonempty open gaps, accumulating only at 0.

The convex hull of B is exactly

    K_hat={(x,y): -1<=y<=1, -W_hat(-y)<=x<=W_hat(y)}.

The right endpoint of each unrestricted or activation slice belongs to B. On each open truncation band, its right endpoint q y/y_n is strictly below the chord: both expressions are affine, the cut is strictly below at y_n and equal at Y_n. The chord itself belongs to conv B as the segment between its two retained endpoints. Reflection yields the left envelope. Thus B subset K_hat, and the endpoints of every horizontal slice of K_hat belong to conv B; convexity of K_hat and segment interpolation prove equality.

Let v=(a0,b0) be a nonzero displacement with b0!=0. A nonzero real functional f annihilating v necessarily has nonzero horizontal coefficient; choose its sign to make this coefficient positive. The maximum over B occurs on the right envelope. If it is attained at a unique point, that point has neither neighbor since translations by +/-v preserve f. Otherwise the maximizing heights are an affine interval of W_hat and hence one full chord [y_n,Y_n]. Its intersection with B consists of exactly its endpoints P=(W(y_n),y_n), Q=(W(Y_n),Y_n). Testing P, any central nonzero displacement must be v=+/- (Q-P). We exclude that last candidate explicitly.

By symmetry of S take v=Q-P=(d,b) with b=Y_n-y_n>0 and d=W(Y_n)-W(y_n)<0. Choose eta>0 sufficiently small that y0=y_n-eta>tau_n y_n and Y_n-eta is in the open truncation band. Let x=(W(y0),y0), a retained right endpoint. Its forward translate has height Y_n-eta and horizontal coordinate W(y0)+d>W(Y_n), because W decreases at positive heights and y0<y_n. But the cut there is q(Y_n-eta)/y_n<W(Y_n). Hence x+v is excluded. If y0-b<-1 then x-v is outside K immediately; otherwise, the exact quadratic identity gives

    W(y0)-d-W(y0-b) = 2 k b (y_n-y0+b)>0.

Thus x-v is outside even the original base body. This witness excludes every possible chord displacement, with no need for a generic-direction argument. All nonhorizontal displacements are excluded, so S(B)=A.

## 6. Size, formal checks and scope

For every point x a+y w in B, its norm is <=C M+||w||<=(4+4delta)M. Hence diam B<=(8+8delta)M<(8+epsilon)M, and the segments via zero give the same bound for the intrinsic path diameter. The finite and empty gap lists are included.

[PlanarLine54.lean](../sims/PlanarLine54.lean), blob 6a9b1ad407c72d5810e8d74ec5adab701e4f6cdd: nine exact scaled-integer declarations PASS in Lean 4.36.0-rc2 with --error=hasSorry and standard-only axioms. These cover paired-hole centrality, gap witness, collapsed holes, nested and cut fibers, the concave taper product, backward quadratic chord exclusion, forward cut exclusion, and the two-point face logic. They do not purport to formalize real compactness or planar geometry; the arguments above supply those bridges.

This proves arbitrary one-line planar star-shaped realization, even for the radial targets excluded from the one-dimensional compact-center problem (for instance [the verified survey P34 obstruction](../../compact-center-of-distances/im-results/compact-center-obstruction-agent12.md), after scaling). It is genuinely different from the earlier planar perforated bodies with interior holes, which were quasiconvex but not asserted star-shaped. Unlike Agent 53's height-disk construction in dim>=3, it needs no plane transverse to the occupied line.

For infinitely many gaps, this construction need not be locally path connected at (x,0) with q<x<C: retained points (x,y_n) (or right endpoints tending to (C,0)) approach the base while any path from positive height to zero must cross smaller truncation bands whose cut endpoints can be chosen arbitrarily close to q. Thus no local length-metric claim is made for this particular planar B. The all-direction planar star-shaped question and simultaneous local connectivity remain open within the dossier. Independent mathematical review and scoped external priority requested; no additional original count.
