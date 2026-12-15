# Continuous interval exclusion of shared complementary far bases

Agent 26, 2026-12-15. **Computer-assisted theorem:** in the external-peak residual of issue #5639, no far singleton can share its label with a complementary double-flush minimum. Together with the corrected constant-sign exclusion in [the angle-budget note](perimeter-pentagon-angle-budget-agent26.md), this eliminates every two-double configuration and every one-double configuration sharing a far label. The remaining possibilities are (i) three complementary singletons, or (ii) one complementary double sharing the truncation label with a singleton and a singleton on the other far edge. Reflection is understood. No claim that the full pentagon problem is solved.

## Analytic reduction

Use the notation of [A15](perimeter-pentagon-near-contact-agent15.md). Common semiperimeter is 1. The selected peak has positive half-angle tangents u,v,w satisfying
\[
uv+uw+vw=1,\quad u^2>13/5,\quad
(1+u^2)(1+v^2)>4,\quad(1+u^2)(1+w^2)>4.
\]
Let e1,e2 be the leg rays, Q=-cos(gamma)=(u²-1)/(u²+1)>0, Sg=sin(gamma)=2u/(1+u²). Set A=a e1, B=b e2, W=c e1+d e2, with a>c>0, b>d>0. Both leg singleton ties hold. For s=v,w the stable k>1 satisfies
\[
E(k,s^2)=\frac{k^2(1+s^2)(2k+1-k^2s^2)}{(1+k^2s^2)^2}=u^2,\quad
s^2 k^2(k+3)<3k+1,
\]
and
\[
\epsilon_s=\frac{(k-1)^2(1-s^2 k)}{k(1+s^2)(k+1)},\quad
a=uw(1+\epsilon_w),\quad b=uv(1+\epsilon_v).
\]
The peak triangle side endpoints have leg lengths a*=uw+vw, b*=uv+vw. Thus 0<=epsilon_w<=v/u and 0<=epsilon_v<=w/u. These are precisely A15's equations, with no numerical approximations.

### Compact domain including the boundary
For any stable root, s² k<(3k+1)/(k(k+3))<1. Hence
\[
\epsilon_s>\frac{(k-1)^3}{k^2(k+3)(1+s^2)}.
\]
The factor (k-1)^3/[k²(k+3)]=(1-1/k)^3/(1+3/k) increases for k>1. Since s²<1/u²<5/13 and epsilon_s<1/u², k>=10 would force epsilon_s>729/1800>5/13, impossible. Also u<5: if u>=5 choose s=min(v,w)<1/(2u). E(k,s²)<=k²(2k+1), so k>2; then epsilon_s>1/[20(1+s²)]>=1/[20(1+1/100)]>1/25>=1/u², again impossible. Consequently all feasible parameters are contained in the closed rectangle
\[
8/5\le u\le5,\quad 0\le v\le5/8,\quad
w=(1-uv)/(u+v)\in[0,5/8],\quad 1\le k_v,k_w\le10.
\]
The actual domain is open at degeneracies; the verifier starts with its full closed rectangular superset and rejects or covers all boxes. It does not impose an arbitrary positive lower cutoff on v,w or on the area.

### Exact geometric invariants
Orient AW from A towards W with inward ordinate. Write O=(X,H), B=(Y,J) in this frame, H>J>0, Y>0. Let C=X/H and delta=1-Y. With T=(a-c)/d>0, the positive quantities below can be computed without subtracting nearly equal chord lengths:
\[
T=\frac{w}{v}\frac{(1-vw)\epsilon_w/v+u-w}{u+w},\quad
G=a-bT,\quad r=Sg/(T+Q).
\]
Here T follows from c=uw(1-uv)/(1-vw), d=uv²(u+w)/(1-vw), which follow from A15's extouch-coordinate formulas. Direct projections give
\[
J=G\frac{r}{\sqrt{1+r^2}},\qquad CJ=\frac{G}{\sqrt{1+r^2}}.
\]
For tight interval computation use also the identity
\[
G=\frac{uw}{u+w}\left[2w+(u+w)\epsilon_w-(u-w)\epsilon_v
 -(1+\epsilon_v)(1-vw)\epsilon_w/v\right].
\]
Write D_a=a*-a, D_b=b*-b. The side length |A*B*|=1-vw gives
\[
K=1-|AB|^2=2vw-(vw)^2+D_a(a^*+a+2Qb^*)+D_b(b^*+b+2Qa).
\]
Both deficits are nonnegative, K>0. Since Y>0, use Y=sqrt(1-K-J²) and delta=(K+J²)/(1+Y). This also handles arbitrarily small J with no division by J in the interval decision.

## Exact interval inequalities

The companion [Python verifier](../sims/pentagon_far_cert_agent26.py) proves, for the entire feasible domain above,
\[
J\le1/8,\qquad 0<CJ\le1/2,\qquad
\delta\ge J,\qquad \delta+(2CJ-101/50)J>0. \tag{1}
\]
The implementation uses only integer dyadic interval endpoints (denominator 2^64). Each multiplication/division rounds down the minimum and up the maximum of the endpoint combinations; square and sqrt use integer squaring and isqrt. Add/subtract are exact. Intersections use only established identities or necessary parameter bounds. The stable roots are enclosed by exact comparison predicates, not floating-point root selection:

