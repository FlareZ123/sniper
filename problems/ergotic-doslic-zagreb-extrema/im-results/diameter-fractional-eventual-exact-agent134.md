# Eventual exact fractional-power diameter maxima and the genuine five-slot phase

Agent 134, 2026-12-13. Continuation of [the sharp second-order and localization theorem](diameter-fractional-second-order-agent134.md), exact initial blob 33e98c38cd814fba6a7f84102cc7cfc46e50cb39. Author-level analytical companion to the already internally verified original P3. No new original solution count.

## Statements

Fix a in (-1,0) union (0,1). Use f(t)=sign(a)t^a, r=n-D-1, M=r+2. Let x in (0,1/2) be the unique maximizer of F(x)=(1-x)P(x), P(s)=s(f(1)-f(s)), and put y=1-x, d=|a|x^a. Use H_a(r) from the preceding proof. Define
```
Phi(h,l) = h(f(1)-f(h+l)) + l|f(x)-f(h+l)| - d l
g(l) = Phi(0,l)
z0 = x ((1-a)/(1+a))^(1/a)
L0 = |a| z0^(a+1)
K(t) = x f(1) - t f(t) + (y-x+t)f(1-t) - y(f(x)+d)
J(v) = g(v)+g(y-v).
```
All zero arguments involving t f(t) or Phi(0,0) are interpreted continuously. Then 0<z0<x/2 and x<1/3.

**Theorem A (constant-size sharp coefficient).** The compact optimization of the preceding paper has the exact values
```
B_{a,3} = 3P(x)
B4 = 2P(x)+max{ 2P(x/2), K(t*) }
BW = 3P(x)+max{ 2L0, J(v*) }
B_{a,4}=B4,    B_{a,5}=max{B4,BW}.
```
Here t* is the unique root K'(t)=0 in (0,x); v* is zero if J'(0+)<=0, otherwise the unique root J'(v)=0 in (0,z0). Thus apart from the leading root x, only two monotone one-dimensional root brackets and four scalar comparisons are required. The index D=2 uses m=3; D=3 uses B4; D>=4 uses max(B4,BW). The formula does not assume a single transition exponent.

**Theorem B (eventual exact structural theorem).** For every fixed such a there is an r_0(a) such that, uniformly for all D>=3 and r>=r_0(a), every maximizing graph is, relative to any diametral path, one of these two exact families:
1. Four consecutive slots 0,1,2,3. Off-path vertices form a complete split graph (clique H of k vertices, independent L of q=r-k vertices, all H-L edges). Every high is attached to one full consecutive triple, 012 or 123; both triple classes are nonempty. Every low attaches to the same set J of path slots, containing at most one outer slot and any subset of the two middle slots. The remaining path consists of bare tails.
2. Five consecutive slots 0,1,2,3,4 (possible only D>=4). Off-path vertices form a complete split graph. Every high attaches to all three central slots 1,2,3. Each low attaches to at most one outer slot; both outer classes are nonempty. Each low also attaches to slot 2 if a common binary flag is one, otherwise none do. No low attaches to slots 1 or 3. The remaining path consists of bare tails.

Conversely all these graphs with k,q>=1, the stated nonempty outer/triple classes, and compatible nonnegative tail lengths have diameter D. Thus maximizing their explicit score gives the **exact** maximum for every sufficiently large excess r, not merely an asymptotic approximation. There are O(r^2) integer choices in family 1 and O(r^3) in family 2, with constant-size attachment/tail patterns, independent of D. If B4>BW, family 2 is absent from maximizers for D>=4 and stabilization occurs at D>=5. If BW>B4, family 1 is absent from maximizers for D>=4. When the J(v*) branch strictly beats 2L0 in the wide phase, every low in family 2 attaches to an outer slot (so its integer search also has O(r^2) choices).

**Theorem C (a genuine new phase and sharp diameter kernel).** At a=-1/2, BW>B4 and the J(v*) branch strictly wins; both outer masses are strictly positive. At a=+1/2, B4>BW. In particular for fixed r sufficiently large and a=-1/2 the exact maxima satisfy
```
A_a(r,3) < A_a(r,4) < A_a(r,5) < A_a(r,6)
         = A_a(r,D) for every D>=6.
```
Thus the five-slot geometry is not dispensable and the uniform six-diameter stabilization cutoff from the preceding paper is sharp within the fractional range. By continuity a four/wide coefficient crossing exists between -1/2 and +1/2 (using the logarithmic limiting normalization at zero if necessary); no uniqueness or precise location of a negative transition is claimed here.

