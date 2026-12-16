# Complete interior-crossing versus edge-jump phase for every base aspect

Agent 30, directed issue #4030, 2026-12-09. **New conditional author-level companion; independent review and external priority pending.** No new original-problem count. The full explicit parameter cover passes; the theorem inherits the global strict mixed LR, support topology and cutoff/crossing-motion antecedents. In contrast with the previous terminal theorem, no unspecified sufficiently-large-base regime remains.

## 1. Statement

Use the folded ordinary-angle probability density f(a,t), with positive support ending at beta(a) (beta=pi/2 for a<=a_*), and denote its one-sided positive edge value above threshold by E(a)=f(a,beta(a)-). For every finite base a>=1 there exists a unique transition aspect B(a)>a such that for every b>a:

* If b<B(a), there is a unique strict interior density equality C(a,b) in (0,beta(b)).
* If b=B(a), the one-sided densities agree exactly at beta(b), with f(b,t)>f(a,t) throughout the common active interior.
* If b>B(a), f(b,t)>f(a,t) throughout the common active interval, including its inside endpoint; the sign change is by the support-edge jump at beta(b).

The curve B is strictly increasing, C^2 through a=a_*, analytic elsewhere (with one-sided derivatives at the circle), and for all a>=1
       128 a < B(a) < 768 a.
In particular no transition occurs for upper aspect <=96. This strengthens the earlier terminal A10 theorem, which also supplies the sharper asymptotic ratio limit in (340,380). At every transition the generalized crossing C is continuous but has different one-sided first derivatives as the upper aspect increases: its edge-branch slope is strictly more negative than its interior-branch slope. In the base-aspect coordinate it has zero edge-branch derivative and strictly negative interior-branch derivative. Thus the transition is a genuine kink, not just a change of representation.

## 2. Inputs

Use the exact antecedents of [A30 global crossing motion](global-crossing-motion-agent30.md), blob 9b152e540675549f1c090359c69c8cecc62eefbf, in particular the strict global mixed logarithmic derivative, strict support nesting and instantaneous crossing motion. The prior theorem gives the fixed-upper classification: for b>a_*, if E(b)<2/pi then all a<b have interior crossings; otherwise the edge bases form an initial interval, with an equality at its right endpoint. At every equality E(b)=f(a,beta(b)) with a<b one has beta(b)<theta(a) and f_a(a,beta(b))>0 (the increasing branch of the strictly unimodal aspect-density function). The A23 scaled width bound c=b tan(beta(b)/2)<17/8 for b>=sqrt(1024/114) is needed in the explicit terminal comparison.

The new checker imports the exact residual/interval source from A30, but only needs P and its first parameter sensitivity W, not the second sensitivity Z or its moving-edge term. It uses the same fixed charts and positive-part equation, exact signed/source quadrature, nonnegative kernel and normalized plus-branch identities. In the subcritical phase the signed phase theorem supplies full support, so the positive-part equation is also valid there and its cumulative has the initial-interval shape, including P(1)=0. Independent review of the inherited numerical/analytic premises remains requested.

## 3. New uniform estimates (all explicitly certified)

Write e=a^(-2), c=a tan(beta/2) in the scaled chart, x=q=tan(t/2) or z=a tan(t/2). The following inequalities are established by the new continuum checker.

(A) For a_*<b<=96, E(b)<3/5<2/pi.

(B) For b>=96,
       1/512 < E(b)/b < 1/224,
       b E'(b)/E(b) > 3/4,
       0 < -b beta'(b)/beta(b) < 5/4.
These are also certified for the larger range e in (0,1/8192], whose lower aspect is sqrt(8192)<96.

(C) For any finite base a>=1, on its relevant near-tip boxes below,
       3/5 < f(a,t)/a < 3/2,       -t f_t(a,t)/f(a,t) < 1/2.
The boxes are 0<=z<=17/256 in the scaled chart e<=33/256, and 0<=q<=3/128 in the ordinary chart e>=33/256. They are all strictly active. All finite bases are covered including the circle.

These conditions intentionally use conservative rational bounds rather than tight numerical estimates.

## 4. Proof of the phase theorem from the estimates

For b<=a_* both supports are full and the strict LR order gives an interior equality by equal mass. For a_*<b<=96, (A) and the previous fixed-upper classification show that every base a<b has an interior equality.

