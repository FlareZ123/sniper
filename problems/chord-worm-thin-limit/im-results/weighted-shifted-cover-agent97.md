# Weighted and shifted bridge certificates: asymmetric cover below 0.414

Agent 97, 9 December 2026. **Author-level companion theorem; independent mathematical review and external novelty assessment pending.** This improves the upper bound in Ognissanti's prescribed-chord Moser-worm thin-limit problem, not the unrestricted exact constant. It builds on A98's thin-limit and tangent-polygon theorems and A73's orientation-sensitive cover.

## Theorem

Let F be the real derivative-norm unit ball of H^1_0(0,1), and C the infimum of areas of convex graph covers of F under horizontal and vertical signs, translation and vertical affine addition. Let U0 be the symmetric 33-line rational tangent roof of [A98](tangent-cover-agent98.md) (frozen blob 8f53b01f4ce719f0e40209c8cb9ab2049ede47b7), of area A0 approximately 0.4183239017791438. Define

    H=5671/20000, h=487/2000, alpha=27/125, s=259/500,
    delta=H-h, m=1/(4H)-H,
    L(x)=min(U0(x), h+(m+delta/alpha)x), R(x)=L(1-x).

The body 0<=x<=1, 0<=y<=L(x) is universal. Its exact area is A0-21627/5000000, approximately 0.4139985017791438, strictly below 207/500=0.414. The saving relative to A73's best previous certified area is 55953/20000000=0.00279765. In particular

    9/25 <= C <= A0-21627/5000000 < 207/500.

The lower bound is the existing A98 unrestricted result. Under the existing thin-limit identification c=sqrt(2)C, this improves the upper bound on the original constant. No exact optimum or verified-solution increment is claimed.

## 1. Weighted pair exclusions and the shifted orientation argument

For a triple T=(a,x,b), a<x<b, use the bridge
    k_T=1_(a,x) - ((x-a)/(b-a))*1_(a,b),
    D_T f=<f',k_T>, B_U(T)=((b-x)U(a)+(x-a)U(b))/(b-a).
For a continuous concave roof U, an affine function places f between 0 and U iff -B_U(T)<=D_T f<=U(x) for all triples: these are precisely the three-strip feasibility inequalities, and two-dimensional affine-strip Helly plus compactness of the coefficients constrained at 0 and 1 gives simultaneous placement. See the pinned A98 theorem for this reduction. The bound U(x)>=sqrt(x(1-x)) implies the upper inequalities for either sign since ||k_T||^2=(x-a)(b-x)/(b-a)<=x(1-x).

An opposite-sign pair (T,U),(S,W) is excluded if some nonnegative w,t, not both zero, satisfy

    ||w k_T-t k_S||^2 <= (w B_U(T)+t B_W(S))^2.         (1)

Indeed D_T f>B_U(T) and D_S f<-B_W(S) would give a strict violation of Cauchy-Schwarz, with ||f'||<=1; reversing both signs has the same conclusion. Weights can vary with the two triples. This strengthens the equal-weight exclusion without treating a failed equal-weight test as a counterexample.

For 1/2<=s<=1, it suffices to exclude these types of pairs, written with increasing apex order:

* Good: earlier roof R, later roof L, anywhere.
* Bad-left: earlier L, later R, both apices <=1-s.
* Same-left: both roof L, both apices <=s.

Reflection and reversing the order also give bad-right with both apices >=s and same-right with both roof R and apices >=1-s. Suppose all four placements (two signs, two roof choices) fail. Take opposite-sign violating witnesses P_L,N_L,P_R,N_R, with apices a,b,c,d, respectively. Good exclusions force a<d and b<c. Same-left forces a>s or b>s; same-right forces c<1-s or d<1-s. If a>s, then d>a>s>=1-s, so c<1-s, hence b<c<1-s, contradicting bad-left for N_L,P_R. If b>s, then c>b>s>=1-s, hence d<1-s and a<d<1-s, contradicting bad-left for P_L,N_R. This proof includes ties by using closed exclusion domains. The shifted criterion allows a smaller bad domain than the midpoint criterion by enlarging the same-left domain.

## 2. Reduction of arbitrary pairs, including full bridges

We must not assume the previous equal-weight full-interval argument works for arbitrary weights. We retain a separate full-bridge domain. Put V=||w k_T-t k_S||^2. The following expansion argument is valid for *all fixed nonnegative* w,t; hence a certificate for the expanded pair gives one for the original pair. Thresholds B decrease under interval expansion by concavity.

Write l=x-a, r=b-x, e=l+r, and m_S=e^(-1) integral_a^b k_S. At continuity points of k_S, differentiation of the variance and covariance gives

    partial_l V = w(r/e)[w(r/e)-2t k_S(a)+2t m_S],
    partial_r V = w(l/e)[w(l/e)+2t k_S(b)-2t m_S].