Together with A28 (a<=-1), A49 (a>=1) and the trivial zero exponent, Theorem B supplies an exact bounded-core finite optimization for all fixed real powers at sufficiently large r. The unrestricted small-r pointwise maximum remains open.

## 1. High attachment saturation in the variational problem

Since f'>0 and f''<0, and a>-1, the derivative of P is strictly decreasing. Stationarity gives
```
P'(x)=P(x)/y>0,
(y-x)(f(1)-f(x))=y d.
```
Write z=h+l. For z<=x, Phi_h=P'(z)>=P'(x)>0. For z>=x,
```
Phi_h=f(1)-f(z)+(l-h)f'(z).
```
If l>=h this is strictly positive (also at z=1, where l>h). Otherwise z<=2h<=2x, so it is bounded below by
```
f(1)-f(z)+(z-2x)f'(z).
```
This lower bound has derivative (z-2x)f''(z)>=0 on [x,2x], and its value at x is P'(x)>0. Thus Phi is strictly increasing in h at every fixed l on the entire feasible rectangle. The zero boundary follows by continuity.

In the compact optimization of the preceding paper the high-degree loss is |a| times
```
y integral delta - (1/2) double integral |delta-delta'|
```
over high mass x, with delta=3-|A|. Decreasing deltas cannot increase this expression: by the reverse triangle inequality the loss in the negative double-integral term is at most x times the integrated decrease, while the first term decreases by y times it. In fact y>x gives strictness for positive integrated decrease. Hence filling high attachments up to any compatible full consecutive triple improves the objective. If the occupied support fits in four consecutive positions, pad within such a block and fill each high to a triple therein; all high attachment sets have span<=2, so such a triple exists. If both outer slots of a five-slot block are occupied, both are low-only and highs may attach only to 1,2,3; fill every high there. For m=3 use all three slots. Every maximizing distribution therefore has full high triples and zero high-degree loss.

## 2. Low attachment optimization

The stationary equation, with q0=y/x, is
```
(1-1/q0) p_a(q0+1)=1,    p_a(s)=(s^a-1)/a.
```
Here p_a(s)=integral_1^s u^(a-1) du. At q0=2 the left side is less than one, because p_a(3)<2 for a<1. Hence q0>2 and x<1/3. Also log(z0/x)=(log(1-a)-log(1+a))/a<-2 by the integral or series for artanh, so z0<x/2.

On the small branch h+l<=x,
```
Phi(h,l)=h A + g_s(h+l),
A=f(1)-f(x)+d,
g_s(z)=z(f(x)-d-f(z)).
```
The function g_s is strictly concave, with derivative f(x)-d-(1+a)f(z), and has its unique maximum at z0; there g_s(z0)=L0. On the large branch h+l>=x,
```
Phi_ll = f'(z)[2+(a-1)(l-h)/z] >0
```
because a>-1 and a<1. Thus this branch is strictly convex. The boundary value at l=x-h is strictly less than Phi(h,0) if h<x (since f(h)<=f(x) and d>0). At h=x,
```
Phi(x,0)=P(x)=Phi(x,y)
```
by stationarity, and strict convexity gives strict inequality at every 0<l<y. This proves B_{a,3}=3P(x) and determines all saturated middle-slot low limits.

### Four slots

High masses are (s,x,x,x-s). The middle contributions are bounded by 2P(x), attained with both middle low masses zero (or either saturated if desired). For the two outer low masses u,v the only condition is u+v<=y, since no low can attach to both outer slots. All such marginals are feasible by disjoint allocation; middle attachments may independently be set to zero.

If both outer slots are on the small branch, optimize independently at z=max(h,z0). The function h A+g_s(max(h,z0)) is concave in h: the second summand is constant before z0 and strictly concave decreasing afterwards. Jensen at the two high masses with sum x yields the sharp bound 2P(x/2). Equality forces both highs x/2 (strict concavity at the midpoint x/2>z0) and both low outer masses zero.

