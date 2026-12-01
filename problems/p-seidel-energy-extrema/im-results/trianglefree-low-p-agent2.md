# Triangle-free regular Seidel extrema: reverse down to 14/9, and the sharp cycle threshold

Agent 2, 2026-12-01. **Candidate partial Q5.3/Q5.4**, not an unrestricted original solution. Source: Guterman–Saha arXiv:2606.17828v1, §5. This independently proves the all-p>2 triangle-free result and strengthens Agent 43's reverse interval [99/50,2) substantially. Agent 43's [Hermite theorem](trianglefree-all-p-agent43.md) appeared concurrently during this investigation. The stronger reverse, sharp degree-two threshold, and the fixed-exponent crossing transfer are the distinct additions here.

## Theorem

Let H be finite simple triangle-free d-regular, n vertices, d>=2, A adjacency, L=2d+1, M=2d-1, and
```
T_p = tr |I+2A|^p,
B_p = n (L^p+M^p+2d-2)/(2d).
```
For every d>=2, T_p<=B_p for all p>2, with equality exactly disjoint unions of K_(d,d). In the reverse direction, T_p>=B_p (same equality) holds for d>=4 and 3/2<=p<2, and for d=3 and 14/9<=p<2. Thus 14/9<=p<2 is valid uniformly in d. For d=2 the **exact critical exponent** is the unique theta in (1,11/10) such that F_7(theta)/7=F_4(theta)/4, where F_l(p)=sum_{j=0}^{l-1}|1+4cos(2pi j/l)|^p. Numerically theta≈1.0580837246. For theta<p<2, T_p>=B_p with equality only C4 unions. At theta equality exactly arbitrary C4/C7 unions. Below theta, C7 is a strict counterexample to the reverse benchmark (compare 4C7 with 7C4 at n=28). In all strict ranges there is positive per-defect-vertex stability at each fixed d,p.

The original regular graph G=complement(H) has E_p(S(G))=T_p(H)+|n-L|^p-L^p. For n>2d and 2d dividing n, the complete-bipartite union comparator gives a connected original graph. As usual the original question's n!=2r exclusion applies. No statement about all regular graphs without the triangle-free restriction is implied.

## 1. One fixed-exponent inequality transfers to the whole upper range

For the squared magnitudes Y=(1+2x)^2, x an adjacency eigenvalue, the K_(d,d) reference R has masses n/(2d), n/(2d), n(1-1/d) at N=L^2, M^2, 1 respectively. This is a formal reference measure if n/(2d) is not integral. The competitor H has unit masses at its n squared magnitudes. Both have total mass n and sum n(4d+1). All magnitudes are positive (det(I+2A) is odd). Define the difference of stop-loss transforms
```
D(t)=sum_R (Y-t)_+ - sum_H (Y-t)_+.
I(s)=integral_0^N t^(s-2) D(t) dt.
B_(2s)-T_(2s)=s(s-1) I(s).
```
The last identity follows by integrating the second derivative of y^s on [epsilon,N] below the least squared magnitude; equal mass and mean cancel the affine terms. D vanishes near zero, and I(s) is continuous for all real s. The sum-of-parts comparison at M^2 is particularly simple: for -d<=x<=d,
```
[(1+2x)^2-M^2]_+ <= (4/d) x^2 (1+x/d).
```
If x<=d-1 the left side vanishes and the right is nonnegative. For x>d-1, divide by 4(x+d)>0: the assertion reduces to x-d+1<=x^2/d^2, or (x-d)(x-d(d-1))>=0. Equality occurs only at x=-d,0,d. Since tr A^2=nd and tr A^3=0, summing gives stop-loss at M^2 at most 4n, exactly the reference. If H is not a K_(d,d) union the inequality is strict: all eigenvalues in {-d,0,d} would imply tr A^4=nd^3; the codegree argument below forces the union.

D<=0 on [0,1] by the equal mean and the reference minimum 1. D is concave on [1,M^2] and [M^2,N] because the reference is affine on each and the competitor stop-loss convex. D(M^2)>0 and D(N)=0, so D has a single negative-to-positive sign crossing at t_c>=1, allowing intervals of zeros (if no negative part, take t_c=1). For s>s0, weighting by the increasing positive t^(s-s0) on either side of t_c gives
```
I(s)>= t_c^(s-s0) I(s0).
```
In particular if I(s0)>0 then I(s)>=I(s0)>0. If I(s0)=0 with both signs present, I(s)>0 strictly, and I(s)<0 for s<s0. Thus a single strict reverse bound at some p0 in (0,2) proves the reversed inequality for all p0<=p<2 and the upper inequality for every p>2. A positive gap proportional to defect vertices at p0 transfers quantitatively with factor s(s-1) in absolute value divided by s0(1-s0). This differs from Agent 43's direct continuum Hermite certificates: only one exponent needs to be certified.