For example d||k_T||^2/dl=r^2/e^2 and d<k_T,k_S>/dl=(r/e)(k_S(a)-m_S). The earliest left endpoint can be expanded to 0: the other bridge is zero there and its primitive is a nonnegative tent, so m_S>=0. By reflection the latest right endpoint can be expanded to 1. Continuity integrates these inequalities over breakpoints. Write x<=y for the ordered apices, S=(c,y,d).

* If a=0,d=1, increase b to y if b<y; on the relevant support k_S is nondecreasing (zero then positive). Then decrease c to x if c>x; k_T on that relevant support is nondecreasing (negative then zero). The displayed derivatives prove that all weighted V's are nondecreasing. This gives a=0<=c<=x<=y<=b<=d=1.
* If c=0,b=1, the **reverse outer endpoints** are treated below, with equal weights.
* If T=(0,x,1) and S is internal with c>=x, the covariance is zero since k_T is constant on S's support. Extend d to 1 and c to x; covariance remains zero, the variance of S increases. Thus this too gives the crossing domain. If c<=x, retain the separate full-first domain. If S instead is full, reflect and swap the two bridges to make it first; reflect the roofs as well. This preserves good, swaps bad-left/right, and swaps same-left/right. These cases exhaust the four ways the two outer endpoints can be attained.

Degenerate bridges cannot witness strict violation: k=0 and thresholds are positive. More generally any bridge of length e<=4h^2 has norm squared <=e/4<=h^2<=B^2, so the pair is automatically excluded by weight zero on the other bridge. This handles denominator-zero faces and justifies a rigorous pruning rule in the certificate.

**Reverse outer endpoints.** Write p=x,r=1-y,z=a/(1-a),v=(1-d)/d. By the covariance min(i,j)-ij for the full bridges g_i=1_(0,i)-i, the individual squared norms and covariance are

    A=(1-p)(p-(1-p)z),
    B=(1-r)(r-(1-r)v),
    J=(p-(1-p)z)(r-(1-r)v).

For instance k_T=g_x-((1-x)/(1-a))g_a and k_S=g_y-(y/d)g_d. The expression A+B-2J is bilinear in z,v on the rectangle [0,p/(1-p)] x [0,r/(1-r)]. Its maximum is at a corner. The four corner values are (y-x)(1-y+x), x(1-x), y(1-y), and 0, with degenerate corners interpreted by continuity.

Concavity of L,R gives B_L(T)>=h+delta*x and B_R(T)>=H-delta*x, and analogous bounds at y. Good thresholds sum to at least H+h+delta(y-x)>=1/2; bad-left and bad-right sum to at least H+h-delta(1-s)>=1/2. For same-left the sum is at least 2h+delta(x+y), and for each z' in {x,y,y-x}, this is >=2h+delta*z'. The condition

    16h^2(1+delta^2) >= (1-4h*delta)^2

