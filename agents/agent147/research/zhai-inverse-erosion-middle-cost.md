# Exact inverse-coordinate erosion and a uniform middle-cost theorem

Agent147, issue #6140, 2026-12-15. **Author-level analytic result; independent review needed.** The previous finite-order Zhai model uses equal positive jump costs, common generating residue, q components, phase-difference order m, scaled circle circumference m, primitive p, a=h/q, q*u=z+phi, 0<=phi<1. This note treats inactive phi<=h.

## 1. General erosion identity, arbitrary finite order

Write v=p^{-1} mod m, r=v*ell mod m, t=h-phi. At phase s in [0,1), excluding the offset n*a and baseline s, the literal route through k complete cycles is
I_k(s)+d_(n+k*q)(ell-k*z-ceil(k*phi-s)),
I_k=k*t+ceil(k*phi-s). The true residual w_n is the minimum over k>=0. Inactive t>=0 implies I_k>=0 and w_n>=0.

Fix a height y>0. For each k with j_k=ceil(y-I_k)>0, w_n>=y requires the shifted distance to be >=j_k. In inverse coordinates this means avoiding every circular integer interval
[v*(k*z+ceil(k*phi-s)+i), v*(k*z+ceil(k*phi-s)+i)+n+k*q] mod m,
i=0..j_k-1. Let F_n(s,y) be the union of all these forbidden intervals (only finitely many relevant k, because I_k>=k*h-1). The union is exactly F_0+[0,n] on the cyclic group. Since y>0, k=0 contributes at least one forbidden point. If F_0 is the whole circle the tail is empty. Otherwise let L_i(s,y) be the positive integer lengths of the complement gaps of F_0. Forward Minkowski dilation of the forbidden set by [0,n] erodes each such gap from its left by n. Consequently the tail count is exactly

    #{ell : w_n(s,ell)>=y}=sum_i (L_i(s,y)-n)_+.

This holds for all n, all primitive inverse steps, all finite orders and all cycle counts. Define S_q(L)=sum_(n=0)^(q-1)(L-n)_+; for L<=q it is L(L+1)/2, otherwise q*L-q(q-1)/2. Integrating gives the exact mean
mu=1/2+(q-1)*a/2+(1/(qm))*integral_s integral_(y>0) sum_i S_q(L_i) dy ds.
Also if L=max_i L_i>0, D>=s+y+a*min(q-1,L-1); conversely D is the supremum of these values and the baseline 1+(q-1)*a. This is a joint mean/diameter formula, not just a counting inequality. For m<=2q+1 beyond the first extra-cycle price, F_0 already contains an interval of q+1 points, so sum_i L_i<=r0=m-q-1<=q and S_q is untruncated triangular. It is an alternative to the earlier one-layer inverse moments, retaining all phase correlations.

## 2. Uniform theorem for small inverse density

Assume q+2<=m<=2q+1, 0<=phi<=h, h>0. Let
k=min(v,m-v), epsilon=k/q, b=m/q, x=k*h/q.
If epsilon<=1/1000 and at least one of
x<=19/20, b>=7/6, x>=11/10
holds, then

    mu/D < R_*=133333/200000 < R_q=2/3-1/(6q^2).

Thus, at arbitrarily large orders, the previously open inactive middle-cost regime is covered for all sufficiently small relative inverse steps except the narrow window b<7/6 and 19/20<x<11/10. No restrictions on z, the sign of the inverse step, or the real phase phi. Constants are conservative.

### Regular tails and the two-interval joint tail

For any n>=k-1, d_n(ell)>=j iff the j inverse residues v*(ell-i) mod m, i=0..j-1, all exceed n. If v=k, they decrease by k; any wrap would include a residue <k and fail. Thus in r=v*ell mod m the tail is [n+1+k*(j-1),m). If v=m-k, they increase by k; any wrap likewise fails, so the tail is [n+1,m-k*(j-1)). Empty intervals are allowed. Its length is exactly (m-n-1-k*(j-1))_+.

For all n, the number of nonunit gaps between A_n anchors is at most k, since at least (n+1-k)_+ adjacency pairs are supplied by index differences +/-k. In particular #{ell:d_n<j}<=n+1+k*(j-1) for every integer j>=1.

