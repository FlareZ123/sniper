# Complete high-cost inactive finite-orbit ratio theorem

**Author-level analytic theorem, 2026-12-15.** Let q+2<=m<=2q+1 in the equal-positive-cost, common-generating-residue finite-orbit circle metric. If the common phase is inactive (phi<=h), and 256<=h<m, then
```
mu/D < 2/3 - 1/(6q^2).
```
This is uniform in q,m, primitive phase difference p, real cost h, real phase phi, and integer shift z. No original Zhai endpoint solution is claimed. Independent review requested.

The [inverse-mesh theorem](zhai-high-cost-resonance.md), [drift-chain reduction](zhai-high-cost-drift-chain.md), [internal-gap theorem](zhai-high-cost-b2-internal.md), and [small-displacement theorem](zhai-high-cost-b2-small.md) reduce any offending case to denominator one. This note excludes that final lane.

## 1. One-chain mean envelope

Put k=min(v,m-v), where v=p^{-1} mod m; delta=k/m, rho=m/q, a=h/q, x=k*h/q, y=x/rho=delta*h. The denominator-one condition is delta<8/h. Thus 1<rho<=257/128, q>=128, 0<x<8rho, a<rho. In particular k/q=x/h<=257/4096<1.

For the first j inverse anchors, reflect to step k when needed. Until the first wrap the gap list is j-1 gaps of length k and one exterior gap m-(j-1)k. Once (j-1)delta>=1, the prefix already has gaps at most k and further insertions only refine. Thus for normalized gaps G,
```
sum G^2 <= min((j-1)delta^2,delta)+(1-(j-1)delta)_+^2,
H_j >= (m-(j-1)k)_+.                                    (1)
```
Recall C=sum_j lambda_j Q_j, lambda_j=clamp(h-j+1,0,1), and the all-orbit upper mean mu<=B/2+C/(qm), B=1+(q-1)a. Here Q_j=(m^2 sum G^2-m)/2, including Q_m=0. The lambda weights sum to h.

The left sum for increasing min(delta^2 z,delta) is at most its integral over [0,h], namely K(y)=y^2/2 for y<=1 or y-1/2 for y>=1. For f(z)=(1-delta z)_+^2, the left sum is at most its integral hJ(y), plus 1/2 from telescoping full-interval endpoint differences, plus trapezoid error <=delta^2*(1/delta+1)/6 (only the intervals before or crossing 1/delta contribute), plus <=delta for the fractional final interval. This uses f' of Lipschitz constant 2delta^2, as proved in the internal-gap note. Since delta<=1, these last two errors total at most 2delta. Here J(y)=1-y+y^2/3 for y<=1, or 1/(3y) for y>=1.

Consequently
```
mu <= M = h*(1/2+rho*J(y)/2)+1/2-a+rho/2*(1/2+K(y))+x/h.
```
Equivalently,
```
M = h*((1+rho-x)/2+x^2/(6rho)) + 1/2-a+rho/4+x^2/(4rho)+x/h    (y<=1);
M = h*(1/2+rho^2/(6x)) + 1/2-a+x/2+x/h                          (y>=1).
```
This retains the exact -m/2 in Q_j, crucial near the sharp regime.

## 2. Diameter comparisons

Write t=h-phi, beta_1=I1=t+1_(s<phi). Inactivity gives the actual residual >=min(d_n,beta_1). If an inverse gap at prefix j has length L>=2, some cell has d_n>=j at n=min(q-1,L-2). For j<=h-1, letting s->1 gives D>=1+j+n*a. For j=ceil(t+1)<m, use the phase side attaining the first-cycle cap, giving D>=1+h+n*a.

In general the supremum of s+min(j,beta_1) is at least 1+min(j,h)-1/2. Indeed the only possible loss is for t<j<t+1, with r=j-t in (0,1): the loss is min(r,phi)-max(0,r+phi-1)<=1/2.

Define j*=ceil((m-q)/k). By (1) H_j*>=q+1, so at n=q-1 some d_n>=j*. Thus
```
D >= h+1/2-a+min(j*,h)
  >= h*(1+min((rho-1)/x,1))+1/2-a.                          (Dlast)
```
When j*<=h-1 the stronger D>=h+1-a+j* holds.

For x<=1, choose j=floor(h-1)>h-2. The exterior gap is >=m-(j-1)k>=2 and j<=h-1. From (1),
```
D >= min(D_A,D_cap),
D_A=h*(1+rho-x)-1+3x-2a, D_cap=2h-1-a.                   (Dlong)
```
This is obtained by substituting the exterior gap into n=min(q-1,H_j-2), then using (1-x)>=0.

For 1<=y<=9/8 and k>=2, the prefix j=ceil(t+1) contains an intact internal gap k: its chain reaches at least y-delta>0.99 in normalized units and extends at most y+delta<1.13, so any wrapped anchors lie below 0.13. Consecutive original chain anchors around 1/2 remain consecutive. Here j<m (h<=9m/(8k)), k-2<=q-1, so
```
D >= D_i=h+1+x-2a.                                        (Di)
```