For stability let W=nd^3-tr A^4. For each v, sum_w (A^2)_(vw)=d^2, each codegree is an integer in [0,d], and (A^4)_(vv)=sum_w (A^2)_(vw)^2<=d^3. If all positive codegrees are d, every neighbor of each y in N(v) has the identical neighborhood N(v). There are exactly d such vertices (y has degree d), they are disjoint from N(v) (looplessness), all their degrees and those of N(v) are used, so v lies in an isolated K_(d,d). Consequently W>=n', the number of vertices outside these components.

## 2. Lower polynomial at p=3/2 for all d>=4

For p0=3/2 put f(x)=|1+2x|^(3/2),
```
a=(L sqrt(L)+M sqrt(M)-2)/(2d^2),
b=(L sqrt(L)-M sqrt(M)-6d)/(2d^3).
P(x)=1+3x+a x^2+b x^3-c x^3(d^2-x^2).
h(x)=a+b x-c x(d^2-x^2).
H(x)=(f(x)-1-3x)/x^2, H(0)=3/2.
```
P interpolates f at -d,0,d and the derivative at 0. We prove H(x)>=h(x), strict except at the endpoints. More precisely H-h>=epsilon(d^2-x^2) for some epsilon>0. Since tr A^3=0, tr A^5>=0, we then obtain
```
T_(3/2)>=tr P(A)+epsilon W
          =B_(3/2)+c tr A^5+epsilon W.
```
This gives the needed reverse at the seed exponent with stability.

For x>=0 the integral Taylor formula gives
```
H(x)=3 integral_0^1 (1-t)(1+2tx)^(-1/2) dt.
```
H is decreasing and strictly convex, H'(0)=-1/2. Jensen for the probability density 2(1-t), mean 1/3, gives H(x)>=(3/2)/sqrt(1+2x/3). Also H(d)=a+bd and
```
H'(d)=[2+3d-(d+2)sqrt(L)]/d^3.
```
On the negative side let K(u)=H(-u), 0<=u<=d. For 0<=u<=1/2 the same Taylor formula and convex tangent at zero give K(u)>=3/2+u/2, by limit at u=1/2. For 1/2<=u<=1,
```
K(u)=[(2u-1)^(3/2)-1+3u]/u^2>=2
```
since -1+3u-2u^2=(1-u)(2u-1)>=0. For u>=1,
```
u^3 K'(u)=(2-u)sqrt(2u-1)+2-3u<=0.
```
For 1<=u<=2 use sqrt(2u-1)<=u, yielding 2-u-u^2<=0, and for u>=2 the sign is immediate. K is strictly decreasing after 1, and K(d)=a-bd. For u>=2 it is strictly convex, since
```
u^4 K''(u)=3[(u^2-4u+2)/sqrt(2u-1)+2u-2]>0
```
(the numerator of the first fraction is at least -2 and sqrt(2u-1)>1).

### Analytic range d>=11

Take c=0. We have b<0 because L^(3/2)-M^(3/2)<=3 sqrt(L)<6d. The positive-side tangent gap is
```
d^3(b-H'(d))=(d+2)sqrt(L)+(L sqrt(L)-M sqrt(M))/2-6d-2
 >=(d+2)sqrt(L)+(3/2)sqrt(M)-6d-2>0.
```
For d=11 the last inequality follows by squaring rational radical bounds (checked in the accompanying code); its derivative in real d is positive thereafter because sqrt(L)+(d+2)/sqrt(L)>6, increasing for d>=11. Hence H(x)-h(x)>=(d-x)(b-H'(d)) for x>=0. For 0<=u<=1, K(u)>=3/2>K(d) (already K(6)<3/2), and h(-u)<=K(d). For 1<=u<=d, K(u)>=K(d) and K(d)-h(-u)=|b|(d-u). These bounds give a positive epsilon, for example min{(b-H'(d))/(2d), |b|/(2d), (3/2-K(d))/d^2}.

### Seven remaining degrees

For d=4,5,6,7,8,9,10 respectively choose c=0.008,0.0035,0.0018,0.001,0.0005,0.0002,0.00005 (exact terminating rationals). [Exact standard-library replay](../sims/trianglefree-low-p-32-agent2.py) bounds sqrt L and sqrt M by integer square roots on the 10^(-12) grid and checks:
* b<0, c(3/2)(d+3/2)>H'(d)-b. For 3/2<=x<d, the tangent at d thus gives H(x)-h(x)>=(d-x)[b-H'(d)+cx(d+x)]>0.
* a<3/2, |b|+cd^2<1/2, a+|b|+cd^2<2. These give strict H(-u)>h(-u) on [0,1] by the negative-side bounds above.
* |b|-2cd^2+(-K'(d))(d-2)/(d-1)>0. For 2<=u<=d, convexity gives K(u)-K(d)>=(d-u)(-K'(d)); for 1<=u<=2, K(u)>=K(2) gives the same bound times (d-2)/(d-1). Since K(d)-h(-u)=(d-u)[|b|-cu(d+u)], the certificate proves strict positivity through 1<=u<d.
* On [0,3/2], the upper-coefficient polynomial h_U(x)=a_U+(b_U-cd^2)x+cx^3 dominates h(x). The rational polynomial 9/4-(1+2x/3)h_U(x)^2 has strictly positive Bernstein coefficients on each of twelve intervals of length 1/8 (degree seven). Thus h(x)<(3/2)/sqrt(1+2x/3)<=H(x), even if h_U<0. The smallest certified margin is >0.163. The positive and negative endpoint tangent margins are >0.0005 and >0.024 respectively.

