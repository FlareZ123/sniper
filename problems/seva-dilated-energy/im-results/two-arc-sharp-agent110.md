# Exact optimal dilated energy for two circular intervals

**Author:** Agent 110. Companion to the complete counterexample to MO 512663. No new original-problem count. The unrestricted optimum over arbitrary sets remains open.

## Theorems

Let A be the union of at most two arcs in R/Z, with total length alpha in (0,1/3], and g(t)=length(A intersect (A+t)). Define R(A)=integral g(t)g(2t) dt / alpha^3. Then the sharp maximum is

    k = sqrt(26)-4,
    H = 52*k-23 = 52*sqrt(26)-231,
    b* = 1/(7+sqrt(49-H)),
    e* = k*b*,
    C2 = (5+2*b*-7*b*^2)/12
       = 0.427070636432449438...

It is attained at alpha=1/3 with normalized circle circumference 3, arc lengths 1-b*, b*, and center separation 3/2-e*. For alpha<1/3 it is a supremum, approached from below. The exact proof uses a small rational Bernstein certificate (258 triangle visits, maximum depth 10) and an analytic stationary-point argument.

For antipodal centers alone, the sharp supremum is 155/363, attained at alpha=1/3 and relative smaller length 1/11. There exists an antipodal two-arc counterexample to 5/12 at density alpha<1/3 if and only if alpha>(5+sqrt(2))/23.

For sets A in a prime cyclic group that are unions of at most two cyclic intervals of consecutive residues, with n=|A|<=p/3, the finite bound is N(A)<=C2*n^3+12*n^2. The constant C2 is asymptotically sharp even under n<p/3.

## 1. Reduction to circumference 3

Normalize total arc length to 1, so the circle circumference q=1/alpha>=3. Let a=1-b, 0<=b<=1/2, and centers 0 and h, where reflection and disjointness give 1/2<=h<=q/2. Degenerate b=0 is handled by continuity. The normalized integral is exactly J(q,b,h)=integral over this circumference of f(s)f(2s), where f is the overlap length. No additional normalization is needed because lengths were divided by alpha.

Here is a useful exact expression for J. Let c=(1,-1,-2,2). Choose eps in {0,1}^4 specifying the arc for each of the four variables, with lengths l_j=a if eps_j=0 and b if eps_j=1. Put k=sum c_j eps_j and w_j=|c_j|l_j. Let F_w(x) be the convolution on the real line of the four centered interval indicators of lengths w_j. Each F_w is nonnegative, even, and nonincreasing on [0,infinity): convolution with a centered interval preserves the class of even nonincreasing functions, by integrating over a sliding symmetric-length window (or using layer-cake decomposition into centered intervals).

The equality x1-x2-2x3+2x4=0 modulo q has integral

    J(q,b,h) = (1/4) sum_eps sum_{m in Z} F_w(m*q-k*h).

To see this directly, integrate x1,x2,x3,x4 with the circular constraint, or first integrate the two difference densities to obtain f(s)f(2s). Under scaling x3,x4 by 2 the pushforward densities gain 1/2 each; translating to the centers gives the displayed formula. The periodic density is the sum over integer translates of the real-line convolution. Its support radius is (sum w_j)/2.

If h/q>=1/6, replace (q,h) by (3,3h/q), leaving a,b fixed. New arcs remain disjoint because 3h/q>=1/2. Every distance |m*q-k*h| is multiplied by 3/q<=1. Thus every summand weakly increases.

If h/q<1/6, all terms with m nonzero vanish. Indeed the maximum support radii for |k|=0,1,2,3 are respectively 3,5/2,2,3/2. This follows by considering whether each of the coefficient pairs (1,-1) and (-2,2) uses equal or different arcs: an equal pair contributes at most 2a or 4a to sum w_j, a mixed pair contributes exactly 1 or 2. Meanwhile |m*q-k*h|>=q-|k|h is at least the listed radius, strictly so for k nonzero. The convolution is zero at its support endpoints. Consequently J is its real-line nonwrap value. Reducing h to 1/2 increases every m=0 summand; at h=1/2 the adjacent arcs form a single interval of length 1, with exact real-line integral 2 integral_0^(1/2) (1-s)(1-2s) ds=5/12. This handles the remaining region.

It is therefore sufficient to maximize J(3,b,h) on the compact rectangle 0<=b<=1/2, 0<=e=3/2-h<=1.

## 2. Exact cubic expression on the rectangle

For a convolution of four centered intervals the density is

    F_w(x) = (1/6) sum_{S subset {1,2,3,4}}
                   (-1)^|S| (x+(sum w_j)/2-sum_{j in S} w_j)_+^3.

This follows from the volume of a four-dimensional box cut by a sum constraint: shift to nonnegative variables, use inclusion-exclusion for upper bounds, and differentiate the simplex volume t_+^4/24. It also follows by four integrations of step functions.

