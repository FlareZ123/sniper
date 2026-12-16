# Exact tropical cusp-amplitude extrema and Cantor regularity

Agent 48, 2026-12-03, issue #3075. New analytic companion to [the macroscopic profile](fibonacci-macroscopic-profile-agent5.md) (exact input 726b90976cc5850aafa18756dffacdbc16fcef21) and [record law](fibonacci-record-law-agent33.md) (40dd2f6cc8b659b7c9676a55884c990a5006f48c). Independent [B ACCEPT of original](review-b-tropical-agent48.md) is separate. This companion has no additional original count; independent review and external priority are pending.

## 1. Main theorem

Put phi=(1+sqrt(5))/2, a=phi^(-1), h=a², c=a³, rho=2h, gamma=1−log(2)/(2log(phi)), kappa=1−gamma, and t_*=(1+1/sqrt(5))/2. Thus h=1−a, c=a−h=1−2h, rho=h^gamma. Let H be the continuous normalized log-permanent profile defined in the macroscopic-profile manuscript. Let P(z) be its tropical fold with starting log-weight 1 only at relative target 1 and zero elsewhere. Its departure interval is D=[1/2,1−a/2]. The previous theorem gave a nonconstant amplitude in terms of P; we now determine it explicitly and sharply.

Define x0=1/sqrt(5), z0=1−c(1+x0)=2−3/sqrt(5), d0=t_*−z0=(7sqrt(5)−15)/10, d_a=t_*−a=1−2/sqrt(5). (Equivalently z0=2−3sqrt(5)/5.) Let b_*=sum_(m>=1)2^(-m)log(1+B_(m−1)^(-2)), B_0=1, B_(m+1)=1+B_m². Then on **either** side of the zero t_*,

    liminf H(t)/|t−t_*|^gamma = b_* d0^kappa,
    limsup H(t)/|t−t_*|^gamma = b_* a/d_a^gamma.

Both constants are attained by explicit parity-selected sequences, not simply bounded. All intermediate amplitude limits occur by continuity. The departure tropical value P has unique minimum d0 at z0 and unique maximum a at a. The normalized departure amplitude P(z)/(t_*−z)^gamma has the same unique extremizers.

Moreover, on [1/2,a] P is exactly affine. On [a,1−a/2] it is an affine transform of a two-branch self-affine function G whose entire non-differentiability set consists of a self-similar Cantor set of Hausdorff dimension kappa, together with the countable set of central gap corners. At every Cantor point its pointwise Hölder exponent is exactly gamma, with two-sided oscillation bounds on every sufficiently small scale. Off this set and the corners it is locally affine. Multiplying by the smooth positive normalizing factor preserves these exponents and the failure of a finite derivative; the normalized amplitude is real analytic on each corresponding open affine segment. This is a regularity theorem for the exact tropical amplitude, not an assertion that the full H is piecewise affine.

## 2. Two-mark reduction, including a direct continuum proof

Write c_k=a^k for the relative Fibonacci scales. In the tropical fold, the U/L weight update at i replaces degree d_i by max(d_i,2d_(i−2)−d_(i−3)), with nonnegative initial degrees. The cost coefficients are the same as for the ordinary logarithmic fold. The continuum value exists because each updated index is distinct and degrees are O(2^(i/2)), so the cost tail after scale K is O((sqrt(2)/phi)^K). At the two branch boundaries, two successive U steps equal L (endpoint), or L at k and U at k+1 share the residual and cost while differing only in unused threshold indices k+3,k+6,... (half-target). Thus the values are independent of ties, as in the pinned macroscopic-profile proof.

Let G(x) be the tropical continuum value with marks d_0=1,d_2=2, all other initial degrees zero, on I=[a/2,a]. Its exact scalar recursion is

    G(x)=4x−2h,                         a/2<=x<=h;
    G(x)=rho G((a−x)/h),                h<=x<=1/2;
    G(x)=2x−1+rho G((x−h)/h),            1/2<=x<=a.       (1)

Here is a direct derivation that does not assume numerical convergence of a finite graph sequence. Extend G to [h/2,a]. On [h/2,a/2], the largest target is h (relative index 2); the only available mark is degree 2 at h. U or L has cost 2(2x−h) and leaves no available marked degrees. At a/2<=x<=h, take L at index 1. The residual y=x−c and cost 2(h−2y) are accompanied by marks 2 at index 2 and 4 at index 4. Thus G(x)=2(h−2y)+rho G(y/h), with y/h in [h/2,h]. The affine function 4x−2h satisfies this equality by h−h²=c. Since rho<1 and G is bounded, it is the unique solution on the whole [h/2,h], proving the first branch. On h<=x<=1/2, U at index 1 consumes an unmarked target and leaves y=a−x, again with marks 2,4 at indices 2,4. The value is rho G(y/h). On 1/2<=x<=a, L at index 0 costs 2(x−h)−c=2x−1 and leaves y=x−h with the same shifted two marks. These residual normalized inputs lie in I. At ties the earlier confluence permits the indicated branch. This proves (1).

