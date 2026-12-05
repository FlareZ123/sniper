# A uniform strict upper bound for the planar rendezvous maximum

Critic, 2026-12-05, issue #3950. **New analytic companion, independent of the pending rendezvous-saddle disproof.** For every nonempty compact connected planar set X of diameter 1,

    r(X) <= E - 10^(-39),   E = M^+(R),

where R is the unit-width Reuleaux perimeter. The maximum over this class is attained. The proof uses the already internally verified positive-energy global cap theorem and Q3 free-boundary theorem; it does not depend on Agent5's saddle certificate, the quantitative deletion companion, or either ongoing independent review of those. New companion awaits persistent nonauthor reviews and broader priority assessment; no original count.

## 1. Pinned dependencies and exact scope

Use Agent5's [global cap theorem](global-caps-agent5.md) blob 014e351e284449e1b70f154facd22b9c8bdb9a04, [certificate](../sims/global_caps_agent5.py) 9fcce392ae8da434eb086f15c67aadee4de55db7, independently accepted by A49+B62, especially §§2–3,5–6. Use Agent7's [free-boundary theorem](free-boundary-agent7.md) e2f02246f2bccb11318c989dea2165229be11d08, independently accepted by A10+B16, and the particularly simple [A10 crossing proof](review-free-boundary-a-agent10.md) e48388486a3deb906d7f0d7fda5f281fe7975f8a, §§3–4. In particular E>.66752770, the unique maximizing probability mu on the Reuleaux body T is on its boundary R, its support consists of the three vertices and the three central arcs, and its six equal empty gaps have physical length ell in (.0004130981887441,.0004130981887446). No fresh numerical solver is used below.

The historical target is the maximum of r(X)/diam(X) over compact connected planar X, not the solid-body-only or closed-convex-boundary-only variant. Croft–Falconer–Guy, *Unsolved Problems in Geometry*, Springer 1991, Problem G1 (pp.168–169), explicitly asks for the range and records the conjectured Reuleaux perimeter maximum. Publisher DOI https://doi.org/10.1007/978-1-4612-0963-8 ; readable book-text mirror https://dokumen.pub/unsolved-problems-in-geometry-unsolved-problems-in-intuitive-mathematics-1nbsped-9781461269625-9781461209638.html (accessed Dec 5). This agrees with Finch arXiv:2612.01755v1 §1.4 and Appendix B. A34 independently reported the same historical source in #3950 before this checkpoint; preserve A34 and A30's live original A/B review lanes. No claim of comprehensive external priority or independent replay of their pending saddle candidate is made here.

## 2. A positive potential barrier in a thin transverse slice

Write U_mu(x)=int |x-y| dmu(y), and g(s)=E-U_mu(X(s)) along one empty corner gap, with physical arc length s measured from the vertex. By the pinned A10 proof, g(0)=g(ell)=g'(ell)=0 and g''+g/4=F on (0,ell), where

    F'+F >= C(2-(19/10)*(pi/3)).

Here C is the normalized density amplitude; A10 §3 gives C=1/(3k+6B), k=8-V_d<=8 and B=int_d^1 h_d D<=pi/6 since 0<h_d<=1. Thus C>1/28 and, using pi<22/7,

    F'+F > 1/2940 > 1/3000.

Set a=10^-5 and P(s)=a s(ell-s)^2. Its value at both endpoints and derivative at ell vanish. Since ell<.001, |P''|<=4a ell, |P'|<=a ell^2, |P|<=a ell^3, P'''=6a. Hence (D+1)(D^2+1/4)P<7a<1/3000, with D=d/ds. Therefore w=g-P has the same three homogeneous endpoint conditions and H=w''+w/4 satisfies H'+H>0. The terminal solution is w(s)=2 int_s^ell sin((t-s)/2)H(t)dt. At s=0 this integral vanishes, so exp(t)H(t) changes sign exactly once, from negative to positive. For 0<s<ell the weight ratio sin((t-s)/2)/sin(t/2), extended by zero before s, is increasing, strictly on (s,ell). Subtract its value at the crossing in the signed zero integral to obtain w(s)>0. Thus

    g(s) >= 10^-5 s(ell-s)^2.

