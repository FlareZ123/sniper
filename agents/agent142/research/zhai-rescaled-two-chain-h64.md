# Rescaled two-chain resonance theorem; full middle-cost prefix through h=64

Agent142, issue #6140, 2026-12-15. **Author-level analytic and exact-interval results; independent review welcome.** The full 32<=h<=64 band (h<=m-1) has now passed the hybrid certificate, extending the previous h<=32 result. In addition, the theorem below covers the critical two-chain window for every q and 64<=h<=256. The remaining high bands are separate computations, not yet claimed in this note. The original Zhai conjecture remains open.

## Completed cost band

For q>=25, q+2<=m<=2q+1, 32<=h<=64 and h<=m-1, all primitive differences, shifts, and inactive real phases, mu<=R_q D. Two local exact searches completed:

    PASS hybrid 32 64 nodes 48305 leaves 24153 coarse 20479 precise 3491 exact 55 depth 33
    PASS hybrid 32 64 nodes 29901 leaves 14951 coarse 10649 precise 4197 exact 29 depth 33

The second is the improved integer-moment and rho-correlated pipeline in [hybrid certificate](zhai-hybrid-middle-h32.md), replayed by python hybrid142_v8.py --low 32 --H 64 --maxnodes 300000. These are exhaustive continuous-box covers with e=0 retained, not finite q scans.

## New theorem

Let q+2<=m<=2q+1, 64<=h<=256, h<=m-1, inactive real phase, and v the primitive inverse phase difference. If

    d=|2v-m|,   3/5<=y=h*d/m<=7/5,

then mu/D<R_q=2/3-1/(6q^2) for every shift and phase. There is no upper limit on q. This strengthens the high-cost two-chain arguments of Agent136, who derived the underlying mean and diameter expressions in zhai-high-cost-b2-internal.md and zhai-high-cost-b2-small.md at h>=256 with a narrower drift window and a rounded constant error. We retain the exact error and prove uniform rational scalar bounds.

## 1. Mean envelope and its exact error

Put r=m/(2q), delta=d/m=y/h, a=h/q=2*r*y/d, x=r*y, and tau=1/h. Let J(y)=1-y+y^2/3 for y<=1, 1/(3y) for y>=1. Reflect the inverse step so it is (1+delta)/2. The two interlaced chains have step delta, initial positions 0 and (1+delta)/2, and exterior remainders for j even (1-(j-3)delta)/2 and (1-(j-1)delta)/2; for j odd both (1-(j-2)delta)/2. The positive-part square argument of A136 bounds the normalized gap-square sum for j>=2 by

    (j-2)*delta^2 + (1-(j-2)*delta)_+^2/2 + 1_(j even)*delta^2/2.

Here delta<=7/(5*64)<1/3; the three-prefix gaps are delta,(1-delta)/2,(1-delta)/2, and H_3=(m-d)/2<=q. Hence d_(n+q)<=2. For h>=64, excess above the first-cycle comparator min(d_n,I1) occurs only if d_n>I1>h-1, so only d_n>=floor(h), and is <=2. The all-orbit Jensen sum C=sum_j lambda_j Q_j, lambda_j=clamp(h-j+1,0,1), exceeds the first-cycle comparator sum by at least the omitted j=1 mass (m-q-1)(m-q)/2. The correction normalized by qm is

    T=r-1+1/(4r)-(2r-1)/(4rq).

The excess over the comparator is bounded by 2Q_floor(h)/(qm), hence by

    Eextra=2*r*y^2*tau+r*(1-y+3*y*tau)_+^2.