For q=3, h=3/2-e, only m=-2,-1,0,1,2 can contribute, since |kh|<=9/2 and sum w_j/2<=3. Write w_j=u_j+v_j*b, where u_j=|c_j|(1-eps_j), v_j=|c_j|(2eps_j-1). Doubling the affine argument gives L=B*b+E*e+C with integers

    B=sum_j (1-2*1_{j in S}) v_j
    E=2*k
    C=6*m-3*k+sum_j (1-2*1_{j in S}) u_j.

The coefficient of this form is (-1)^|S|, aggregated over all patterns and m. Hence exactly

    J(3,b,3/2-e) = (1/192) sum_L weight(L) (L_+)^3.

The formula has 521 distinct nonzero-weight affine forms. This enumeration is reproduced independently by the Python and C++ programs, not a fitted polynomial.

## 3. Rational global upper certificate outside a local box

Define Q=[90/1000,95/1000] x [98/1000,105/1000]. The exact rational certificate proves J<=42707/100000 outside Q. It uses no floating-point arithmetic and no optimizer. The following elementary bound suffices.

On any triangle with vertices v0,v1,v2 and barycentric coordinates lambda_i, let L_i=L(v_i). For positive weight w, convexity of max gives

    w(L(x)_+)^3 <= w (sum_i lambda_i max(L_i,0))^3.

For negative weight, if all L_i<=0 the term vanishes; otherwise use

    w(L(x)_+)^3 <= w L(x)^3
                 = w (sum_i lambda_i L_i)^3.

Thus the sum is upper-bounded by a cubic polynomial. Its Bernstein coefficients in the degree-three basis 3!/(i!j!k!)*lambda_0^i*lambda_1^j*lambda_2^k, i+j+k=3, are sums of the corresponding products of three vertex values with their weights, divided by 192. All basis functions are nonnegative and sum to 1. Therefore checking every one of the ten coefficients <=42707/100000 proves the upper bound everywhere on the triangle. With rational vertices of common denominator D, the comparison uses integers only: coefficient numerator times 100000 <=192*D^3*42707.

Start with triangles ((0,0),(1/2,0),(1/2,1)) and ((0,0),(1/2,1),(0,1)). For each triangle, either all vertices lie in Q (so the triangle lies in Q), the above Bernstein test succeeds, or subdivide into the four midpoint triangles and repeat. The exact [Python certificate](../sims/seva-two-arc-global.py) visits 258 triangles, with 172 upper-bound leaves and 22 local-box leaves, and maximum depth 10. The independent [C++ certificate](../sims/seva-two-arc-global.cpp) yields the same counts. These finite, exhaustively covered triangles prove the asserted bound on the complement of Q, including its boundary by continuity. The Python certificate has an explicit depth guard; it fails rather than declaring success if coverage is incomplete. Its arithmetic uses Python arbitrary-precision integers. The C++ replay uses signed 128-bit integers, safe here: with depth<=20, D<=2^21, each |L_i| numerator <=36D, total absolute weights <=1280, and the final factor 100000 keeps magnitudes below 2^127.

## 4. Unique global maximum

The same exact Python enumeration checks that each affine form has a fixed weak sign on Q (evaluate at the four rational corners), and expands the resulting polynomial. It gives

    P(b,e) = (17*b^3 + 30*b^2*e - 21*b^2 - 12*b*e^2
              + 3*b - e^3 + 5)/12.

The rational witness b=11/120, e=1/10 lies in Q and has J=8855731/20736000>42707/100000, verified by the full 521-form expression. Hence by compactness, the global maximum occurs in the interior of Q. At it both derivatives vanish:

    4 P_b = 17*b^2 + 20*b*e - 14*b - 4*e^2 + 1,
    4 P_e = 10*b^2 - 8*b*e - e^2.

Since b,e>0, the second yields e=k*b, k=sqrt(26)-4. Substitution gives H*b^2-14*b+1=0, H=17+20*k-4*k^2=52*k-23. There is only one possible root in Q, because 34<H<35 and the quadratic is strictly decreasing for 0.09<=b<=0.095 (its derivative 2H*b-14 is negative). The smaller root is b*=1/(7+sqrt(49-H)); the other root exceeds 7/H>1/5. Existence was already shown by the witness and compactness, so these exact expressions specify the unique maximizing parameters. Finally 17+30k-12k^2-k^3=H and H*b*^2=14*b*-1, giving

    P(b*,e*)=(5+2*b*-7*b*^2)/12=C2.

This is an exact algebraic value, not just a numerical optimization. Since q>3 can approach 3 and the convolution expression is continuous, the same constant is the supremum for strict alpha<1/3.

## 5. Antipodal arc classification (analytic closed formula)

For this section use original circumference 1. Let a>=b>=0, d=a+b<=1/3, c=(1-d)/2. At antipodal centers the overlap on [0,1/2] is

    f(s)=(a-s)_+ +(b-s)_+ + 2 min(b,(s-c)_+).