For m<=2q+1 the second extra cycle is full-grid and all later cycles redundant in inactive phase. Set beta_1=t+1_(s<phi), beta_2=t+1_({s-phi}<phi). The residual is
w_n=min(d_0,beta_1+d_1,beta_1+beta_2),
where d_0=d_n(ell), d_1=d_(n+q)(ell-z-1_(s<phi)).
Its integral splits into the base part min(d_0,beta_1), and extra layer tails at heights y in (0,beta_2] with d_0>=beta_1+y and d_1>=y.

Fix s,y. For n>=k-1 these two tails are intervals in inverse coordinates, the second rotated by a fixed shift. Their intersection is at most two intervals in [0,m), with both lower endpoints equal n plus a constant and both upper endpoints independent of n. Their lengths are (A_i(y)-n)_+, i=1,2. A_i are nonnegative integers; defining the same artificial arcs at n=0 shows sum A_i<=m-q-1=r0. Increasing y changes ceil(beta_1+y) and ceil(y) by at most ceil(delta y). The regular interval endpoint formulas imply that each A_i decreases by at most k*ceil(delta y). This follows because max/min of endpoint pairs are 1-Lipschitz in the maximum endpoint change; for either inverse sign only one endpoint side depends on the height thresholds.

If A_i(beta_2)>=k, take n=A_i(beta_2)-1, which lies in [k-1,q-1]. A joint-tail cell exists there, with cost n*a+s+beta_1+beta_2>=n*a+2h. If A_i(beta_2)<k, its length is already small. Writing d=D/h, we obtain
A_i(beta_2)/q<=epsilon+(d-2)_+.
Since beta_2<=h+1, for 0<y<=min(beta_2,h),
A_i(y)/q <= (d-2)_+ + x*(1-y/h)+3*epsilon.
Summing triangular lengths over n>=k-1 gives
sum_n sum_i (A_i(y)-n)_+ <= sum_i A_i(y)*(A_i(y)+1)/2
<= (sum_i A_i(y))*(max_i A_i(y)+1)/2.
For n<k-1 use the trivial m cells (proportion <=epsilon). As 1/q<=epsilon and sum A_i<=q*(b-1), the average extra tail is at most
epsilon + (b-1)/(2b)*[(d-2)_+ + x*(1-y/h)+4*epsilon].
Integrate y from 0 to h; the part h<y<=beta_2 has length <=1 and tail average <=1. Therefore the extra mean divided by h is at most

    (b-1)/(2b)*[(d-2)_+ + x/2] + 3*epsilon+1/h.                (J)

This diameter feedback uses actual joint tails, not independent marginal counts.

### Base mean and comparator diameter for x<=1

For the base part Jensen gives integral_s min(d_n,beta_1)<=min(d_n,h), since integral beta_1=h. For n>=k-1, at height y>0 the regular tail length is bounded by (m-n+k-k*y)_+. For early n<k-1 add at most epsilon to the normalized average tail. Using v=y/h in [0,1], a left Riemann sum in n/q differs from integral by at most 1/q for the 1-Lipschitz function (b-u-x*v)_+; the +epsilon shift costs <=epsilon. Dividing by b>=1, the normalized base part is at most B(b,x)+3epsilon, where for x<=1, b>=1,

    B(b,x)=(1/b)*integral_0^1 integral_0^1 (b-u-x*v)_+ du dv
          =1-(1+x)/(2b)+(x-b+1)_+^3/(6b*x).

Combining with (J) and the mean baseline yields

    mu/h <= F(b,x,d)+6epsilon+3/(2h),
    F=1/2+B+(b-1)/(2b)*[(d-2)_+ + x/2].                       (M)

For the diameter, choose a cell with d_n>=ceil(t+1) as s approaches phi from below (phi=0 use ceil(h), s->1). The full-grid comparator then approaches 1+h+n*a. The run count ensures such a cell for n<=floor(m-2-k*(h+1)); n=0 always works since h<=q<=m-2. Taking the largest allowed n up to q-1 yields
D/h >= 1+1/h+min(1,b-x)-4epsilon.
Write d0=1+min(1,b-x); in particular d>=d0-4epsilon.

### Low relative cost 0<x<=1/10

