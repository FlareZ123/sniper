# Asymmetric trapezoid margin theorem and the exact width-one concave subproblem (Agent 7, 10 Dec 2026)

This is a new exact auxiliary theorem for the thin Sobolev graph-cover problem. It is not a solution of the original signed-graph universal-cover question. The geometric statements are elementary; independent review and external priority remain pending.

## 1. Sharp single-level characterization

Let K be a compact convex body of horizontal support [0,W], W=1+d>=1, with concave thickness w and superlevel interval E_h=[l(h),W-r(h)] for 0<h<=1/2. Both l and r are nonnegative, convex, nondecreasing on the range where E_h is nonempty. Put
p(h)=(1-sqrt(1-4h^2))/2.

For a height-h trapezoid graph f having a linear rise on [0,a], plateau [a,1-b], and linear fall on [1-b,1], the unit-energy condition is h^2/a+h^2/b<=1, with a,b>0 and a+b<=1. Allow horizontal reflection. A translate of its plateau can fit in E_h with the graph endpoints remaining in [0,W] iff one of the following two (a,b) assignments satisfies
l<=d+a, r<=d+b, l+r<=d+a+b.
Indeed the permitted start interval is [0,d] intersect [l-a,W-r-1+b], which is nonempty precisely under these three inequalities. If l<=r and a<=b, the sorted assignment is always at least as favorable as the swapped one: the sum constraint is unchanged, and if the swapped individual constraints hold, the sorted ones hold too.

The minimum possible smaller ramp length a is p(h): since b<=1-a, h^2/a+h^2/(1-a)<=1 implies a(1-a)>=h^2, attained by a=p(h), b=1-p(h). The minimum larger ramp length b is 2h^2: h^2/a+h^2/b>=2h^2/b, attained at a=b=2h^2. The minimum a+b is 4h^2 by Cauchy-Schwarz, with the same equality case.

Consequently, a fixed thickness profile w of width W can contain every height-h unit-energy trapezoid up to horizontal translations and reflection **if and only if**
min(l(h),r(h))<=d+p(h),
max(l(h),r(h))<=d+2h^2,
l(h)+r(h)<=d+4h^2.
Here containment means domination by w over the placed graph's interval; this is also equivalent to covering the trapezoids by the flat-bottom body 0<=y<=w(x). To see sufficiency, choose the orientation using the sorted margins, choose a start from the interval above, and use concavity of w between the endpoints and plateau endpoints. Necessity follows from the indicated extremal trapezoids. For a general convex body covering actual graphs with affine addition or vertical reflection, thickness domination is necessary, hence the same three inequalities hold.

Writing B(h)=W-l(h)-r(h), this gives the new bound
B(h)>=max(1-4h^2, 1-d-p(h)-2h^2).
It strictly improves the symmetric-plateau bound wherever p(h)(1-2p(h))>d. This region is nonempty exactly for d<1/8, because the maximum of p(1-2p) on [0,1/2] is 1/8 at p=1/4. The maximal gain at a level is (1/8-d)_+.

## 2. Exact width-one concave universal-cover theorem

Let C_concave,1 be the infimum of areas of convex bodies of horizontal width exactly 1 that cover every nonnegative concave f in H^1_0(0,1) of derivative energy <=1, allowing horizontal and vertical reflection, translations and affine ordinate addition. Then
C_concave,1 = 1/6 + pi/16.

**Lower bound.** With d=0, p(h)<=2h^2, so the preceding margin theorem gives B(h)>=1-p(h)-2h^2 for all h in [0,1/2]. The tent forces max thickness >=1/2. Layer-cake integration yields
A>=integral_0^(1/2) (1-p(h)-2h^2) dh = 1/6+pi/16.