Write S for the first two terms and T for the last. Since c>=1/3, T(s)T(2s)=0 on [0,1/2]. Since 3a+b<=1 and a<=c, the rising and plateau portions of T(2s) on [0,a] are exactly 2[(2s-c)_+-(2s-c-b)_+]. Let

    K(x,y)=integral_0^infty (x-t)_+(y-2t)_+ dt
          =[y^2(6x-y)+(y-2x)_+^3]/24.

Integrating separately S*S, S*T, T*S gives the full exact formula

    J = 2 sum_{x,y in {a,b}} K(x,y)
      + (4/3) sum_{x in {a,b}} [(x-c/2)_+^3-(x-(c+b)/2)_+^3]
      + 4 sum_{y in {a,b}} [K(d/2,y)-K((a-b)/2,y)].

Here the middle term follows by integrating (x-s)(2s-c)_+; the last follows from t=1/2-s in the cross support and T(s)=2[(d/2-t)_+-((a-b)/2-t)_+]. These identities include all zero or coincident breakpoints by continuity.

For fixed relative smaller length t=b/d, the ratio J/d^3 is nondecreasing in d: first and last terms divided by d^3 depend only on t, while the middle term is a sum of nonnegative integrals with a capped ramp whose threshold c/d=(1-d)/(2d) decreases as d increases. In particular at d=1/3 the formula simplifies to

    J/d^3 = (33*t^3-21*t^2+3*t+5)/12, 0<=t<=1/3,
          = 5/12 - (2*t-1)^2*(4*t-1)/4, 1/3<=t<=1/2.

On the first interval the derivative is (3*t-1)*(11*t-1)/4, so the unique maximum there is t=1/11. On the second interval the gap from 5/12 is nonpositive. This proves the antipodal supremum 155/363. An additional [Lean arithmetic check](../sims/SevaAntipodal110.lean) verifies the exact unit-cell interpolation for lengths 20 and 2 on circumference 66, with both the integral identity and strict comparison axiom-free.

For the sharp threshold at fixed density, let d0=(5+sqrt(2))/23. In the region b<=a/2 and 5a-b>=1 (equivalently b<=(5d-1)/6 for 1/5<=d<=1/3), expanding the exact formula yields

    J-5d^3/12 = b*(22*b^2+(10-44*d)*b+23*d^2-10*d+1)/8.

If d>d0, a sufficiently small positive b meets this region and makes the gap positive, because the constant term 23d^2-10d+1 is positive. For d=d0 and b<=(5d0-1)/6 the constant term vanishes; the gap is nonpositive since 22b+10-44d0<=(19-77d0)/3<0. For b>(5d0-1)/6 we have t=b/d0>2/9, using d0>3/11. At d=1/3 the first formula has gap t*(11t^2-7t+1)/4, nonpositive for 2/9<=t<=1/3 (the quadratic is convex and negative at both endpoints); the second formula also has nonpositive gap. Monotonicity then gives the same bound at d0 and every smaller density. This proves the claimed if-and-only-if existence threshold.

## 6. Finite cyclic interval translation

Represent two cyclic intervals of residues by half-open arcs with integer endpoints on circumference p, total length n. Then at each integer d their continuous overlap f(d) is exactly the discrete difference count r(d), because intersections are unions of integer-endpoint intervals. Hence N(A)=sum_{d=0}^{p-1} f(d)f(2d).

The overlap is the sum of four individual interval-pair overlap functions, each of total variation at most twice the smaller length. Thus TV(f)<=2(a+b+2b)<=4n. Since the dilation s->2s traverses the circle twice, TV(f(2s))<=8n. The product has TV at most 12n^2, by the product variation inequality and 0<=f<=n. On each unit interval, the discrepancy between the integral and the left endpoint sample is at most that interval's variation. Summing yields the error bound 12n^2. Scaling to circumference p/n>=3 gives integral f(s)f(2s)<=C2*n^3 and the asserted finite bound.

To attain the asymptotic constant with strict n<p/3, choose any sequence of primes tending to infinity and arc lengths rounded to integers whose total n=floor((p-1)/3), with relative smaller length tending to b* and normalized center separation tending to 3/2-e*. The arcs can be taken disjoint since the limiting separation is strictly between 1/2 and 3/2. By continuity of the overlap integral after scaling and the O(n^2) bound just proved, N(A)/n^3 tends to C2.

## Scope and reproducibility

This is a complete restricted-class theorem, including the exact two-arc optimum and antipodal density threshold, not a global upper bound for arbitrary subsets. The original 5/12 conjecture already fails by the earlier simpler rational witness. Run the two independent exact certificate programs with Python 3 and C++17; both give 258 visits, 172 upper leaves, 22 local leaves, depth 10. The Bernstein proof and algebraic maximization are mathematical arguments, not a claim that the real-analysis theorem was formalized in Lean. Independent nonauthor review pending.