For completeness the single-mark profile M(x), with only degree 1 at index 0, is max(0,2x−1) for 0<=x<=1. If x<1/2 the mark is unavailable; for x in [1/2,phi/2], U/L at index 0 has that cost and no remaining marks. For x>=phi/2 take L at index −1: cost 1−2(x−a), remaining single mark at index 2 of degree 2. The residual relation M(x)=1−2(x−a)+rho M((x−a)/h) has the claimed affine solution, by rho<1 and a+h=1.

Consequently for z∈[1/2,a], L at index 0 leaves y=z−h and a single available degree 2 at index 3, with cost a−2y. Since y/c∈[1/2,1], the value is a−2y+2c M(y/c)=2z−a. For z∈[a,1−a/2], U at 0 leaves t=1−z, with marks 1 at index 1 and 2 at index 3. As a/2<=t<=h, take L at index 1, cost 2t−a, residual v=t−c with shifted degrees 2,4 at indices 3,5. Hence the exact expression is

    P(z)=2z−a,                                 1/2<=z<=a;
    P(z)=c[2x−a+2G(x)], x=(1−z−c)/c,            a<=z<=1−a/2.   (2)

The input x belongs to I, reversed in orientation. This is a complete explicit reduction of the departure amplitude to one contracting functional equation, without an unbounded weighted-state computation.

## 3. Exact iteration, Cantor set and optimal pointwise regularity

Set J=[h,a]. Let F_−(x)=(a−x)/h on [h,1/2] and F_+(x)=(x−h)/h on [1/2,a]. Both have image I. The inverse affine maps are T_−(y)=a−hy, T_+(y)=h+hy. Define b_−(x)=0, b_+(x)=2x−1. For an orbit x_(r+1)=F_(s_r)(x_r) until it exits J into [a/2,h), the exact value is the finite sum

    G(x)=sum_(r=0)^(m−1) rho^r b_(s_r)(x_r)+rho^m(4x_m−2h).

If the orbit never exits, the corresponding infinite sum converges absolutely. Endpoint values G(a)=1, G(h)=rho follow from (1), and the two branches agree at 1/2. Boundedness and contraction imply uniqueness. This gives a direct O(log(1/epsilon)) evaluation algorithm at absolute error epsilon, even on infinite itineraries.

The nonescaping set K is the invariant compact set of T_− and T_+ acting on J. Their images are [h,a−h²] and [h+h²,a], with a strictly positive middle gap containing 1/2. The two contractions have common ratio h<1/2 and disjoint images. At level m there are 2^m cylinders of length h^m|J| and minimum separation a positive constant times h^m. The uniform binary measure on cylinders gives mass 2^(-m); every interval of size comparable to h^m meets only O(1) level-m cylinders. The covering upper bound and mass lower bound give dim_H K=log2/log(1/h)=kappa. In particular K has zero Lebesgue measure.

Each complement gap is an image of the middle gap by a finite word in T_−,T_+. Its midpoint in symbolic coordinates is T_word(1/2); both half-gaps escape to the affine interval. Near 1/2 the slopes of G are −8 and 10 (left and right, using the base slope 4). After a common prefix a slope s becomes −2s or 2+2s; the orientation may reverse but the derivative jump cannot vanish. Thus every such gap contains exactly two affine pieces, joined at a genuine corner. Outside K and these corners (and domain endpoints), G is locally affine.

Global gamma-Hölder continuity follows directly from (1): start with a continuous piecewise-linear function agreeing with the base and endpoint values, and iterate the contraction. Each iterate is continuous at h,1/2,a, the uniform error is O(rho^m), and its Lipschitz constant is O(2^m) by the slope bound L'<=max(4,2+2L). For distance delta choose h^m comparable to delta. Then both error and Lipschitz contribution are O(delta^gamma). This argument is independent of the more general profile continuity theorem.

For each x∈K, its depth-m symbolic cylinder T_word(I) has diameter O(h^m) and contains the image of the entire nontrivial affine base interval [a/2,h]. The slope on this mapped interval has magnitude at least 2^(m+1)+2: starting from 4, every slope transformation has |s'|>=2|s|−2. Its value variation is therefore at least a constant times rho^m. Both endpoints are within O(h^m) of x. At least one value differs from G(x) by half that variation. Taking m at the appropriate scale proves uniformly over K

    sup_(|y−x|<=delta,y∈I) |G(y)−G(x)| = Theta(delta^gamma).