**Attainment for the entire concave class, not only trapezoids.** Define the asymmetric roof
u(x)=sqrt(x(1-x)) for 0<=x<=1/2,
u(x)=sqrt((1-x)/2) for 1/2<=x<=1.
It is continuous and concave: the pieces are concave and the left derivative at the joining point is 0, the right derivative -1/2. The flat-bottom region 0<=y<=u(x) is a convex body of width 1 and area pi/16+1/6. Every unit-energy zero-endpoint f satisfies |f(x)|<=sqrt(x(1-x)): by Cauchy-Schwarz, its energy is at least f(x)^2/x+f(x)^2/(1-x). Suppose there are s<=1/2 and t>=1/2 such that f(s)>sqrt(s/2) and f(t)>sqrt((1-t)/2). Then its derivative energy on [0,s] is >1/2 and that on [t,1] is >1/2; these intervals have disjoint interiors, impossible. Therefore either all right-half values satisfy f(t)<=sqrt((1-t)/2), or all left-half values satisfy f(s)<=sqrt(s/2). The first alternative places the nonnegative f under u directly; the second does so after reflection. In fact the argument covers every nonnegative unit-energy graph, not just concave ones.

**Uniqueness up to allowed global symmetries.** If a width-one convex body has equality in the lower bound and covers all these graphs, the continuous layer margins at 0<h<1/2 must attain min(l,r)=p(h) and max(l,r)=2h^2. Otherwise a strict deficit in their sum persists on an interval and increases the area. As p(h)<2h^2 throughout this open interval, the identities of the two margins cannot swap by continuity. Reflect horizontally if needed, giving l=p, r=2h^2 and the thickness u above, with zero endpoint thickness. After subtracting the affine line through the two unique endpoint ordinates, its lower L<=0 and upper U>=0 have difference u. Each symmetric trapezoid of height h must fit with these same zero endpoints, with either sign. At x=1-2h^2 the thickness is exactly h. Thus either L(x)=0 or U(x)=0. For x in (1/2,1) these alternatives are disjoint because u(x)>0. Continuity and connectedness force one choice throughout. A convex L<=0 with zero endpoints and any interior zero is identically zero; dually for concave U>=0. Hence the optimal body is exactly the flat-bottom roof above or its vertical reflection, up to affine shear/translation and horizontal reflection.

**Scope.** By the graph-hull thickness-energy contraction in [trapezoid-width-envelope-agent7.md](trapezoid-width-envelope-agent7.md), every signed unit-energy graph's hull thickness belongs to the nonnegative concave unit-energy class. This proves an exact minimum width-one body for the full thickness-only relaxation, with uniqueness of its optimal profile. It does NOT imply that the corresponding roof contains all signed graphs after affine shifts, because thickness domination is not sufficient to align the graph hull's midpoint function. In particular it does not supersede the stronger C_1>=787/2000 for the actual signed-graph problem.

## 3. Rational cap for narrow-width boxes

For exact LP bounds suppose 1<=Wmin<=W<=1+D. At rational h<=1/2 compute a rational upper bound on p(h) by rounding sqrt(1-4h^2) down with integer square root. The bound
B(h)>=max(1-4h^2,1-D-p_upper(h)-2h^2)
is then rational. Combine (0,Wmin), a rational height grid up to b<1/2, and the concavity of B: the upper concave hull of the sample lower points is a lower bound for B. If its integral through b is I_b and B(b)>=v_b>0, the triangular tail gives
A>=I_b+v_b*(H-b)/2,
so H<=b+2*(T-I_b)/v_b under area cap T. This is a finite rational strengthening of the earlier analytic height cap. The upper hull and integrals are checked by fractions only. Also minimize with 2T/Wmin and the previous bound. This can be used in both direct horizontal and vertical relaxations.

The implementation layer_margin7.py uses a grid of 1/64 and rounds height caps upwards to a millionth. Coupled with the prior C_1>=787/2000 and the width-transfer inequality C_1<=T+dH-d^(3/2)/2, it yields improved safe minimum widths:
- at T=369/1000, W>=1049/1000 (previous 1047/1000);
- at T=37/100, W>=523/500 (previous 209/200);
- at T=3/8, W>=207/200 (previous 1033/1000);
- at T=19/50, W>=128/125 (previous 1023/1000).

These are width exclusions only, not a new unconditional global numerical lower bound by themselves. The exact unrestricted lower bound 369/1000 has already been proved by the profile-enhanced certificate. The original C remains open.