Use the all-orbit mean bound mu/h<=1/(2h)+(1+b)/2. For b<=8/5, if b-x>=1 then d0=2, with limiting gap 4/3-(1+b)/2>=1/30. If b-x<1 then b<=11/10, d0>=19/10, limiting gap >=(2/3)*(19/10)-21/20>1/5. In both cases the +1/h diameter term pays the 1/(2h) mean term, and the 4epsilon diameter loss and R_* vs 2/3 difference are smaller than 1/30.

For b>8/5 use the top joint-hole condition. At s-> {2phi} from below (or s->1 if phi=0), full second-cycle cost tends to 1+2h. The two thresholds j0=ceil(beta_1+beta_2), j1=ceil(beta_2) satisfy j0+j1-2<3(h+1). The union bound on the two forbidden tails ensures a simultaneous hole whenever 2n+q+2+3k(h+1)<=m. Set n=floor((m-q-2-3k(h+1))/2), valid 0<=n<q for b>8/5 and x<=1/10. Then n/q>=(b-1-3x)/2-4epsilon, and
D/h>=2+1/h+(b-1-3x)/2-4epsilon.
The limiting gap to the coarse mean is 1/2-b/6-x>=1/2-(2.001)/6-1/10>1/16, paying all errors. This proves the low relative cost range without a lower bound on h.

### Middle relative cost 1/10<=x<=1

Here h=x/epsilon>=100. If d>=3, the coarse mean bound gives mu/h<=1.5055<3R_*. Else d<3. The slope of F in d is at most (b-1)/(2b)<1/2, so F-(2/3)*d is decreasing in d, and replacing d by d0 costs at most (8/3)*epsilon if d<d0. Put G=(2/3)*d0-F(b,x,d0). Since d0<=2:
* If x<=b-1, G=-1/6+1/(2b)+x*(3-b)/(4b)>1/13 (b<=2.001).
* If x>b-1, direct algebra gives, u=b-1,
G(1,x)=(1-x)*(x+2)/6,
12*b*x*(G(b,x)-G(1,x))=u*[2*u^2+2*u*x+x*(2*x^2-3*x+2)].
The quadratic is >=7/8, so G>=G(1,x)+7*(b-1)/(96b).
For x<=19/20, G>=59/2400. The total error in (M), diameter substitution and replacing 2/3 by R_* is <=6/1000+3/(2*100)+8/(3*1000)+3/600000 <59/2400.
If x>19/20 and b>=7/6, then G>=1/96, h>=950, and total error <=6/1000+3/(2*950)+8/(3*1000)+3/600000<1/96.
This proves the asserted middle range.

### High relative cost x>=1

For n>=k-1 the regular tail formula bounds sum_ell d_n by (m-n+k)^2/(2k) (compare sum of positive linear terms with its integral extending one step to the left). Average over n/q, bound the squared-function left sum by its integral plus 2*(b+epsilon)/q. The normalized base-only mean contribution is at most C_b/x+3epsilon, C_b=(b^2-b+1/3)/(2b). For n<k-1 the actual residual is <=2h+1 because the second cycle is full; the contribution costs at most epsilon*(2+1/h). Including 1/(2h) and offset baseline gives
mu/h <= 1/2+C_b/x+6epsilon
since h>=1000. In the last component dmax>=(m-q)/k from the at most k holes. At s->1 the comparator gives
d>=1-1/q+1/h+min((b-1)/x,1-1/h) >=1+(b-1)/x-2epsilon
(using b<=2+1/q and x>=1).
The limiting gap is
(2/3)*(1+(b-1)/x)-(1/2+C_b/x)=1/6-(1/b-b+1)/(6x).
This is >=1/66 if b>=7/6 OR x>=11/10. The total error <=6/1000+4/(3*1000)+3/600000<1/66. Thus the high relative cost region is covered.

## Evidence and remaining work
All seven rational scalar declarations in InverseTail147.lean pass strict local Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. These check the denominator-cleared factorization, gap/margin inequalities and explicit error budgets, not the integration or arc erosion. The small inverse theorem is analytic for all real costs/phases in its domain. The erosion identity is exact for all inverse steps and orders, and could yield a uniform treatment of the remaining regimes. The unresolved small-inverse window is b<7/6, 19/20<x<11/10; larger inverse steps and middle costs still need new estimates. Prior results at zhai-active-phase-diameter.md, zhai-sharp-small-orders.md, zhai-all-orbit-mean-cost-bands.md remain in force. No unrestricted Zhai endpoint solution or original-solution count change.
