# Exclude high-cost denominator-two resonances of displacement >=3

**Author-level analytic theorem, 2026-12-15.** This strengthens the [drift-chain reduction](zhai-high-cost-drift-chain.md). In the equal-cost common-residue finite-orbit metric with inactive phase, suppose 256<=h<m<=2q+1. If mu/D>=R_q=2/3-1/(6q^2) and the near-rational inverse approximation from that reduction has denominator two, then |2v-m| is 1 or 2. Thus all denominator-two displacements >=3 are excluded, without any bound on q.

## 1. Scope and notation

By the preceding reduction it suffices to treat d=|2v-m|>=3 and
```
r=m/(2q)>9/10,  24/25<y=hd/m<9/8.
delta=d/m, a=h/q, x=r*y=a*d/2, R=R_q.
```
In particular q>=128, r<=257/256, delta<=9/(8*256), and a<=2x/3. Put B=1+(q-1)a. Inverse-gap quantities are as in the earlier notes: H_j is the largest integer gap and Q_j=sum(g*(g-1)/2) in the first j inverse anchors. The exact metric for the current range is n*a+s+min(d_0,I_1+d_1,I_2), where d_0=d_n(ell), d_1=d_(n+q)(ell-z-ceil(phi-s)), I_k=k(h-phi)+ceil(k*phi-s). The second-cycle anchor set is full; later cycles are redundant by inactivity.

## 2. Sharper two-chain square bound and first-cycle correction

For gap statistics reflect the inverse step if needed and take v/m=(1+delta)/2. The two chains start at 0 and (1+delta)/2, each advancing by delta. For j>=2 the formal exterior remainders for even j are
```
E_0=(1-(j-3)delta)/2, E_1=(1-(j-1)delta)/2;
```
for odd j both equal (1-(j-2)delta)/2. As in the preceding drift-chain proof, use each chain's anchors in its start interval. There are at most j-2 short subintervals of length <=delta (if a chain crosses the next start, the truncated last interval replaces a full step). Any remaining interval is the positive part of its formal exterior remainder. Refinement only decreases squared-length sum. Applying the positive-part square bound with deviations +/-delta/2 gives
```
sum G^2 <= (j-2)delta^2 + (1-(j-2)delta)_+^2/2
                           + 1_(j even)*delta^2/2.          (1)
```
This also holds after overlap. For j=3 the exact gap list is delta,(1-delta)/2,(1-delta)/2, hence H_3=(m-d)/2<=q. It follows that d_(n+q)<=2 for every n>=0.

Let lambda_j=clamp(h-j+1,0,1), and C=sum_j lambda_j Q_j, including Q_m=0. Jensen gives the first-cycle comparator mean at most B/2+C/(qm)-T where
```
T=(m-q-1)(m-q)/(2qm)=r-1+1/(4r)-(2r-1)/(4rq).
```
Indeed the full inverse-arrival sum Q_j counts all N>=0, whereas the comparator counts only 0<=n<q. At j=1, arrivals range over 0,...,m-1, so the omitted part is exactly (m-q-1)(m-q)/2, and all other omitted parts are nonnegative. The true metric exceeds this comparator by at most 2 on cells with d_n>I_1>=h-1, hence only cells with d_n>=floor(h). Thus the extra mean is at most 2Q_floor(h)/(qm). By (1) it is bounded by
```
E_extra=2r*[h*delta^2+(1-y+3delta)_+^2/2].                 (2)
```

For f(z)=(1-delta*z)_+^2, its derivative has Lipschitz constant 2delta^2. The trapezoid error on a full unit interval is at most delta^2/6: subtract the quadratic delta^2*z^2 to obtain a concave function and compare chord integrals. Summing full intervals, and estimating the leftover fractional interval's left-sum error by delta, gives
```
sum_(j>=2) lambda_j f(j-2)
 <= integral_0^(h-1) f(z) dz + 1/2 + h*delta^2/6 + delta
 <= h*J(y)+1/2+h*delta^2/6+delta,
```
where J(y)=1-y+y^2/3 for y<=1, and 1/(3y) for y>=1. Also sum_(j>=2) lambda_j*(j-2)<= (h-1)^2/2, by the left-sum bound for the increasing function z. Applying (1) and Q_j=(m^2 sum G^2-m)/2 (and Q_1=(m^2-m)/2) yields
```
2C/m^2 <= h*J(y)/2 + 5/4 + y^2/2 + delta/2 - h/m.
```
Here the internal short-interval term, the even correction and the trapezoid error together are at most y^2/2, since their coefficient of delta^2 is (h-1)^2/2+(h-1)/2+h/12 <= h^2/2.

Combining, the mean satisfies
```
mu <= h*(1/2+r*J(y)/2)+2-a+(y^2-1)/2+1/40.               (M)
```
For clarity the constant error budget before the 1/40 rounding is
```
(1+81/64)/512 + 1/256 + (257/256)*delta_max/2
 + 2*(257/256)*(81/(64*256)+(1/25+3delta_max)^2/2),
delta_max=9/(8*256).
```
The first term bounds the increase from r=1 to r<=257/256 in r*(1/4+y^2/2)-1/(4r); if r<=1 it is nonpositive. The second bounds (2r-1)/(4rq); the third bounds r*delta/2; the final term bounds (2). The sum is 15638385353/671088640000<1/40.