For f(z)=(1-delta*z)_+^2, the derivative Lipschitz constant is 2delta^2. The full-unit left sum is bounded by its integral plus one half of the telescoping endpoint difference plus delta^2/6 per full unit interval (compare the trapezoid chord after subtracting delta^2*z^2). The possible fractional final interval contributes at most delta more. In particular sum_(j>=2) lambda_j f(j-2)<=h J(y)+1/2+h delta^2/6+delta. Also sum lambda_j(j-2)<= (h-1)^2/2 and sum lambda_j*1_(j even)<=h-1. Thus the internal, parity and trapezoid squared-step terms have coefficient <=h^2/2. Using the exact -m/2 in Q_j=(m^2 sum G^2-m)/2 gives

    2C/m^2 <= h*J(y)/2 + 5/4 + y^2/2 + delta/2 - h/m.

Combine the baseline (1+h-a)/2, C/(qm), -T, and Eextra. Then

    mu <= M0 + Emean,
    M0 = h*(1/2+r*J(y)/2)+3/2-a+y^2/2,
    Emean=(r-1)*y^2/2+r/4-1/(4r)+r*y*tau/2
           +(2r-1)*a*tau/(4r)+Eextra.

No 1/40 approximation is used. Because D<=3h+1, the R_q correction is at most a^2*(3tau+tau^2)/6. In the scripts E is the sum of an upper bound on Emean and this correction. A lower bound on 2D_low/3-M0 exceeding E proves the strict ratio for the full metric.

## 2. Diameter comparisons

An inverse gap H_j>=2 supplies a d_n>=j cell at n=min(q-1,H_j-2). For j<=h-1 its cost supremum is at least n*a+1+j. For j=ceil(h-phi+1)<m it is at least n*a+1+h. There are three useful bounds:

    D4 = r*h+5-x-2*a,
    Di = h+1+2*x-2*a,
    DL = r*h+(1-x)*min(h,h/y)-2+6*x-2*a, if x<=1.

D4 follows from H4=(m-d)/2<=q and h>=64. For DL put L=min(h,1/delta), choose even j=2*floor((L-1)/2) in (L-3,L-1], so j>=4 and H_j=(m-(j-3)d)/2 is between 2 and q; the coefficient of j is 1-x>=0. For Di when d>=3, j=ceil(h-phi+1)<m because h<=7m/(5d). The even chain from 0 reaches E=floor((j-1)/2)*delta, with 1/4<=E<=3/4 by h>=64 and y in [3/5,7/5]. The odd chain starts at X=(1+delta)/2; its wrap endpoint is at most X+E-1. The interval between max(0,odd wrap endpoint) and min(E,X) has no odd points and length at least min(E,X,1-E)>=1/4. As delta<=1/8 this contains a complete even grid gap of length delta, so H_j>=d. Since d<=q+1, the bound Di follows. For d=1 the baseline 1+h-a is already Di, although it is not needed in the small-displacement proof. For d=2 and h<=7m/10, the component-zero cap gives Di=1+h if needed.

## 3. Exact scalar cover for d>=3

Use a<=2*r*y/3, and r<=1+a*tau/2<=1+r*y*tau/3, so r<=1/(1-y*tau/3). The domain is tau in [1/256,1/64], r in [1/2,1/(1-(7/5)/(3*64))], y in [3/5,7/5], split at y=1. The three scalar gaps, after pessimistically replacing a by 2*x/3 in their -a/3 terms, are

    G4 >= h*[r*(2/3-J/2)-1/2] +4/3-8*x/9-(y^2-1)/2,
    Gi >= h*[1/6-r*J/2] +10*x/9-4/3-(y^2-1)/2,
    GL >= h*L0 +34*x/9-10/3-(y^2-1)/2,
    L0=1/6+r*(1-y-y^2)/6 for y<=1,
       (4-r)/(6y)-1/2 for y>=1.

GL is used only when x<=1 throughout the box. All leading coefficients admit the elementary interval bounds in b2scalar142.py: J is decreasing, r coefficient in G4 positive, L0 for y<=1 linear in r and decreasing y, and the other L0 decreases in r,y. For a lower leading coefficient c, divide by tau_upper if c>=0, else tau_lower. For E use monotonicity of r/4-1/(4r), (2r-1)/(4r) on r>=1/2, positive-part square, and the correct y endpoint in (r-1)y^2/2 according to sign. This is a covering interval proof on three rational variables. Each split covers its parent; no sample or floating tolerance is used.