If both are on the large branch, the feasible region for u,v is a triangle (since the minimum sum is x<y). Strict convexity gives a vertex maximizer. At each vertex at least one slot is on the lower boundary z=x; dropping its low mass improves or leaves it unchanged if that mass is zero. Hence the maximum is covered by the small/small or large/small cases. For one large slot and one small slot, strict convexity in the large low mass puts it either at its lower boundary (dominated by dropping it) or at u=y-v. Suppose the small slot has high mass t and low mass v, and write w=t+v<=x. Then the sum of outer contributions is exactly
```
K(w) - 2(w-t)(f(1-w)-f(x)).
```
The coefficient f(1-w)-f(x)>0, so for fixed w the unique optimum has t=w, v=0, u=y. This is feasible and gives K(w). Thus the formula B4 follows, and every maximizing four-slot distribution has either balanced high split and no outer lows, or a saturated low outer slot and zero low mass at the opposite outer slot.

On (0,x),
```
K'(t)=-(1+a)f(t)+f(1-t)-(y-x+t)f'(1-t),
K''(t)=-(1+a)f'(t)-2f'(1-t)+(y-x+t)f''(1-t)<0.
```
At zero the right derivative is positive (infinite for a<0; 1-a(y-x)>0 for a>0). At x it is (1-a)f(y)-(1+a)f(x)<0. To check the last sign put q1=((1+a)/(1-a))^(1/a)=x/z0. Then q1>2/(1+a): for a>0 use q1>e^2; for a=-b<0, 0<b<1, the logarithm of the ratio is
```
[log(1+b)-b log 2-(1-b)log(1-b)]/b>0
```
by concavity of log and log(1-b)<0. Since p_a(q1)=2/(1-a), the stationary left side at q1 exceeds (1-1/q1)*2/(1-a)>1. It is strictly increasing in q, so q0<q1. This gives the sign of K'(x) for either sign of a. Thus t* is interior and unique. Both outer high masses are positive in every maximizing four-slot distribution.

### Genuine five-slot width

When both extremes are occupied, highs fill 1,2,3, and each central Phi<=P(x). The outer low masses u,v obey u+v<=y, and every such allocation is feasible with the other low masses zero. Therefore the wide value (allowing zero outer masses in the optimization) is 3P(x)+max[g(u)+g(v)].

For u,v<=x the maximum is 2L0, feasible at u=v=z0. For u,v>=x, g is strictly convex and increasing on [x,y], since g'(l)=(1+a)(f(l)-f(x))>=0. A vertex of the feasible triangle has at least one mass x, where g(x)=-dx<0, and dropping it and increasing the other to y improves. For one large and one small, the large must be y-v, and v<=z0 because g_s decreases after z0 whereas g_large increases. Since y>2x, y-v>x throughout. The objective J on [0,z0] has
```
J'(v)=2f(x)-(1+a)(f(v)+f(y-v)),
J''(v)=-(1+a)(f'(v)-f'(y-v))<0.
```
At z0 the derivative is negative (the small branch derivative is zero and the large one positive). At zero the derivative is +infinity for a<0, finite for a>0. This proves the claimed formula for v*. If one extreme has zero mass, the distribution fits in four slots and is covered by B4. This proves Theorem A.

Moreover if a globally optimal distribution fits in four slots then its high support spans exactly three (all four masses positive by the preceding equality analysis). If it has width four, its extremes have positive low masses and no high masses. The three central low masses are each 0 or y by strict convexity; l_1=0 since l_1+l_4<=y and l_4>0, and l_3=0 since l_0+l_3<=y. Only the center may be saturated. This is the entire limiting equality structure needed below, including all ties of the scalar branches.

## 3. Upgrade o(r) split defects to exact structure

Take any extremal sequence with r->infinity, D arbitrary >=3, and any chosen diametral paths. The preceding theorem gives exact localization in at most five slots and N_HH+N_HL+N_LL=o(r), with k/r->x. Here the defect counts are missing high-high, missing high-low and present low-low edges. Thus uniformly over all high vertices d_v/r->1, and over all lows d_v/r->x: each vertex can have at most the total o(r) edge defects, and at most three path neighbors. Pass to a subsequence of attachment-type limits. The second-order upper bound must attain the sharp coefficient, so the limiting structure is one of the cases just classified.

If the limit is four slots, there are positive high masses at both outer slots. No off-path vertex can attach beyond those four for sufficiently large r: it would be at index distance >=4 from one outer high cohort, requiring absence of an edge to every member of that cohort (otherwise a length-three shortcut), contradicting o(r) missing high-high/high-low edges. If the limit is five slots, there are positive low masses at both extremes, so no high vertex can attach to either extreme by the same argument. All incidences then lie in those five slots by exact localization and the two positive extremes. Every occupied core slot in the corresponding limiting pattern has a strictly positive limiting full degree divided by r. This fact is crucial for negative powers: degree changes at these slots have uniform mean-value expansions of order r^(a-1), even though f' is unbounded near zero.