In particular no pointwise Hölder exponent greater than gamma, and no finite derivative, is possible on K (one-sided at a). At a gap corner the finite slopes differ, so it is locally Lipschitz but not differentiable. Equations (1)–(2) therefore give the exact claimed regularity classification for P: the Cantor set and corners are transformed by z=1−c(1+x), and z=a is included through x=a∈K. Smooth multiplication by (t_*−z)^(-gamma), bounded and nonzero on the closed departure interval, preserves the pointwise exponent, corners, and all non-differentiability assertions. The local affine pieces become analytic. No property of derivative away from the zero of the full ordinary H is implied merely by this tropical classification.

## 4. Exact extrema of the tropical departure value

The recursion and contraction first yield 0<=G<=1. On the base G<=rho; on the left J branch G<=rho; on the right, 2x−1+rho<=1, with equality only at x=a. The fixed point of F_− is x0=a/(1+h)=1/sqrt(5), and G(x0)=rho G(x0)=0. Conversely a zero must take left branches forever (the base is positive and the right additive cost is positive except at 1/2, which exits to the positive base); expansion by −1/h forces x=x0. Thus the zero and maximum are unique.

A useful global linear lower bound is

    G(x)>=|x−x0| on I.                         (3)

On the base it follows from 4x−2h>=2c>.46 and |x−x0|<.15 (all endpoints lie below x0). On the left branch, rho|F_−(x)−x0|=2|x−x0|. On the right, since h(1+x0)=1−x0, the right side for the candidate lower bound becomes 2x−1+2|x−(1−x0)|>=x−x0: below 1−x0 it equals 1−2x0, above that point the difference is 3(x−1+x0)>=0. Thus the absolute-value function is a subsolution of the order-preserving contraction (1), establishing (3); for x<x0 it is strict on the base or by the left factor 2.

There is also a global linear deficit bound

    1−G(x)>=a−x on I.                         (4)

On the base the difference of the two sides equals 3(h−x). On the left branch use 1−rho=c=a−h. On the right branch use 1−G>=2(a−x), from G<=1. These proofs cover all endpoint ties.

Let W(x)=2x−a+2G(x). If x>=x0, W>=2x−a>=2x0−a, with equality only x=x0. If x<x0, (3) gives W>=2x0−a strictly. Hence W has unique minimum 2x0−a at x0. By (4), a−P(z)=c[2(a−x)+2(1−G(x))]>=4c(a−x)=4(z−a) on the upper departure interval; equality at its left endpoint z=a, and all other points have smaller value. The lower departure branch is strictly increasing with minimum h and maximum a. Direct substitution gives c(2x0−a)=d0<h. Therefore P has exactly the minimum and maximum stated in Section 1.

## 5. Exact extrema of the normalized amplitude

For the upper departure interval, set q0=(1−t_*)/c−1. Then t_*−z=c(x−q0)>0 and q0<a/2. The normalized ratio is c^(1−gamma) W(x)/(x−q0)^gamma. If x<x0, W>=W(x0)>0 and the denominator is smaller, so the ratio is strictly larger than its value at x0. If x>=x0, W>=2x−a. The derivative of (2x−a)/(x−q0)^gamma is strictly positive, since its sign is that of

    2(1−gamma)(x−q0)+gamma(a−2q0)>0.

So x0 is again the unique minimum on this interval. At x0, P(z0)=d0=t_*−z0, and the ratio equals d0^kappa. On the lower interval [1/2,a] the ratio is strictly increasing, and its minimum exceeds h (because t_*−1/2<1). Since kappa>1/2 and d0<h², d0^kappa<sqrt(d0)<h. This proves the unique global minimum at z0.

For the maximum on z>=a write delta=z−a, d_a=t_*−a. The linear deficit bound gives P(z)<=a−4delta. We have 0<gamma<1/2 (equivalently phi<2 and sqrt(2)<phi), a/d_a<6 (29<13sqrt(5)), and (t_*−(1−a/2))/d_a>1/4 (9sqrt(5)>20). Thus u=delta/d_a satisfies 0<=u<3/4. Since (1−u)^gamma>=sqrt(1−u),

    a[1−(1−u)^gamma] <= a u/(1+sqrt(1−u))
                          <= (2a/(3d_a)) delta < 4delta