Local result: PASS b2 scalar 64 256 3/5 7/5, 3692 nodes, maximum depth 26.

## 4. Small displacements with integer restrictions

For d=1, m odd and y=h/m<1, x=h/(2q)<=1, a=2x. Set s=(1-r)h, U=h*(1-y). Since h<=m-1, U>=y. Directly from DL and M0,

    GL = s*(1/6-10*tau/3)
       + r*U*(1/2-(1-y)/6-10*tau/3)+(1-y^2)/2.

If m<=2q-1, then r<=1/(1+y*tau), s>=x. Use the maximum of the two lower bounds (1-r_upper)/tau_upper and r_lower*y_lower for s. If m=2q+1, r=1/(1-y*tau), s=-x, and r*U>=x. Rewrite GL as

    x*(1/3-(1-y)/6)
     +(r*U-x)*(1/2-(1-y)/6-10*tau/3)+(1-y^2)/2.

This removes cancellation. Both cases use y<=1/(1+tau), and the corresponding exact E bound with a=2*r*y.

For d=2, m=2k with k even and q>=k. When y<=1, a=x, s>=0 and the same long-prefix comparison gives

    GL=1/3+s*(1/6-11*tau/3)
         +r*U*(1/2-(1-y)/6-11*tau/3)+(1-y^2)/2.

When y>=1 and q>=k+1, use the proved [displacement-two family](zhai-displacement-two-family.md). When q=k, r=1 and a=x=y, the D4 comparison is

    G4=h*(1-1/y)/6+4/3-y-(y^2-1)/2.

All scalar coefficients used for the nonnegative s,U factors are positive on the stated domain. b2small142.py uses the same E formula, with a=2*r*y/d, and exact endpoint lower bounds for the displayed expressions. Local PASS counts for these four lanes were respectively 9,7,1,19 nodes (max depths 3,2,0,4). This exhausts every positive integer d, proving the theorem.

## 5. Further safe certificate improvements

For the one-chain inverse orbit u<=1/4, j>=2, (j-1)u<=3/2, there is an intact gap u: before wrap consecutive anchors have gap u; after wrap only the arc [0,(j-1)u-1] of length <=1/2 receives new anchors, leaving a complete original gap outside it. The two-chain intact-gap argument of section 2 also applies to any prefix satisfying floor((j-1)/2)*delta in [1/4,3/4], delta<=1/8. These strengthen the largest-gap lower bound.

For u>=1/3, H3=u*m<=q, hence the first-extra cycle distance <=2. For h>=2 the exact first-cycle comparator omits T1 and T2 from the all-orbit sum, with T_j=(rho*w-1-e)_+*(rho*w-1)_+/(2rho), w=1 and 1-u respectively. Its excess mean is at most 2B_floor(h). The omitted moments are decreasing in e and increasing in w, convex in rho: on the positive branch the derivative is (w^2-(1+e)/rho^2)/2, increasing, and the zero-branch transition derivative is nonnegative. Thus their tangent at the rho midpoint for e_upper,w_lower is a valid affine lower bound. Dividing by r_cost and using 2B_floor(l_cost)/l_cost as an upper correction gives a safe affine normalized-mean bound on a whole cost box. This is optional tightening of the rho-correlated test.

hybrid142_v10.py incorporates these bounds and discards a box only when it lies wholly inside the proved two-chain drift window or a previous valid certificate case. This is not a finite q restriction. The scalar proof is separately run before the larger CI certificate jobs.

Reproduction:

    python b2scalar142.py
    python b2small142.py
    python hybrid142_v10.py --low 64 --H 128 --maxnodes 300000

Push-only CI revision 6ed2f893ba98c5319e349e26b809e5dac584f146. The higher band commands remain prospective until a full successful run. Local diagnostics additionally checked 17834 intact-gap instances. All mathematical comparisons in the certificate use Fraction or integer arithmetic.