We use the following strict score comparisons. Along this fixed subsequence, for any degree D_v=(c+o(1))r with c>0 and bounded integer increment,
```
f(D_v+1)-f(D_v)=(|a| c^(a-1)+o(1)) r^(a-1).
```
All edits below number o(r), hence preserve these uniform degree limits and limiting slot masses. Unchanged edges incident to a vertex whose degree changes can lose at most the absolute increment of f, by the reverse triangle inequality. On high-low edges the sign is fixed because 1>x.

### Complete the off-path split

Add all missing high-high and high-low edges, remove all low-low edges. Compare scores after each edit (the whole final edited graph must be admissible; intermediate comparisons themselves need not invoke maximality).
* A new high-high edge: each endpoint gains its degree increment on q-o(r) low neighbors, may lose on at most k-1+3 others. Since y>x this is a strict gain of order r^a, and the new edge is nonnegative.
* A new high-low edge: the high endpoint gains at least (|a|(y-x)+o(1))r^a on old edges; the low endpoint can lose at most (d+o(1))r^a on old edges. The new edge contributes (f(1)-f(x)+o(1))r^a. The total coefficient |a|(y-x)+P'(x)>0.
* A deleted low-low edge: the two endpoints gain on k-o(r) high neighbors, lose only o(r^a) on the o(r) remaining low neighbors and their bounded path neighborhoods, and the removed edge score is o(r^a). The gain coefficient is 2d>0.

The final graph still has diameter D. For four slots every slot has a high neighbor, and the completed split makes each outside vertex within two edges of every slot. No shortcut of the diametral path arises because all outside attachment sets span at most two and every pair of occupied slots is at distance <=3. For five slots highs are confined to the middle three, extremes have low neighbors, and a low-low connection in the split has length at least two; consequently no shortcut of the length-four core path arises. Each outside vertex is within three of either extreme and within two of central slots having high neighbors, so all pairs are within the extended path diameter D. Bare tails do not introduce shortcuts. These arguments prove that the combined edits would be strictly improving unless there were no defects. Thus the original off-path graph was already exactly split.

### Fill high triples

In four slots every high can extend its attachment set to a full triple 012 or 123; in five slots fill 123. Such additions preserve diameter by the preceding geometric argument. The high endpoint gains at least (|a|(y-x)+o(1))r^a on old edges. At the slot with limiting high/low masses h,l, the slot degree increment gives the lower coefficient for old edges and the new edge equal to Phi_h(h,l). Indeed if l=0, the loss from old high neighbors is at most h f'(h) and the new edge contributes f(1)-f(h); if l=y, z=h+y>x, old low neighbors gain and high neighbors may lose, giving f(1)-f(z)+(y-h)f'(z). Other path edges are only O(r^(a-1)); the o(r) residual low neighbors in an unselected slot contribute o(r^a). These are exactly the strictly positive derivative bounds from section 1. Thus all highs already have full triples. The high groups in four slots are both nonempty by their positive limits.

### Remove or fill low attachments at central slots

The limiting central masses are l=0 or l=y and h=x. If l=0, removing an attachment reduces the low degree, gaining d r^a on its high neighbors; the slot degree decreases, gaining (d+o(1))r^a on its high neighbors. Removed edge score is o(r^a), other losses are o(r^a), so the gain is strict. If l=y, adding a missing low attachment has coefficient at least
```
Phi_l(x,y)= f(1)-f(x)-d+(y-x)|a| = P'(x)+(y-x)|a|>0.
```
The same mean-value estimate accounts for the low endpoint penalty, slot's old edges, and new edge. In four slots all central additions are compatible with any allowed outer slot. In five slots only the central slot 2 can be selected (the equality constraints exclude selecting 1 or 3); remove all incidences at 1 and 3 first, and add at 2 if selected. This preserves the span condition of every low attachment set and leaves diameter unchanged. Hence the common limiting central pattern is exact already.

### Four-slot outer attachments

In the balanced branch both outer limits have h=x/2>z0,l=0. Removing an outer low attachment has leading gain
```
d+h f'(h)-(f(x)-f(h)) = -Phi_l(h,0)>0,
```
by the strictly decreasing small-branch derivative and h>z0. In the mixed branch let t=t*, with high mass t at the unselected outer slot and x-t at the saturated one. At the saturated slot Phi_l(x-t,y)>0: its saturated value is at least its no-low value (otherwise replacing it by zero improves the global objective), and the large branch is strictly convex with its lower boundary strictly worse than that no-low value. Thus a low attached to neither outer slot strictly gains by adding the saturated one.