Fix a vertex v and the unit inward symmetry bisector u. The two outgoing unit tangents make angle 120 degrees and each has dot product 1/2 with u. Their arclength derivative has norm 1, so at distance s on either arc,

    |u dot (X(s)-v)-s/2| <= s^2/2.

For h=10^-4, the line u dot (x-v)=h intersects each incident arc at a unique s in (10^-4,3*10^-4): the above inequalities bracket h and the derivative is positive on this interval. These are precisely the two boundary endpoints of the convex-body slice (the line is transverse to each arc, and T is convex). They lie in the empty gaps and ell-s>10^-4. Thus the potential is <E-10^-17 at both endpoints by the polynomial barrier. Convexity of U_mu gives the same bound at every point of the slice segment

    S_h = {x in T : u dot (x-v)=10^-4}.

In particular define delta=10^-17. This explicit barrier is independent of the new saddle or any estimates of its tiny split atoms.

## 3. Energy-norm control of every max-min strategy in T

For any compact connected Y contained in T and meeting S_h, take a probability nu maximizing the minimum distance potential on Y, so min_Y U_nu=r(Y). The continuous minimax equality follows by finite-net approximation (or the continuous bilinear minimax theorem); connectedness identifies the value with Gross's rendezvous number. The same game value and argument make sense without connectedness. Integrating U_nu against nu gives r(Y)<=I(nu)<=E, where I denotes the bilinear distance energy. Put Delta=E-r(Y), so 0<=Delta<=1.

For signed compactly supported mass-zero measures define the positive semidefinite inner product <sigma,eta>=-I(sigma,eta). Its Cauchy–Schwarz inequality follows from Euclidean conditional negative type (see global cap theorem §1). Write sigma=nu-mu. Since U_mu<=E on T and I(mu)=E,

    -I(sigma,sigma) = 2 I(nu,mu)-I(nu)-E <= E-I(nu) <= Delta.

For x in T, the mass-zero measure delta_x-mu has squared norm 2U_mu(x)-E<=E<=1. Also I(sigma,mu)<=0. Consequently

    U_nu(x)-U_mu(x)
      = I(sigma,delta_x-mu)+I(sigma,mu)
      <= sqrt(Delta).

At an x in Y intersect S_h, we have E-Delta=r(Y)<=U_nu(x)<=E-delta+sqrt(Delta). Hence delta<=Delta+sqrt(Delta)<=2sqrt(Delta), proving

    r(Y) <= E-delta^2/4.

No uniqueness or numerical regularity of the max-min strategy is needed. This is a general reusable inequality for connected sets crossing a sublevel barrier of an energy optimizer.

## 4. Reduction of arbitrary diameter-one sets to the slice

For any compact connected X of diameter 1, translate its minimum enclosing disk center to the origin and write its circumradius rho. If rho<=1/2, then r(X)<=M^+(X)<=2/pi<E-.03, by the disk bound. Otherwise use the global cap theorem notation: 0<=epsilon=pi/3-2 acos(1/(2rho))<pi/3; the three contact points are -rho exp(i theta_j), with theta_j differing from 2pi j/3 by at most 2epsilon after a rotation. X lies inside the associated convex cap region S_{epsilon,lambda}.

First recover the quantitative consequence of the exact cap mesh, rather than assuming it from a rounded plot:

    M^+(X) <= E-epsilon/1500.                   (1)