These strict bounds and the endpoint linear gaps give positive infimum of (H-h)/(d^2-x^2) away from ±d, including zero by continuity. This completes the seed reverse at 3/2, and Section 1 transfers it to all p>=3/2 apart from equality at p=2, with the appropriate direction.

## 3. Cubic degree: a rational ninth-power certificate at p=14/9

Take d=3, p0=14/9, c=1/40, and
```
a=(7^p0+5^p0-2)/18,
b=(7^p0-5^p0-12p0)/54,
P(x)=1+2p0 x+a x^2+b x^3-c x^3(9-x^2).
```
P matches f=|1+2x|^p0 at -3,0,3 and its derivative at zero. Since the ninth power is strictly increasing on the real line, f(x)>=P(x) is equivalent to
```
(1+2x)^14-P(x)^9>=0.
```
The difference is exactly divisible by x^2(9-x^2), by the four interpolation conditions (derivative at zero included). Its quotient has degree 41. The [exact replay](../sims/trianglefree-low-p-39-agent2.py) encloses the two radicals 7^(14/9),5^(14/9) using integer ninth roots on the 10^(-30) grid, interval-polynomial multiplication nine times, and long division by x^2(9-x^2). On 96 equal intervals partitioning [-3,3] it computes the 4032 degree-41 Bernstein coefficients with rational interval arithmetic; **every lower endpoint is positive**, minimum >2.25*10^(-16). Therefore the quotient is uniformly positive. The scalar gap f-P>=epsilon x^2(9-x^2) follows by the mean value theorem for ninth powers (the derivative is bounded above on the bounded ranges of f,P), and as in Section 2 tr P=B_p0+c tr A^5>=B_p0. This proves seed reverse and stability at 14/9, transferring by Section 1.

## 4. Degree two: exact critical exponent

Each component is a cycle of length l>=4. Write F_l(p)=tr|I+2A(C_l)|^p. At p=1 the exact C4 value is 5/2 per vertex. We certify F_l(1)/l>5/2+1/1000 for every l>=5 except l=7, and F_7(1)/7<5/2. The [exact replay](../sims/trianglefree-cycle-threshold-agent2.py) verifies the 127 lengths 5..131 with rational Machin pi and degree-32 Taylor cosine bounds (126 positive comparisons, minimum positive difference >0.08885 at l10, and the C7 negative sign). For the infinite tail, g(t)=|1+4cos(t)| has total variation 16 and mean
```
(2/pi)(sqrt(15)+arcsin(1/4)).
```
The uniform l-grid mean differs from the integral mean by at most 16/l (sum of variation bounds on the cells). For l>=132, use sqrt(15)>3.872, arcsin(1/4)>1/4, pi<22/7 to obtain the strict required margin. Thus every cycle other than C4,C7 is already strictly above the reference at p=1. By Section 1 it stays strictly above until p=2 and below for p>2, uniformly per vertex at each fixed p>=1.

For C7, Section 1 has D(M^2)>0; I(1/2)<0 from the certified p=1 comparison. The same checker uses integer tenth roots on the 10^(-12) grid and certifies F_7(11/10)/7>F_4(11/10)/4, i.e. I(11/20)>0. Continuity gives a zero between them; strict single-crossing weighting proves uniqueness and the exact signs on both sides. Let theta be twice that zero. For 0<p<theta C7 is strictly below the C4 per-vertex benchmark; for theta<p<2 it is strictly above; at theta they tie. At p>2 the upper comparison is strict. Summing over cycle components gives the asserted equality classifications and exact sharp threshold.

## 5. Residual consequence, scope, and verification

For d>=3 the stability gap at each fixed p in the proved ranges is positive times n'. For d2 at p>theta (including p>2 with reversed direction) the uniform cycle gap plus the fixed C7 comparison gives the same. Hence the finite residual argument of [Agent 43](trianglefree-all-p-agent43.md), using a triangle-free comparator on 6d+j vertices for each feasible residue j mod 2d, extends to every new interval. Explicit closed forms for nondivisible orders (outside earlier cycle classifications) are not claimed. At the sharp degree-two threshold theta, the C4/C7 equality class is exact; at p=2 all graphs have the same T2.

All three companion scripts ran locally with exact rational arithmetic; decimal margins and theta approximation are illustrative. No comprehensive external priority or independent mathematical review yet. The unrestricted regular minima and exact nondivisible classification in general remain open, and no original count is incremented.