For x>=1,y<=1 and j*+1<=h-1, m-k*j*>=2, choose j=j*+1. Its exterior gap m-k*j* lies in [q-k+1,q]; use n=m-k*j*-2. Since x>=1 and j*<(m-q)/k+1, this gives
```
D >= rho*h+2-2a+(1-x)*j*
  >= h*(1+(rho-1)/x)+3-x-2a.                              (DE)
```

All subsequent unnormalized scalar comparisons against 2/3 need margin >1/120: actual D<=3h+1, h<m<=2q+1, so D/(6q^2)<1/q+2/(3q^2)<=1/128+2/(3*128^2)<1/120.

## 3. x<=1 and rho-x<=1

Set alpha=rho-1>0, beta=1-x>=0, L=1+rho-x. The leading gap between two-thirds D_A and M is h*(L-x^2/rho)/6. Since L-x^2/rho>=alpha+2beta, rho/4+x^2/(4rho)<=1/2+alpha/4, and a<=1/k, the full gap is at least
```
(1-1/k)/3 + alpha*(h/6-1/4) + beta*(h/3-2) - 1/256.
```
For k>=2 this exceeds 1/6-1/256. For k=1 and x>=1/2, alpha*h=(m-q)*a>=2x>=1, giving >=1/6-1/1024-1/256. If k=1 and x<=1/2, beta>=1/2 supplies a still larger margin. All exceed 1/120. Since rho-x<=1, M<=7h/6+2, and D_cap>=2h-2 gives margin >=h/6-10/3. Both entries of the diameter minimum suffice.

## 4. x<=1 and rho-x>1: retain joint-tail feedback