## 3. Three diameter bounds

For j<m, inverse arrival H_j-1 gives a cell with d_n>=j at n=min(q-1,H_j-2). Its true cost is at least n*a+s+min(j,I_1). If j<=h-1 this gives D>=1+j+n*a; if j=ceil(h-phi+1) it gives D>=1+h+n*a.

**Intact internal gap.** For j=ceil(h-phi+1), the even chain from 0 extends at least (h-2)*delta/2>0.47 and at most (h+1)*delta/2<0.57. The odd chain starts at (1+delta)/2, extends at most 0.57, and can wrap only into [0,0.073). Consequently the interval [1/8,3/8] contains consecutive even-chain anchors of separation delta and no odd-chain anchors; choose e.g. the step starting at floor(1/(4delta))*delta. Thus H_j>=d. Since d>=3, y<=9/8 implies h<=3m/8, so j<m. Also d-2<=q-1. We get
```
D >= D_i = h+1+2x-2a.                                      (Di)
```

**Short even prefix.** For j=4 the chains do not overlap and H_4=(m-d)/2<=q. Hence
```
D >= D_4 = r*h+5-x-2a.                                    (D4)
```

**Long even prefix.** If x<=1, put L=min(h,1/delta), j=2*floor((L-1)/2), so L-3<j<=L-1 and j>=4. Both exterior remainders are positive, H_j=(m-(j-3)d)/2 (larger than d), and 2<=H_j<=q. Thus
```
D >= r*h+1+3x-2a+(1-x)*j
  >= r*h+(1-x)*L-2+6x-2a.
```
For y<=1 this is D_L=h+r*h*(1-y)-2+6x-2a. For y>=1 it is D_L=h/y-2+6x-2a.

## 4. Scalar comparison

Subtract the RHS of (M) *without* its 1/40 error from two-thirds of each diameter lower bound, naming the differences G_i,G_4,G_L. It suffices to show their available maximum exceeds 1/30, since actual D<=3h+1 and
```
D/(6q^2)<1/q+2/(3q^2)<=1/128+2/(3*128^2)<1/120.
```

### y>=1

Let s=(1-r)*h and u=h*(y-1)>=0. Then s>=-a/2>-1, x=r*y, and
```
G_i=(s+u)/(6y)+4x/3-4/3-a/3-(y^2-1)/2,
G_4=(s+u)/(6y)-2s/3+4/3-2x/3-a/3-(y^2-1)/2,
G_L=(s-3u)/(6y)+4x-10/3-a/3-(y^2-1)/2  (x<=1).
```
If s+u>=4, use x>9/10 and a<=2x/3 in G_i to obtain at least 16/27-1/3-17/128=437/3456>1/30.

Otherwise s+u<4. When x>=1 use the average of G_i,G_4:
```
(x-a)/3 + [u-(2y-1)s]/(6y)-(y^2-1)/2.
```
If s>=0, x>=1 implies u>=s*y, and s*u<=4, so the middle term is >=-1/384. If s<0 that term is nonnegative. Since u<5 and h>=256, y<1+5/256; also (x-a)/3>=1/9. The resulting lower bound is 104735/1179648>1/30.

When x<=1, necessarily s>=0 and u<=s*y. Use the average of G_i,G_L:
```
(8x-7)/3-a/3 + (s-u)/(6y)-(y^2-1)/2.
```
Again s*u<=4 gives middle term >=-1/384. We have x>=r>=63/64 and y<=65/64, so (8x-7)/3-a/3 >= (22x-21)/9 >=7/96. The resulting lower bound is 447/8192>1/30.

### y<=1

Put u=h*(1-y)>=0, s=(1-r)*h as before. If x<=1, the leading term of two-thirds D_L minus the leading mean is s/6+r*u*(1/2-u/(6h)). Hence
```
G_L >= s/6+r*u*(1/2-u/(6h)) +34x/9-10/3
     = 4/9+s*(1/6-34/(9h))+r*u*(1/2-u/(6h)-34/(9h)).
```
Both coefficients are nonnegative since h>=256, u/h<=1/25. If s<0, then s>=-a/2>=-1/3. Thus G_L>=4/9-1/18=7/18>1/30.

If x>=1 use G_4. Here s<=0, r*u<=-s, and its leading difference is -s/2-r*u/6-r*u^2/(6h)>=0. The remaining terms are >=4/3-8x/9>=4/3-8*(257/256)/9=127/288>1/30.

Every case has strict positive margin after both errors. This proves mu/D<R_q for d>=3, all real h,phi in the stated scope, independently of z.

## 5. Evidence and limits

[Exact Python replay](check_b2_internal.py) checks 25,070 square-gap inequalities and 2,841 high-cost intact-gap/long-prefix cases, plus the rational margins. [Lean companion](B2Internal136.lean) kernel-checks the error budgets, five case margins, coefficient signs and even variance identity. The geometric and integral arguments are analytic prose, not fully Lean-formalized.

The denominator-two high-cost residual now has displacement 1 or 2, corresponding to exact inverse relations 2v=m+/-1 or 2v=m+/-2. The denominator-one residual and other cost regimes remain. No original-conjecture completion claimed.