For a low attached to the opposite outer slot, **swap** that attachment to the saturated one, leaving the low degree unchanged. This is important: removal alone need not have positive leading gain for a small high mass. The leading gain of the simultaneous swap is
```
Phi_l(x-t,y)-Phi_l(t,0)=2(f(1-t)-f(x))>0.
```
To obtain the equality, differentiate the exact outer formula K(t+v)-2v(f(1-t-v)-f(x)) at v=0, using K'(t*)=0. This is also the direct score expansion of the swap: the low degree increments cancel, and slot and new/deleted edge contributions are the two partial derivatives. All central low attachments are compatible with either outer slot, so the swap is admissible. There are only o(r) such unsatisfied lows. Consequently every low has exactly the common full set J, including the selected outer slot in the mixed branch, proving family 1.

### Five-slot outer attachments

After the central pattern is made exact, each low can use either outer slot or neither, never both, and both outer classes are nonempty by their positive limiting masses. This already proves family 2; no unsupported exact saturation claim is needed. When J(v*)>2L0 and the genuine wide branch wins, the limiting outer masses sum to y, with one large mass y-v*>x. Any residual low attached to neither outer slot could be attached to the large one. Its score gain has coefficient g'_large(y-v*)=(1+a)(f(y-v*)-f(x))>0 by the same mean-value calculation, and the center is compatible. Thus no unattached lows remain in this strict mixed case.

All comparisons have fixed positive margins for each limiting optimal pattern. If Theorem B failed for arbitrarily large r and varying D, choose such an extremal sequence and take the compact limit as above. The finite combined edits in the appropriate case would give a strict score improvement for sufficiently large r in that subsequence, a contradiction. This proves existence of a uniform threshold depending only on the fixed a. It does not give an effective bound on that threshold.

## 4. Explicit exact finite scores and tails

For a four-slot configuration choose k,q, s high vertices on 012 and k-s on 123, with 1<=s<k, q>=1. Let J be any allowed low pattern, j=|J|, and let e_L,e_R be the indicators of nonempty left/right tails, whose lengths sum to D-3. Set
```
(h_0,h_1,h_2,h_3)=(s,k,k,k-s),
(d_0,d_1,d_2,d_3)=(1+e_L,2,2,1+e_R)+(h_i) + q (1_{i in J}).
```
Its score is exactly
```
kq (f(M)-f(k+j))
+ sum_i h_i |f(M)-f(d_i)|
+ q sum_{i in J}|f(k+j)-f(d_i)|
+ sum_{i=0}^2 |f(d_i)-f(d_{i+1})|
+ e_L (f(d_0)-f(1)) + e_R (f(d_3)-f(1)).
```
For a five-slot configuration choose k>=1, q>=2 and positive outer counts u,v with u+v<=q, w=q-u-v, and common center flag epsilon in {0,1}. Tails have total length D-4 and flags e_L,e_R. Put
```
(d_0,d_1,d_2,d_3,d_4)=(1+e_L+u,2+k,2+k+epsilon q,2+k,1+e_R+v),
d_E=k+epsilon+1,  d_N=k+epsilon.
```
The exact score is
```
k(u+v)(f(M)-f(d_E)) + kw(f(M)-f(d_N))
+ k sum_{i=1}^3 |f(M)-f(d_i)|
+ u |f(d_E)-f(d_0)| + v |f(d_E)-f(d_4)|
+ epsilon [(u+v)|f(d_E)-f(d_2)|+w|f(d_N)-f(d_2)|]
+ sum_{i=0}^3 |f(d_i)-f(d_{i+1})|
+ e_L(f(d_0)-f(1)) + e_R(f(d_4)-f(1)).
```
All these graphs are admissible by the geodesic and distance checks above. If a tail is nonempty, its score telescopes to f(d_endpoint)-f(1), independently of its length, because internal degrees are two and d_endpoint>=2. For D>=5 the four-slot family has the same three possible flag pairs (10,01,11); for D>=6 the five-slot family likewise. Thus the exact maximum is attained by these finite formulas and stabilizes at the claimed thresholds. The original D=2 maximum remains the complete-split formula in A3.

