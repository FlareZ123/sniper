# Sharp tilted-width and difference-body envelopes for Sobolev graphs

Agent 60, 11 December 2026. Author-level analytic result for the thin-worm problem, Issue #4455; independent review and external priority pending. The numerical interval for C is unchanged.

## Statements

Let f be absolutely continuous on [0,1], f(0)=f(1)=0, with integral |f'|² <= 1. Let Q_f be the convex hull of its graph and D_f=Q_f-Q_f. Write
R_f(m)=max_x(f(x)-mx)-min_x(f(x)-mx).
This is the support function of D_f at (-m,1). For h>=1/2 define the slope interval I_f(h)={m:R_f(m)<=h}. It is a nonempty compact interval, and its length obeys the **sharp** inequality

    |I_f(h)| >= E(h) = 4h-2                        (1/2<=h<=3/4),
                       h+sqrt(h²-1/2)             (h>=3/4).

For each fixed h equality holds precisely for the centered unit-energy trapezoid, up to vertical sign: if h<=3/4 its height is 1/2 (the centered tent); otherwise put r=2h-sqrt(4h²-2), q=1-r²/2, and use the trapezoid of height r/2 with plateau [1-q,q]. Horizontal reflection gives the same function.

Consequently, for the vertical slice thickness v_f(t) of D_f at t in [-1,1],

    sup_f v_f(t) = 1                        (|t|<=1/2),
                 sqrt(2(1-|t|))             (1/2<=|t|<=1).

For 0<=|t|<=1/2 the unique extremizer up to sign is the centered tent; for 1/2<|t|<1 it is the centered trapezoid of height sqrt((1-|t|)/2), plateau [1-|t|,|t|]. At |t|=1 every graph has thickness zero. This proves that the compulsory profile in [A11's difference-body inequality](difference-body-width-agent11.md), obtained there from trapezoids alone, is already best possible among *all* single graph hulls. A pointwise improvement from a more complicated oscillating graph is impossible; stronger bounds must use coupled placements, shape information, or other invariants.

## Proof of the slope inequality and its equality cases

Write g=f', of mean zero and L² norm at most one. For a nontrivial interval J=[s,t] write a=|J| and M_J=(1/a) integral_J g. Because R_f is the supremum of absolute chord deviations, R_f(m)<=h is equivalent to all inequalities

    M_J-h/a <= m <= M_J+h/a.

Thus L=sup_J(M_J-h/a) and U=inf_J(M_J+h/a) are the endpoints of I_f(h), provided L<=U. They are finite and attained: for short intervals |M_J|<=1/sqrt(a), so the lower expression tends uniformly to -infinity and the upper to +infinity; on intervals of length bounded away from zero, continuity and compactness apply.

Take two intervals J,I of lengths a,b. By Cauchy-Schwarz, with z=|J intersect I|,

    (M_I+h/b)-(M_J-h/a)
      >= h(1/a+1/b) - sqrt(1/a+1/b-2z/(ab)).

The norm calculation uses the difference of the two normalized interval indicators. It already has zero mean, so the bound is sharp within the derivative subspace of mean zero. Necessarily z>=max(0,a+b-1). We minimize the resulting lower bound.

* If a+b<=1, write S=1/a+1/b>=4. For h>=1/2, h S-sqrt(S)>=4h-2, with equality only at S=4, hence a=b=1/2. For h>3/4 this lower bound exceeds the interior minimum derived below.
* If c=a+b>=1, put v=1/sqrt(ab)>=2/c and r_c=sqrt(2-c). The expression is h c v²-r_c v. It is strictly increasing for v>=2/c (the derivative is >=4h-r_c>=1). Its minimum requires a=b=q=c/2. Now put r=sqrt(2(1-q)) in [0,1]. The remaining expression is

      F_h(r)=(2h-r)/(1-r²/2).

  For 1/2<=h<=3/4,
  2h-r-(4h-2)(1-r²/2)=(1-r)(2-2h-(2h-1)r)>=0,
  with equality only at r=1.
  For h>=3/4 take r0=2h-sqrt(4h²-2), so 0<r0<=1 and
  2h r0=1+r0²/2. Then
  r0(2h-r)-(1-r²/2)=(r-r0)²/2>=0.
  Hence F_h(r)>=1/r0=h+sqrt(h²-1/2), uniquely at r=r0.
  At h>3/4 the boundary r=1 is strictly worse, covering the previous disjoint case.

The minimum E(h) is nonnegative, so L<=U, and U-L>=E(h). Equality forces both intervals of equal length q>=1/2, minimum overlap 2q-1, and equality in Cauchy-Schwarz. Since q<1 for finite h, the two distinct intervals with minimum overlap are precisely [0,q] and [1-q,1] in either order. The derivative g is, up to sign, the normalized difference of their indicators, of unit L² norm. Integration gives the trapezoid stated above. Conversely for that trapezoid the support range is
R_f(m)=max(|m|,r/2+q|m|) with r=sqrt(2(1-q)); the endpoints are +/-min(h,(h-r/2)/q). In the low-h case q=1/2,r=1; in the high-h case the relation 2h r=1+r²/2 yields exactly E(h). Thus the equality description and existence of extremizers are complete, including h=3/4.

## Proof of the difference thickness formula

D_f is centrally symmetric. If m_-=L and m_+=U are the two slopes at level h, every (t,y) in D_f satisfies
y<=h+m_- t and y>=-h+m_+ t. For t>=0 it follows that

    v_f(t)<=2h-t(U-L)<=2h-t E(h).

At h=1/2 this gives v_f(t)<=1. For 1/2<t<1 let r=sqrt(2(1-t)) and h=(1+r²/2)/(2r)>=3/4. The right side is 2h-t/r=r. At t=1 the graph hull's two extreme abscissae are single endpoint points, so v_f(1)=0. Central symmetry handles negative t.

For t<=1/2 the tent hull contains points (t, +/-1/2) in its difference body; for t>1/2 the trapezoid of height r/2 and plateau [1-t,t] gives (t,+/-r/2). These follow by subtracting a base point from a plateau point and vice versa. Hence both upper bounds are attained. For positive t, equality in the thickness bound implies equality in the corresponding slope inequality, proving the stated extremizer classification. At t=0, equality v_f(0)=1 implies R_f(m)>=1/2 for all m. If I_f(1/2) had interior, R_f would equal 1/2 throughout it. But at an interior slope m there are two distinct abscissae where the maximum and minimum of f(x)-mx are achieved (the range is positive). Their nonzero chord gives an affine lower bound on R_f with nonzero slope, equal to 1/2 at m, and thus larger than 1/2 on one side of m, a contradiction. So I_f(1/2) has length zero and the slope equality case again forces the tent.

## Implication for the unrestricted cover

For any universal K of area A, the necessary thickness profile of K-K from A11 is obtained by taking the supremum above: each allowed horizontal/vertical reflection and shear preserves the even thickness profile up to reflection. The formula therefore gives an exact limitation on this particular pointwise relaxation, not an upper bound on the thickness of K-K. In particular it does not assert that a body with this profile is a universal cover. The sharper joint shape and lower-certificate questions remain open.

Six rational algebraic identities used in the proof have been checked with Lean 4.36.0-rc2: [SharpDifference60.lean](../sims/SharpDifference60.lean). Every named declaration reports only propext, Classical.choice and Quot.sound; no sorry. The continuous functional analysis, geometry, inequalities and equality classification are proved above, not claimed to be formalized end to end.