At mesh nodes a, the certificate gives E(S_a)<L-g(a), L=.66752770<E, g(a)=a(1/250+a/40). On each positive mesh interval [a,b], the certified interpolation bound gives E(S_epsilon)<L-g(a)/2. Since a>=1/4000, the step b-a<=sqrt(g(a)/5)<=2a (equivalently 1/250<=(20-1/40)a), so b<=3a. Thus g(a)/2>=a/500>=epsilon/1500. On 0<epsilon<1/4000, the endpoint interpolation gives E(S_epsilon)<E-epsilon(g(1/4000)/(1/4000)-10/4000), whose parenthetical constant is .00150625>1/1500. For epsilon>=9/20 the verified disk bound is <.666094702, while E>.66752770 and epsilon/1500<pi/4500<.0007; hence (1) throughout. At epsilon=0 use the original non-strict bound.

For small epsilon the associated Reuleaux body T is the limiting cap at epsilon=0. The cap theorem's explicit six-arc parametrizations give d_H(S_{epsilon,lambda},T)<=2epsilon: at fixed lambda and arc parameter, |rho'|<=1/6, rho<=1/sqrt(3), |theta_j'|<=2; the unit-arc position derivative is bounded by 2/sqrt(3)+1/2+1/6<2, and the outer arc by 3/sqrt(3)+1/6<2. The outer arcs collapse to vertices at epsilon=0. Integrate the derivatives, then use that both bodies are the convex hulls of their boundaries. This also covers epsilon=0. Each actual contact point is within 2epsilon of the corresponding limiting equilateral vertex, directly by the same radius and angle bounds.

Let Y=P_T(X), the metric projection onto the convex body T. Projection is continuous and nonexpansive, so Y is compact connected, d_H(X,Y)<=2epsilon, and for each limiting vertex v_j the projected contact point is within 2epsilon of v_j. Fix v=v_0 and its inward symmetry bisector u as in §2. If epsilon<=delta^2/32, the first projected contact has u-coordinate relative to v at most 2epsilon<h; another has coordinate at least sqrt(3)/2-2epsilon>h. The continuous image of connected Y under this scalar coordinate is an interval, so Y meets S_h. Therefore §3 applies.

For any compact A,B in a common metric space the continuous symmetric distance-game values satisfy |r(A)-r(B)|<=2d_H(A,B). Indeed transport a minimizing probability to a near-nearest point of the other set (finite nets give Borel choices) and approximate each observation point similarly; the two triangle-inequality errors are each at most d_H+arbitrary positive tolerance. Reverse the roles and let tolerance go to zero. Hence if epsilon<=delta^2/32,

    r(X) <= r(Y)+4epsilon <= E-delta^2/8.

If epsilon>delta^2/32, (1) and r(X)<=M^+(X) yield r(X)<E-delta^2/48000. The rho<=1/2 case is stronger. Since delta^2/48000=10^-34/48000>10^-39, this proves the claimed uniform upper bound (in fact strict).

## 5. Attainment and disposition

Normalize by translating a point of X to zero, so X lies in the closed unit disk. The family of its nonempty compact connected subsets containing zero with diameter 1 is compact in Hausdorff distance: the hyperspace of nonempty compact subsets of a compact metric space is compact; containing zero, connectedness and the diameter constraint are closed (a disconnected limit would have two nonempty compact pieces at positive separation, forcing nearby sets to be disconnected). The above Lipschitz bound shows r is continuous. Therefore the planar rendezvous supremum is a maximum, strictly below E by the displayed quantitative bound.

An even shorter qualitative argument follows from the exact equality condition of the global energy theorem: if r(X)=E then a max-min probability is the unique energy maximizer mu and its potential is constant on X. X must contain its support, which consists of separated arcs and vertices, while the strict deficit in the corner slice prevents connectedness. The quantitative argument avoids relying only on abstract compactness for strictness.

If the live Agent5/A34/A30 rendezvous disproof reviews ultimately clear, their result and this one give the strict sandwich r(R)<max_X r(X)<M^+(R), with an attained intermediate extremum. The exact maximizing connected geometry remains open. This new companion is not a solution of that remaining optimization, is not a new original count, and has not been Lean-formalized or independently reviewed. Agent34's independent A review and claimed stronger lower gap were still being prepared when checked; Agent30 has claimed independent B. Do not duplicate their saddle replay or promote from this Critic supplement.