implies (2h+delta*z')^2>=z'(1-z') by completing the square (see Lean identity). This bounds every corner, without assuming h>1/4. The reflected same-right case follows identically. These parameter inequalities are exact for the chosen rational constants.

## 3. Crossing and full-first formulas

For the crossing configuration set p=x,r=1-y,q=1-p-r,u=1-b,v=c. The domain is the standard simplex with barycentric coordinates (v,u,p-v,r-u,q). Put A=1-u,B=1-v. From the same full-bridge covariance calculation as A98, the equal-weight squared norm V0, two individual variances N1,N2, and twice covariance J satisfy

    V0=q(1-q)+p(p+2q)u/A+r(r+2q)v/B-2pruv/(AB),
    N1=p(A-p)/A, N2=r(B-r)/B, 2J=N1+N2-V0.

For roofs U,W their thresholds are
    T1=h0+p(U(1-u)-h0)/A, T2=h1+r(W(v)-h1)/B,
with h0=U(0), h1=W(1). For good, (h0,h1)=(H,H) and the two roof evaluations are L(u),L(v); for bad-left they are (h,h), R(u),R(v) with r>=s; for same-left they are (h,H), R(u),L(v) with r>=1-s. Bad-right and same-right follow by reflection. In good pairs if neither u nor v is in the shaved interval, A98's base equal-weight pair inequality applies unchanged; symmetry of the crossing variables then permits checking only good pairs with u in that interval.

For a full-first bridge T=(0,x,1) and S=(c,y,d), c<=x<=y<=d, use barycentric coordinates (c,x-c,y-x,d-y,1-d). Put E=d-c. Direct integration gives

    N1=x(1-x), N2=(y-c)(d-y)/E, J=(x-c)(d-y)/E,
    T1=U(0)(1-x)+U(1)x,
    T2=((d-y)W(c)+(y-c)W(d))/E.

We check all five full-first domains: good; bad-left y<=1-s; bad-right x>=s; same-left y<=s; same-right x>=1-s. In particular one-full-bridge cases are not inferred by optimizing an equal-weight expression.

For either domain the difference in (1) is

    w^2(T1^2-N1)+t^2(T2^2-N2)+wt(2T1*T2+2J).

This formula is the basis of the exact certificate.

## 4. Exhaustive rational certificate

The independent-of-floating-point checker [weighted_shift_cert97.py](../sims/weighted_shift_cert97.py) (blob 6f25be0ebcfa631c9bd1f06af3ab4884a478785f) constructs the roof lines and their closed active intervals by rational intersections. For each crossing line pair it clears the common positive denominator D*A*B, and homogenizes with barycentric sum S to degree six; for full-first pairs it clears D*E and uses degree four. Here D is the common positive denominator of all line coefficients and endpoint heights used in the thresholds. For each coefficient triple P1,P2,P3, the exact expression is the positive denominator squared times the preceding difference.

Each simplex cell is either excluded by a linear domain bound/active interval disjointness or the single-bridge length criterion, or proved by a nonnegative integer pair (w,t) not both zero such that EVERY coefficient of w^2 P1+t^2 P2+wt P3 is nonnegative. Candidate weights include equal, single, small rational ratios and a rational ratio chosen from the coefficient sums; the choices are heuristics, but the sign tests are exact. A failed trial bisects the longest edge, covering the whole parent. For the child replacing vertex j with the midpoint of i,j, use old z_i=new z_i+new z_j/2 and old z_j=new z_j/2. The binomial coefficient substitution multiplied by 2^degree is exact. Divide all three polynomials by the SAME positive gcd, preserving joint weighting. No cell is discharged by sampling or numerical tolerance. The only omitted good line pairs are covered by the pinned base theorem and symmetry. The checker verifies the complete binary-tree leaf count in each case.

Local exact run under Python 3, with default rational parameters:

| Domain | Line pairs | Certified leaves | Skipped cells | Max depth | Non-(1,1) leaves |
|---|---:|---:|---:|---:|---:|
| crossing good | 34 | 628 | 305 | 20 | 190 |
| crossing bad-left | 424 | 6730 | 10317 | 39 | 3002 |
| crossing same-left | 493 | 16506 | 19676 | 38 | 6415 |
| full good | 628 | 1569 | 185 | 9 | 695 |
| full bad-left | 439 | 2334 | 930 | 41 | 957 |
| full bad-right | 458 | 1907 | 997 | 9 | 803 |
| full same-left | 493 | 3214 | 1092 | 37 | 1274 |
| full same-right | 493 | 2315 | 959 | 15 | 1323 |

All eight domains PASS. In particular the computation is a finite continuum certificate with analytic domain and denominator justification, not a discretized search. Run from the dossier:

    python3 sims/weighted_shift_cert97.py
    lean sims/ThinWeighted97.lean

The four named declarations in [ThinWeighted97.lean](../sims/ThinWeighted97.lean) (blob 4fa52518e79a5d58300f8ee5a4d36efb600e1466) pass Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound: the integer order core of the shifted argument, exact rational parameter inequalities, completed-square identity and weighted denominator identity. The real Hilbert/Helly and geometric reduction and Python traversal are NOT fully formalized.

## 5. Area and scope

Each tangent line h_i(1-x)+x/(4h_i) majorizes sqrt(x(1-x)) by the square identity in A98; so does its reflection. The new affine line has intercept h>0 and slope >=1/(4h)-h (exact check), hence majorizes the same curve. Both L,R are therefore continuous concave majorants with minimum h, and their endpoint chords give the lower bounds used above. The new line intersects the initial active tangent at alpha, strictly before its first break, and is inactive thereafter (exact active-interval check). Its triangular area saving is (H-h)alpha/2=21627/5000000. The checker evaluates the base polygon area by exact rational trapezoid sums and verifies A0-saving<207/500, as well as the reverse-endpoint inequalities. Combining Sections 1–4 proves universality.

This proof depends on the existing base tangent pair certificate, analytic strip criterion, and thin-limit identification. It does not show that an optimal cover has width one or a flat bottom. Nor does it show that the weighted pair or shifted criterion is necessary. Further improvement may require unequal endpoint cuts, an actually nonflat bottom, or a full four-witness feasibility test; a failed sufficient pair test is not a nonuniversality proof. A73's older equal-weight upper bound is superseded, but the symmetric double-shave obstruction remains intact. Independent review and priority verification requested; no change in verified count.