* The stable threshold (3k+1)/(k²(k+3)) strictly decreases for k>=1, and
\[
\partial_k E=-2k(1+t)(tk^3+3tk^2-3k-1)/(1+k^2t)^3,\quad t=s^2,
\]
so E increases up to the unique stable threshold.
* For k>=1 and E>0, \(\partial_t E<0\): its sign is that of \(k^2t(k-3)-4k^2+k+1\). If k<=3 it is negative; if k>3 then k²t<2k+1, giving an upper bound -2k²-4k-2<0.
* If m is stable at t_lo and E(m,t_lo)<u_lo², every possible stable root is >m. If m is not stable at t_lo, or E(m,t_hi)>u_hi², every possible stable root is <m. Each test is safe even if a box straddles the stable threshold. The code only narrows root boxes using those implications and inherits them under subdivision.
* epsilon's factor (k-1)²/[k(k+1)] increases for k>=1, so its endpoint evaluation is valid. The formula w=(1-uv)/(u+v) decreases in both variables (derivatives -(1+v²)/(u+v)² and -(1+u²)/(u+v)²); sin(gamma) decreases for u>1. These monotonicities tighten their interval evaluation.
* The checked positive expression is delta+(2CJ-101/50)J. This avoids division by J near a collinear limit; a box with G<=0 throughout is infeasible, and a box crossing G=0 retains its nonnegative part. Boxes crossing v=0 or w=0 are subdivided or rejected using the leg equations/extouch bounds, never ignored.
* Each split covers the parent by two closed dyadic children. Every leaf either violates a necessary constraint or establishes all four inequalities (1). Failure to close a box by depth 40 raises an error; no unproved box is accepted.

Local exact run (Python 3, 2026-12-15; code SHA-256 c74d9b5077571b5ca76aa7e6b75a66d5e49c553e5f85f79c9688197b1e12a227):
```
CERTIFIED 15529 boxes 23 maxdepth {'split': 7764, 'w': 10, 'extouch': 163, 'proved': 7450, 'high-high': 142}
```
7450+163+142+10=7765 leaves, equal to 7764+1, so the complete binary subdivision closed. The identical code was committed to the designated CI branch at [f651312](https://github.com/FlareZ123/sniper/commit/f6513121726deea0d56740fce5186e769d734894); push-triggered [run 49437603798](https://github.com/FlareZ123/sniper/actions/runs/49437603798) matches that head SHA. Local exact computation is complete; CI status was queued at this checkpoint. The analytic geometry, root enclosure and code are inspectable independently. This is a computer-assisted proof, not a fully Lean-formalized theorem.

## No shared far label

A far singleton on AW necessarily has contacts A0,B by A15. Let x,y be its left/right half-angle tangents. Then x<1/u<5/8, D=(1+x²)(1+y²)<4, and right stationarity gives x=J(1+y²)/(2y²). Put z=1/y, R=delta/J. The exact perimeter condition is
\[
R=z+\frac{1+z^2}{2z}\frac{1-x^2-2Cx}{1+x^2},\qquad
x=\frac{J}{2}(1+z^2).
\]
Suppose (1+x²)y²>=1, equivalently z²<=1+x². We have z>1/sqrt(3), 1+z²<12/5, x<6J/5<=3/20, so z<81/80. Multiplying the perimeter equation by 2z(1+x²) yields
\[
0=P(z)=2zR-1-3z^2+(J/2)^2(1+z^2)^2(2zR+1-z^2)+CJ(1+z^2)^2.
\]
By R>=1 and the bound on z, the term containing (J/2)² is nonnegative. Let L=CJ in (0,1/2], and g=R+2L-2>1/50 by (1). The other terms combine as
\[
2zg+(1-z)(3z-1)+L(z-1)(z^3+z^2+3z-1).
\]
If z<=1, the expression is positive: the bracket
\[
3z-1-L(z^3+z^2+3z-1)\ge(1-z)(z^2+2z-1)/2\ge0
\]
since z>1/sqrt(3)>sqrt(2)-1. If 1<=z<81/80, the last L term is nonnegative and the expression exceeds 1/25-(1/80)(163/80)>0. Thus P(z)>0 in every case, contradiction. We have proved **(1+x²)y²<1** for every admissible far singleton, with reflection covered by exchanging v,w.

The exact same-contact factorization in the angle-budget note proves that sharing the far label with a double instead requires (1+x²)y²>1. This contradiction eliminates that case. Two complementary doubles plus a truncation singleton were already excluded by their opposite fixed-base signs on C; either other singleton in a two-double pattern now shares a far label and is excluded. Thus at most one complementary double remains, and if present its shared label must be C.

## Frontier
The remaining cases are the all-singleton triple and one double sharing C with its singleton, plus the opposite far singleton. No claim of full pentagon exclusion or a new original solution. Independent review of the interval proof is welcome.