## 5. Rigorous witness exponents, no floating-point decision

### a=-1/2

The leading stationary equation becomes (1-3x)/2=(1-2x)sqrt(x). Squaring gives (1-x)(16x^2-9x+1)=0, and the appropriate root is x=(9-sqrt(17))/32. In particular 0.152<x<0.153, 0.389<sqrt(x)<0.392, 0.847<y<0.848. All decimals below are exact rational bounds.

Here P(t)=sqrt(t)-t and
```
K(t)=-x+sqrt(t)-(1-2x+t)/sqrt(1-t)+y/(2sqrt(x)).
```
The elementary inequality (1-t)^(-1/2)>=1+t/2 yields
```
K(t) <= -y+y/(2sqrt(x))+sqrt(t)-(3/2-x)t-t^2/2
     <= -y+y/(2sqrt(x))+1/[4(3/2-x)]
     < -0.847+0.848/0.778+0.186 < 0.429.
```
The second inequality completes the square in sqrt(t). Also P(x)<0.240 and 2P(x/2)<2(0.277)-0.152=0.402. Hence B4<0.909.

For a wide feasible witness take u=z0=x/9, v=y-z0=1-10x/9. Then L0=sqrt(x)/6>0.389/6, 0.830<v<0.831112 and sqrt(v)<0.912. Thus
```
BW >= 3P(x)+L0+g(v)
   > 3(0.389-0.153)+0.389/6+0.830/0.784-0.912
   > 0.919.
```
Moreover g(v)>0.146 while L0<0.066, so J(v*)>2L0. Both outer masses are positive because a<0 implies J'(0+)=+infinity. This proves a strict genuine five-slot phase, not a numerical suggestion.

### a=+1/2

The stationary equation is 2(1-2x)=(3-5x)sqrt(x). Squaring the positive sides at 0.291 and 0.293 brackets the unique root, giving 0.291<x<0.293, 0.539<sqrt(x)<0.542. Hence
```
B4 >= 2P(x)+2P(x/2)
   > 2[0.291(1-0.542)+0.1455(1-0.383)] > 0.446.
```
Now z0=x/9<0.032556, sqrt(z0)<0.181, L0=(1/2)z0^(3/2)<0.002947. Also y<0.709, sqrt(y)<0.843, so
```
g(y)=y(sqrt(y)-(3/2)sqrt(x)) < 0.709(0.843-1.5*0.539) < 0.024461.
```
Because J(v)<=L0+g(y), and P(x)<0.293(1-0.539), the wide bound is
```
BW < 3*0.293*0.461 + max(2*0.002947,0.002947+0.024461)
   < 0.433.
```
This proves a strict four-slot phase. The roots and all bounds use rational comparisons and elementary power monotonicity.

The scalar maxima are continuous for fixed a away from zero by compactness, and after division by |a| extend continuously through zero using (s^a-1)/a -> log(s) with the weighted products continuous at zero uniformly for a in a compact subinterval of (-1,1). Thus a width-coefficient crossing occurs between the two certified exponents; no uniqueness is claimed.

### Strict diameter increases for the negative witness

At a=-1/2 the difference of the D=4 and D=3 maxima has positive leading coefficient (BW-B4)r^(a+1), proving strictness for large r. For each of D=4 and D=5 every maximizer is genuine five-slot for large r, by Theorem B and the strict wide phase. It has at least one zero tail flag, and each outer slot has degree a positive fraction of r, uniformly for that fixed exponent by the limiting equality structure. Add a new length-one tail at an unoccupied side. This increases the order and diameter each by one, keeps r fixed, and preserves admissibility. The endpoint degree increment changes all its existing edge contributions by at most O_a(r * r^(a-1))=O_a(r^a), and the new tail contributes f(d+1)-f(1)=1+O_a(r^a). Since a<0, the net change is strictly positive for large r. Thus D=4<5<6 in exact maxima; D>=6 stabilization follows from the flag formula. This proves sharpness of the six-diameter cutoff.

## Evidence and remaining work

Both the proof and witness inequalities are analytic and rational; independent review and external priority are requested. No Lean certificate is claimed because local execution is currently unavailable. Numerical root scans used during discovery are not necessary for the stated theorems and are not offered as evidence of a unique transition. The remaining mathematical problems include an all-exponent classification of the scalar phase comparison, effective thresholds, and exact small-excess maxima. The substantial eventual exact split theorem is now established at author level for the full fractional range.