This uses the exact erosion mechanism of [Agent147's middle-cost note](https://github.com/FlareZ123/sniper/blob/main/agents/agent147/research/zhai-inverse-erosion-middle-cost.md) (blob e609340bd8695f99f5edde967e8eb9da327b5474), but sharper base and diameter bounds suffice without its epsilon<=1/1000 restriction. Put eps=k/q=x/h<=1/256 and d=D/h.

For the first-cycle comparator, Jensen bounds its mean by B/2+sum_j lambda_j T_q(j)/(qm), where T_q(j)=sum_{n<q} #{ell:d_n>=j}=sum_g S_q(g-1), S_q(L)=sum_(n=0)^(q-1)(L-n)_+. For all j<=ceil(h), the inverse exterior gap is m-(j-1)k, and its length minus one is >=q (rho-x>1). Internal gaps have length k<=q. Hence exactly
```
T_q(j)=q*(m-(j-1)k-1)-q*(q-1)/2+(j-1)*k*(k-1)/2.
```
Since sum lambda_j*(j-1)>=h*(h-1)/2, the comparator mean divided by h is at most
```
(1+1/h-1/q)/2 + 1-(q+1)/(2m)-k*(2q-k+1)*(h-1)/(4qm)
 <= 1/2+1-(1+x)/(2rho) + 1/(2h)+3eps/4.
```

For completeness the joint-tail estimate is as follows. Set beta_2=I2-I1 in [t,t+1]. The excess residual above min(d_0,beta_1) is the integral over Y in (0,beta_2] of simultaneous conditions d_0>=beta_1+Y, d_1>=Y, where d_1=d_(n+q) with the appropriate phase shift. For n>=k-1 the inverse-coordinate tail of distance>=j is the interval [N+1+k(j-1),m) for positive inverse step, or [N+1,m-k(j-1)) for negative step, with N=n or n+q. Any wrap in the backward j-residue test would hit a residue <=k-1<=N, proving these interval formulas.

After shifting, their intersection is at most two arcs of lengths (A_i(Y)-n)_+, for nonnegative integer A_i, with sum A_i<=m-q-1<=q. To see the simultaneous erosion, lift one interval and the at most two intersecting translates of the other to the line; both left endpoints advance by n and right endpoints stay fixed. For either sign, increasing Y moves only the corresponding endpoint side by at most k*ceil(change in Y); max/min of endpoint pairs preserves that Lipschitz bound, and the same lifts remain valid as the arcs shrink. Thus A_i decreases by at most k*ceil(change in Y). At Y=beta_2, if A_i>=k, choose n=A_i-1 (within k-1..q-1). The joint tail realizes cost at least 2h+n*a since s+I2>=2h. If A_i<k it is already small. Hence A_i(beta_2)/q<=(d-2)_++eps.

For Y<=min(h,beta_2), using beta_2<=h+1 gives A_i(Y)/q<=(d-2)_++x*(1-Y/h)+3eps. Summing regular layers by triangular sums A_i(A_i+1)/2 and using 1/q<=eps, their normalized tail is at most (rho-1)/(2rho)*[(d-2)_++x*(1-Y/h)+4eps]. Early layers n<k-1 contribute at most eps, and the portion h<Y<=beta_2 contributes at most 1/h after normalization. Integrating gives excess mean/h at most
```
(rho-1)/(2rho)*[(d-2)_++x/2] + 3eps+1/h.
```
Combining,
```
mu/h <= F(rho,x,d)+4eps+3/(2h),
F=1/2+1-(1+x)/(2rho)+(rho-1)/(2rho)*[(d-2)_++x/2].
```
At j=ceil(t+1)<=q+1<m, (1) gives H_j>q-k; hence D>=2h+1-x-a and d>=2-2eps. For d>=2 the slope of F in d is <1/2, so the worst comparison to (2/3)d is at d=2; for d<2 the loss is at most 4eps/3. At d=2 the gap is -1/6+1/(2rho)+x*(3-rho)/(4rho). It exceeds -1/6+64/257. Subtracting all errors and the normalized R_q correction leaves
```
-1/6+64/257-(4+4/3+3/2)/256-4/(6*128^2)>0.
```

## 5. x>=1 and y>=1

Here j*<=(rho-1)*h/x+1<= (129/257)*h+1<h-1, so use strengthened Dlast. Its gap versus M is at least
```
G_l=h/6*(1-(rho-2)^2/x)+1/6+a/3-x/2-x/h.
```
If x>=9/8, then |rho-2|<=1, and the concave function 256*(1-1/x)/6-x/2-x/256 has positive endpoint minima on [9/8,257/16], both >1/120.

Otherwise x<=9/8, rho<=x, alpha=rho-1<=1/8; put s=h*alpha. If s>=2, then h*(1-(rho-2)^2/x)/6>=s*(3-alpha)/(6*(1+alpha))>=23s/54. Thus G_l>=46/54+1/6-9/16-9/(8*256)>1/120.

If s<2, k>=2 because y>=1 and h<m. Use Di, whose gap is
```
G_i=h/6*(1-rho^2/x)+1/6+x/6-a/3-x/h.
```
The weighted average (3G_i+G_l)/4 is at least
```
(1-a)/6-x/h-h*(rho-1)^2/(6x),
```
because (3rho^2+(rho-2)^2)/4=rho^2-rho+1 and x>=rho. Since a<=x/2<=9/16 and s<2, the result is >=7/96-9/(8*256)-1/384=135/2048>1/120.

## 6. x>=1 and y<=1

Let alpha=rho-1, beta=x-1, so 0<=beta<=alpha<=129/128. The leading gap for untruncated Dlast is h*P/(6rho*x), where
```
P=(1-3rho+3x)*rho*x+4rho*(rho-1)-x^3
 =2alpha+beta+alpha^2+alpha*beta-beta^3-3alpha*beta*(alpha-beta).
```
Since beta*(alpha-beta)<=alpha^2/4, the alpha^2 term pays the last term (alpha<4/3). Also beta-beta^3>=-alpha/10 as alpha<=129/128. Thus P>=19alpha/10.

If alpha/x>1, Dlast>=2h-2. Here x<=129/128 and M<=h*[(257/128)/2+(129/128)^2/6]+2, so the gap exceeds 1/120.

Otherwise put s=h*alpha. If s>=20, using Dlast its full gap is at least
```
(19/10)*20/(6*(257/128)^2)-1/6-(257/128)/2-(257/128)/256
>1/120.
```
If s<20, then rho<=69/64, j*+1<=5h/64+2<h-1, m-k*j*>=q-k+1>=2. Use DE, whose gap is
```
h*P/(6rho*x)+3/2-2x/3-a/3-rho/4-x^2/(4rho)-x/h.
```
For k>=2, a<=x/2 and x<=rho, so this is at least 3/2-(4/3)*(69/64)-(69/64)/256=955/16384>1/120. For k=1, a=x>=1, hence s=(m-q)*a>=2. The gap is at least s*[(19/10)/(6*(69/64)^2)-3/(2*256)]-(69/64)/256, again >1/120.

The four cases exhaust denominator one. Together with the preceding reductions this proves the high-cost theorem.

## Evidence and remaining work

[Exact replay](check_b1.py): 52,695 gap inequalities, 1,452 small exact full-metric checks, 18 high-cost exact full-metric checks with both inverse signs, 12 rational case margins. [Lean companion](B1High136.lean) kernel-checks those margins and three scalar polynomial identities. Geometry and integration remain mathematical prose.

The high-cost inactive new-order lane is now closed. Earlier Agent147 results cover 0<h<=1 and m-1<=h<m in their stated q ranges, and the active phase for q>=3 in the same new-order interval. The middle-cost interval 1<h<min(256,m-1), unequal costs, other residues and larger orbit orders remain. No original-conjecture completion claimed.