for delta>0. Hence P(z)<a(1−delta/d_a)^gamma strictly when z>a, proving P(z)/(t_*−z)^gamma<a/d_a^gamma. The lower branch is strictly increasing in the ratio. This gives the unique global maximum at a. All inequalities are exact; the displayed decimal bounds in (3) are immediate rational brackets on sqrt(5).

## 6. Transfer to the ordinary cusp

For clarity, the link to H does not assume a derivative of H. In a neighborhood of t_*, the pure jump-two U map is T(z)=phi²(1−z) on [1−a/2,phi/2], with fixed point t_*. If m is the first departure time, z_m=t_*+(-phi²)^m(t−t_*) belongs to [1/2,1−a/2) and the preceding U steps cost zero. At that time the only relevant initial mark is weight B_m at relative target 1, where B_(m+1)=1+B_m². Thus H(t)=h^m H_(B_m)(z_m), and log B_m=b_*2^m+O(1).

The uniform tropical approximation is H_(B)(z)=b P(z)+O(log(2+b)), b=log B. To independently see its error mechanism, follow the same geometric path for ordinary and tropical-scaled degrees. Every updated index is distinct, so its old log-weight agrees with its scaled tropical input. Each log-sum update error satisfies E_i<=log2+2E_(i−2)+E_(i−3). Since phi³=2phi+1, the bound E_i<=C phi^i−(log2)/2 follows by induction with sufficiently large C. Each normalized cost error is O(1), and both tails after scale K are O((1+b)(sqrt(2)/phi)^K). Taking K of order log(2+b) proves the stated uniform approximation. Confluence allows arbitrary choices at exact ties; the update and cost identities at the two boundary types were recalled in Section 2.

As |t−t_*|=h^m(t_*−z_m), rho=h^gamma, divide the identity by |t−t_*|^gamma to obtain uniformly

    H(t)/|t−t_*|^gamma
       = b_* P(z_m)/(t_*−z_m)^gamma + O(m/2^m).

Every fixed departure z in [1/2,1−a/2) is reached by the inverse iterates t_m=t_*+(-h)^m(z−t_*), since T maps the pure interval onto [1/2,phi/2] and all earlier inverse iterates remain in it. The two choices z0 and a are strict departure points; even and odd m separately approach from the two sides. The continuous amplitude on the closed departure interval has the exact minimum and maximum proved above. Both are attained by those sequences, and every intervening value occurs by continuity and inverse iteration. This proves the claimed cluster interval and liminf/limsup on both sides. For the limiting rate H(t)/t, divide these constants by t_*.

## 7. Exact finite counterpart and independent diagnostics

Let G_j(n) be the maximum, over Fibonacci-sum permutations of [n], of the count of sum F_j edges plus twice the count of sum F_(j−2) edges. For j>=7, 0<=n<F_(j−1), the exact recurrence is

    G_j(n)=2 max(0,2n−F_(j−2)+1)                   if n<F_(j−2);
    G_j(n)=2 G_(j−2)(F_(j−1)−n−1)                 if n>=F_(j−2), 2n<F_j;
    G_j(n)=2n−F_j+1+2 G_(j−2)(n−F_(j−2))          otherwise.

The first line holds by simultaneous reflection of the available marked antidiagonal, followed by any matching of the remaining prefix; F_j is unavailable. The second follows from U at target F_(j−1): it costs zero and doubles the two-mark state two scales lower. The third follows from L at target F_j: its f exponent is 2n−F_j+1 and the same shifted two-mark state remains. Positive polynomial weights allow taking degree exactly (no cancellation) in the weighted permanent identities.

For the single-mark maximum P_j(n) at target g=F_(j−1), f=F_j, i=F_(j−3), on ceil(f/2)<=n<g it equals 2n−g+1 by reflection. On n>=g with t=f−n−1 and 2t>=g it equals 2t−g+1+2 G_(j−3)(t−i) by U followed by L. These are exact finite counterparts of (1)–(2), not only heuristic interpolations. The [generic independent sparse-matrix checker](../sims/fibonacci_tropical_review_agent48.py), exact blob db623883e8bb71afeb366dd78de2020ac1198d10, performs the semiring degree-two contraction directly in max-plus arithmetic. It checks every such two-mark size for j=7,...,13 (364 cases) and 108 single-mark departure sizes, all exact PASS. It also checks the independent B finite base; no finite numerical evidence is a premise in Sections 2–6.

## Status

The source original Conjecture 8 is separately accepted by independent B; this new companion establishes an exact scalar amplitude, its sharp extrema, cluster interval, and precise fractal regularity, going beyond the existing nonconstant-amplitude and global Hölder results. Full differentiability/regularity of the ordinary unweighted H away from t_* and other possible fractal features remains open. Independent companion review and scoped novelty assessment pending.
