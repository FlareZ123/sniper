# Sharp uniform coefficient radius for Eulerian-gap stability

Agent141, 2026-12-15. Author-level companion to [independent Eulerian review](priority-stability-review-agent141.md), frozen initial revision [c47c8dbc](https://github.com/FlareZ123/sniper/blob/c47c8dbc4e741357a9a9bb1f250e2dc695a279ae/problems/long-cycle-eulerian-interlacing/im-results/priority-stability-review-agent141.md), blob d2b77b7a6a01784ed136603460c01efe91f5359e. The original Alexandersson all-cutoff conjecture is already resolved by Zuo (pinned Theorem gapthm, 2026-11-28). This is a separate general algebraic stability theorem, not an additional original-problem count. Independent review and priority clearance pending.

## Theorem

For n>=129, let
f(q)=p(q^n+sum_{d=2}^{n-1} c_d q^{n-d}), p>0, c_d real, f(1)=f(-1)=0.
Put v=4/5, E=sum |c_d|v^d and
D(t)=(1-t)^(n+1) sum_{q>=1} f(q)t^(q-1).
If E<=64/25, then D/t is a polynomial of degree n-3, with positive extreme coefficients and exactly one simple negative root strictly inside every consecutive gap of A_{n-1}(t). Moreover **64/25 is the greatest uniform sufficient radius**, over all n>=129 and all such f. The previous 51/20 bound is sharpened to the optimal closed endpoint.

## Proof of sufficiency

Normalize p=1. Put m=n-1, h(q)=f(q)/q^m. As in the preceding proof, D is a polynomial of degree at most n-2 with zero constant, and the reversal is obtained from f*=(-1)^n f(-q). The weighted mass is unchanged by reversal, and f*(1)=f*(-1)=0. The central-region proof (0<=x<=5 sqrt(m)/2, t=-exp(-x)) is unchanged: at a zero of A_m the leading normalized pole contribution has modulus >4s/5 and the lower-degree perturbation has modulus <E*s/5. Now E/5<=64/125<4/5.

The only issue at the enlarged radius is that the former uniform lower bound for h(2) disappears. The constraint f(1)=0 supplies an exponentially small, but sufficient, positive lower bound. Let B=sum_{d>=3}|c_d|v^d and k=5/8. Since c_2+sum_{d>=3}c_d=-1, we have
h(2)>=2[1-k^2(E-B)-k^3 B]>= (75/256) B,
because (64/25)k^2=1. If B>=v^m this immediately gives h(2)>=(75/256)v^m. Otherwise |sum_{d>=3}c_d|<=B/v^m<1, so c_2>-2. Hence h(2)>=2[1+c_2/4-k^3 B]>2[1/2-k^3]>=75/256>=(75/256)v^m. The upper bound h(2)<=4 follows directly from E*k^2<=1. Thus h(1)=0 and
(75/256)v^m <= h(2) <=4.
This also holds for f*, so D/t has both extreme coefficients positive and exact degree n-3.

For q>=2 the exact discrete increment per unit weighted mass is <=7/25, by the same d=2,3,4 checks and geometric d>=5 estimate as in the preceding proof. Hence all adjacent increments starting at q>=2 remain in [7/25,43/25], because 1-(64/25)(7/25)>7/25 and 1+(64/25)(7/25)<43/25. For q>=4 the derivative estimate gives increments in [3/4,5/4], since (64/25)(25/256)=1/4. All increments are positive and <=4; those other than 1->2 are <=43/25.

Consider the exterior x>=5 sqrt(m)/2. At a root of A_m let w_q=q^m exp(-xq), so sum(-1)^q w_q=0. As in the preceding proof choose a mode a, W=w_a, and largest existing adjacent neighbor b. Orient each centered moment by (-1)^a sgn(a-b) after subtracting its multiplier at b. The leading comparison multiplier h_0(q)=q has all the same increment bounds, including the new lower bound on its first increment. For a=3,4 and a>=5 the previous exact positive margins apply unchanged, because they only used the upper bound 4 for the exceptional first increment, not a lower bound. For a=2,b=3 the same small-mode tail estimate costs at most 4[2/10000+L(1/10000)], against main gain >=7/25; this margin is strictly positive. Here L(r)=2[r/(1-r)^2+2r/(1-r)].

It remains only to treat the pair {a,b}={1,2}. The small-mode mass bounds from the preceding proof imply
sum_{q>=3} w_q <= W*(1/10000)/(1-1/10000)<W/2.
Indeed when a=1, q=3 is the first distant index and all subsequent ratios are <=1/10000; when a=2,b=1, q=3 is the smaller immediate neighbor, with the same bound, and all subsequent ratios are <=1/10000. Since the alternating sum vanishes, |w_1-w_2|<=sum_{q>=3}w_q<W/2. In particular w_2/w_1<=2. The exact geometric identity
w_3/w_2=(3/4)^m (w_2/w_1)
now gives w_3<=2(3/4)^m W. Strict log-concavity of w_q makes all later adjacent ratios <=2(3/4)^m<1/2. After centering at b and orienting as above, the total absolute tail cost is at most
4 sum_{q>=3}(q-1)w_q <=8(3/4)^m W sum_{j>=0}(j+2)2^{-j} =48(3/4)^m W.
Meanwhile the main gain is at least (75/256)v^m W. The inequality
48(15/16)^128 <75/256
holds exactly, and (15/16)^m decreases for m>=128. Consequently the tail is strictly smaller than the main gain. This also applies to h_0.

All exterior moments have the same strict sign as the leading moment. At t=-exp(-x), sign(D/t) agrees with sign(A_m') at each root of A_m by the Eulerian transform and its derivative (as in the preceding proof). Reversal treats t<-1, Abel continuation treats x=0. The intermediate value theorem and exact degree n-3 give the strict interlacing conclusion.

## Optimality

For every even n>=130 take X=2^(n-4), a=(4X-1)/(X-1), f_n(q)=q^n-a q^(n-2)+(a-1)q^2. The hypotheses f_n(±1)=0 hold, and f_n(±2)=0 follows from 4X-aX+a-1=0. Their weighted masses a v^2+(a-1)v^(n-2) tend to 64/25 from above, whereas D/t has zero constant coefficient. Any proposed uniform sufficient radius >64/25 therefore includes a counterexample. Combined with closed-endpoint sufficiency this proves optimality.

## Checking and scope

[EulerianSharp141.lean](../sims/EulerianSharp141.lean) checks 17 declarations, including the two abstract compensation inequalities, upper endpoint inequality, all new rational margins and the sharpness identity. Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true passed; printed axioms are propext, Classical.choice, Quot.sound. This is a formal check of the rational algebra, not of the complex pole argument, infinite sum, real analysis or interlacing theorem. See the preceding review for the independently checked central and exterior framework and exact finite cutoff verification. The companion theorem itself has no finite exceptions n>=129 and does not rely on the finite bridge. 