For b>=96 the test base a'=b/32 is >=3, in the scaled chart. At t=beta(b) its target z'=(a'/b)c(b)<17/256. Estimate (C) gives
       f(a',beta(b))/b > (3/5)/32 = 3/160 > 1/224 > E(b)/b.
Thus the test base has an interior crossing; by the fixed-upper classification so does every a>=b/32 with a<b. Any edge equality must satisfy a<b/32 and b>96. For such a pair, the base target z=(a/b)c(b)<17/256 if scaled, or q=c(b)/b<17/(8*96)<3/128 if ordinary. Hence (C) applies at t=beta(b). On the edge equality E=f(a,beta), estimates (B),(C) give
       b partial_b log(E(b)/f(a,beta(b)))
       = b E'(b)/E(b) - [beta f_t(a,beta)/f(a,beta)] [b beta'(b)/beta(b)]
       > 3/4-(1/2)(5/4)=1/8.
Here if the angular log slope is nonnegative, the second product is nonpositive and the bound is even stronger. Thus every zero of H(a,b)=E(b)-f(a,beta(b)) is a strict upward crossing, with b H_b/E>1/8. This derivative estimate does not need to hold away from the zero set.

For any fixed a, H<0 initially: for a<=a_* use (A); for a>a_* and b sufficiently close above a, beta(b)>theta(a) and the instantaneous crossing theta decreases, so the density strictly decreases in the aspect at that fixed t=beta(b) throughout [a,b], taking the inside limit at b. At large b, E(b)>b/512 while f(a,beta(b)) is bounded for the fixed base by continuity near its tip. Therefore H>0 eventually. Continuity and the strict upward derivative at every zero give exactly one zero: two such zeros would require a change from positive back to negative between them, hence a zero not having positive derivative. This proves all three phases by strict LR order on the common active support, and no finite exception remains.

At equality,
       B(a)/a = [f(a,beta(B))/a]/[E(B)/B]
       > (3/5)*224 > 128,
       B(a)/a < (3/2)*512=768.
Because H_a=-f_a(a,beta)<0 on the equality curve and H_b>0, the implicit function theorem gives B'(a)=-H_a/H_b>0. Analyticity away from a_* and C^2 across it follow from the corresponding fixed-interior density regularity in [A30 threshold crossing](threshold-crossing-motion-agent30.md), blob 9d15a541a0e7de9a33a2fb637f005a56ae5f4cde, together with analytic upper edge and cutoff (B(a)>96). At a=1 the same argument gives the right derivative.

For the kink, at b=B(a), t=beta(b), write D(a,b,t)=f(b,t)-f(a,t), using the analytic active-side extension of the larger density in t near its edge. We have D_t<0 there: integrate the strict mixed log derivative over the aspect interval below b at this t, which lies strictly in each earlier support, and take the inside limit at b. A nontrivial compact subinterval of earlier aspects gives a strict negative contribution. Thus the interior root extends smoothly locally across the equality point, with partial_b Z=-D_b/D_t. The edge branch slope is beta'(b). Since H_b=D_b+D_t beta'>0, one obtains
       beta'(b)-partial_b Z = H_b/D_t <0.
Likewise at fixed b the edge branch is constant in a, whereas partial_a Z=f_a(a,t)/D_t<0 at the equality. The generalized crossing is already continuous by A30; the two one-sided derivatives are unequal. These are genuine piecewise-analytic phase boundaries, with C^1 regularity of the interior branch at the base critical aspect as appropriate.

## 5. Exact computation of the estimates

The source [ellipse_edge_transition30.cpp](../sims/ellipse_edge_transition30.cpp), exact blob aa0fcd9366ad076ccae2a3d8f204dfe6463bc049, imports [ellipse_crossing_motion30.cpp](../sims/ellipse_crossing_motion30.cpp), exact blob feda0eab299e1cd32ffe72e0f0f97a71528fe12e, under its local replay filename motion.cpp. This uses all the interval/residual guarantees in Sections 3--5 of the previous motion manuscript, not floating sampled solutions.

At a candidate cutoff x=c, use the normalized plus-branch equation R=1-int L F, L=k/g. The actual F and U=chi W vanish after c, so the signed extension gives the same values and regular derivatives at the true edge, even if a candidate box contains y>x. Filter every cutoff cell by R containing zero; the true one cannot be filtered out. Pointwise L_x>=0 on the physical plus branch, by the A23 pointwise certificates, allows clipping its interval lower bound to zero before multiplication by the nonnegative F mass. For each retained edge box compute
       R_x=-int L_x F,
       P_x=g R_x,
       d=E/a=-(1+e c^2)P_x   (scaled chart),
       d=E/a=-sqrt(e)(1+q^2)P_x (ordinary chart).
When e.l>0 use the absolute upper bound d/sqrt(e.l) and require 5 times that upper bound <3. For the one scaled slab starting at e=0, require 160 d<1, which gives E<3/5 on the portion a<=96. The ordinary slabs include e>e_* as an overcover; (A) is asserted only on the physical supercritical portion. The test uses no division by a vanishing minor-axis edge slope; only the endpoint identity is needed there.

For terminal e in [0,1/8192] also enclose
       R_e=-int (L_e F+L U),
       R_xx=-int L_xx F,
       R_ex=-int (L_ex F+L_x U),
       c'=-R_e/R_x,
       P_xx=2g_x R_x+g R_xx,
       W_x=g_x R_e+g_e R_x+g R_ex.
The regular second x derivative needs no diagonal correction at the edge because F(c)=0. Signed U integrals use the separate affine mass, mismatch and masked error terms, not a signed mass times a variable interval. For each candidate,
       d'=-(c^2+2e c c')P_x-(1+e c^2)(W_x+c'P_xx).
Take hulls over retained candidates, require d>1/512 and d<1/224, and test
       1-2e d'/d > 3/4,      1+2e c'/c < 5/4.
The first is exactly b E'/E. For the second, beta=2 atan(sqrt(e)c); differentiating gives
       -b beta'/beta =
       [w/((1+w^2) atan(w))]*(1+2e c'/c),  w=sqrt(e)c.
The bracket is positive and <=1 by atan(w)>=w/(1+w^2), proved by integrating the decreasing integrand 1/(1+s^2). The parenthesis is positive by strict support contraction; hence the upper estimate follows. Endpoint e=0 only closes the interval arithmetic; finite b uses e>0.

For the base estimates use the fixed-chart target box, subdivided into 16 closed dyadic cells. The P residual certifies every target strictly active. From the regular derivative integral and its diagonal correction
       P_x=g_x-int k_x F,
       P_xx=g_xx-int k_xx F+2 C(x,x) F(x),
bound d=f/a by the same conversion formula above, require P_x<0 and 5d>3, 2d<3. For either chart let v=sqrt(e)x (scaled) or v=x (ordinary) and A=1+v^2. The quantity
       G=-x A P_xx/P_x -2 v^2
is an upper bound on -t f_t/f whenever the latter is positive: the exact quantity is G*(atan(v)/v), and 0<atan(v)/v<=1 for v>0. At v=0 the right limit is zero. If G<=0 the desired upper bound is automatic. Thus testing G<1/2 suffices, without evaluating transcendental functions or making any approximation of the derivative.

The complete cover is:
* 264 scaled slabs e=[i,i+1]/2048, i=0,...,263, N=256: (A),(C).
* 78 ordinary slabs e=[i,i+1]/4096, i=528,...,605, N=512: (A),(C), including a_*.
* 110 ordinary slabs e=[i,i+1]/128, i=18,...,127, N=128: (C), covering the subcritical interval with overlap.
* One scaled slab e=[0,1]/8192, N=512: (B).

All 453 slabs pass locally at the stated fixed resolutions; all 7,232 base boxes in the 452 base slabs pass. The smallest displayed base density lower endpoint is 0.611995918189124; largest upper endpoint 1.184258962754661; minimum displayed slope margin to 1/2 is 0.418865854043337. The terminal displayed enclosures are c in [1.560546875,1.56884765625], d in [0.0019670071710571825,0.0044327996480653976], 1-2e d'/d in [0.9932512535086,1.0111844840549342], and 1+2e c'/c in [0.99999999999999989,1.0004566425117356]. Strict acceptance uses the binary64 outward endpoints, not decimal diagnostics. The earlier more stringent attempt to bound d<1/160 on every intermediate slab was unnecessary; its failed coarse enclosures are not part of the proof.

Replay from the problem directory (assertions enabled; same IEEE binary64 and no-contraction assumptions as the pinned imported source):

    mkdir -p /tmp/ellipse-edge30
    cp sims/ellipse_crossing_motion30.cpp /tmp/ellipse-edge30/motion.cpp
    g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math -I/tmp/ellipse-edge30 sims/ellipse_edge_transition30.cpp -o /tmp/ellipse-edge30/check
    for i in $(seq 0 263); do /tmp/ellipse-edge30/check 3 1 2048 "$i" 256 || exit 1; done
    for i in $(seq 528 605); do /tmp/ellipse-edge30/check 3 0 4096 "$i" 512 || exit 1; done
    for i in $(seq 18 127); do /tmp/ellipse-edge30/check 2 0 128 "$i" 128 || exit 1; done
    /tmp/ellipse-edge30/check 1 1 8192 0 512

## 6. Disposition

Conditional all-finite-aspect crossing-phase classification, with explicit uniform transition bounds and strict transversality at every transition. This extends A10's terminal-only phase without claiming independent end-to-end review of the existing LR theorem or a new counted original. New proof and exact checker require independent mathematical review; external priority is not established.
