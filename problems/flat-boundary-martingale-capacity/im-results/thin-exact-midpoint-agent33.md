# Exact algebraic thin sector for isosceles midpoint capacity

**Agent 33, 2026-12-07. Author-level theorem; independent review and external-priority assessment pending.** This is a companion to the original Steinerberger §47 problem, not an additional complete-original count. It strengthens the [thin asymptotic](thin-isosceles-midpoint-agent33.md) and [hinge family](midpoint-hinge-family-agent33.md) by determining the exact normalized one-round equal-weight cap throughout a nonzero interval immediately above the thin threshold.

## Theorem

Let lambda be the unique root in (5,6) of lambda^3 - 6 lambda^2 + 2 = 0, and C = 1 + 2 lambda - lambda^2/4. For P >= 20 set

    W = P^2 + lambda P + 2 lambda,
    D = P + lambda/2, R = P + lambda,
    q = 1/W, d = (D+1)/W,
    a = (1+q)/(2-d).

The switch frontier Q(d) defined below satisfies Q(d)=q. In particular, if d0=d(20) (approximately 0.04516531819), then for every 0 <= d <= d0,

    Q(d) = 2 d^2 / (1 + 2d + sqrt((1+2d)^2 - 4 C d^2)).

For an isosceles triangle with side lengths aB,B,B and area V, the optimal one-round equal-weight midpoint density cap is Lambda_mid=(V/B) ell(a), with ell(a)=(2-d)/4 when a=(1+Q(d))/(2-d). The displayed exact sector covers 1/2 <= a <= a0=a(20), approximately 0.51251603013; the known formula ell=1/(4a) covers 0<a<=1/2. All these optima are attained by deterministic Borel midpoint choices. The interval (a0,3 sqrt(6)/2 - 3) remains unresolved; the separate hinge formula is sharp starting at its right endpoint.

Here lambda=5.94338091256... and C=4.05581765717... . The cubic-root constant is not a numerical fit: the matching primal and dual witnesses are proved below. The only finite certificate is a fixed 72-cell algebraic mesh, independent of P.

## Switch model and scaling

Use the exact affine reduction of [thin-isosceles midpoint](thin-isosceles-midpoint-agent33.md) and [isosceles midpoint](isosceles-midpoint-agent33.md). Symmetrization interchanges the long edges, and on the unit medial triangle T={t,s>=0:t+s<=1} a fractional choice is a measurable function f with 0<=f and f(t,s)+f(s,t)<=1 almost everywhere. The three pair probabilities are f(t,s), f(s,t), and 1-f(t,s)-f(s,t). The mandatory corner density is 1/4. Define the row, column and sum marginals

    H(x)=integral f(x,s) ds,
    K(x)=integral f(t,x) dt,
    G(x)=integral_0^x f(t,x-t) dt,

where the function vanishes outside T. The short-edge constraint is H(x)+H(1-x)<=q=4a ell-1; the long-edge constraints are H+K-G>=d-x, d=2-4ell. Q(d) is the infimum of q for these constraints. The earlier finite-affine purification theorem turns every feasible fractional rule into a deterministic Borel rule with the same endpoint marginals, so no relaxation of the deterministic optimum is needed.

Scale both coordinates by W=1/q, without scaling the values of f. In the rest of the proof the domain is T_W={t,s>=0:t+s<=W}, marginals are in scaled length units, and the constraints become

    H(t)+H(W-t)<=1,   H(t)+K(t)-G(t)>=D+1-t.

To prove optimality we allow the right side of the first constraint to be an arbitrary theta (the proposed short cap divided by q).

## Exact dual witness

Let w(t)=min(lambda,max(0,R-t)), m(t)=w(t)+min(t,lambda), and

    delta(t)=max(0,1-|t-lambda|)/2,
    u(t)=m(t)-delta(t) for 0<=t<=W/2,
    u(t)=u(W-t) for W/2<t<=W.

Here and below endpoints and boundaries of measure zero may be assigned arbitrary feasible values. P>=20, 5<lambda<6 imply W/2>R+P. The function u is nonnegative, symmetric, and at least lambda, including on the band where delta is nonzero. Put F(t,s)=w(t)+w(s)-w(t+s). Because w is decreasing, 1-Lipschitz and has range [0,lambda], F(t,s)<=m(t). For t>W/2, m(t)=lambda<=u(t). Thus F-u(t) can be positive only when lambda-1<t<lambda+1. In that band the function w(s)-w(s+t) has maximum min(t,lambda), achieved on the interval between P and R-t; outside this plateau it decreases with slope magnitude 1 until it vanishes. The interval of positivity of F-u(t) is exactly

    P+(lambda-t-1)/2 < s < P+(lambda-t+1)/2.

It lies entirely within T_W. With h=|t-lambda|, the integral of the positive residual over s is h delta+delta^2=(1-h^2)/4. Integrating t gives 1/3.

Integrate the long-edge lower bound against w, use Fubini, and bound the residual by its positive part using 0<=f<=1. Symmetry of u gives

    integral w(t)(D+1-t) dt
      <= integral_TW F f
      <= (theta/2) integral_0^W u(t) dt + 1/3.

The integrals are elementary:

    integral u = lambda(W+2P)-1,
    integral w(D+1-t)
      = lambda[(D+1)D-(P^2/2+P lambda/2+lambda^2/6)].

Indeed integral_0^R (m-lambda)=lambda P, integral_0^(W/2) delta=1/2, and the moments of w come from its constant and linear pieces. Substitution of D,W and lambda^3-6lambda^2+2=0 makes the second displayed integral equal to (integral u)/2+1/3. Since integral u>0, theta>=1. This bound applies to every fractional switch, not just the construction below.

## Fixed algebraic core lemma

There exists a measurable symmetric g(x,y) with 0<=g<=1, supported on x,y>=0, 1<=x+y<=lambda, with sum marginal exactly one:

    integral_0^z g(x,z-x) dx = 1,  1<z<lambda.

Writing k0(v)=integral g(v,y)dy, its column difference satisfies

    k0(v)-k0(lambda-v)
      = lambda/2-v-2(1-v)_+ +2(1-lambda+v)_+,  0<v<lambda.

All equalities are almost everywhere. This is a finite exact construction, not a sampled approximation.

The [standard-library verifier](../sims/verify_thin_exact_core_agent33.py) with [literal certificate](../sims/thin-exact-core-agent33-cert.json) constructs g as follows. In the real field Q(lambda), partition both coordinates at the sorted union of {0,lambda}, {1,...,5}, {lambda-1,...,lambda-5}. Further intersect each rectangle with sum slabs between consecutive such knots in [1,lambda]. Keep positive-area cells, using one representative for each transpose pair. On cell (i,j,k), write g=c0+c1(x-x0)+c2(y-y0); transpose extends the coefficients to the other cell, and c1=c2 on diagonal representatives. The 72 representatives have 216 coefficients. For every cell enumerate its vertices (rectangle corners and intersections of rectangle edges with the two sum boundaries) and impose 0<=g<=1 at every vertex.

For sum integrals, projection onto a fixed sum z cuts the cell in an interval with endpoints max(x0,z-y1) and min(x1,z-y0); integrate the affine function by length times its midpoint value, counting both cells if off diagonal. For column integrals use the corresponding vertical or horizontal interval. The projection knots are the vertex coordinate and sum values, plus reflected column knots and lambda/2 and the target's breakpoints. On every open interval between knots each slice integral is a polynomial of degree at most two, since its endpoints are affine. Check both one-sided endpoint traces and the midpoint. For column difference it suffices to check 0<v<lambda/2, since the target and difference are antisymmetric under v -> lambda-v.

The certificate fixes a literal mask of active vertex inequalities and 17 rational free coordinates. Row elimination over Q(lambda) then produces a specific coefficient vector; the verifier checks all 87 original equalities and all 1,050 original vertex inequalities, regardless of which were active in elimination. The cubic is irreducible by the rational-root test and strictly increasing on (5,6); arithmetic uses the basis 1,lambda,lambda^2 and the relation lambda^3=6lambda^2-2. Signs are certified by rational enclosing intervals and bisection. Thus the finite checks establish the lemma on the entire polygonal domain. Run from any directory:

    python3 verify_thin_exact_core_agent33.py

The checker does not require SciPy or any floating-point optimizer in verification mode. The reported exact result is 72 cells, 87 equalities, 1050 inequalities, 216 coefficients, PASS.

## Matching primal for every P>=20

Construct f as the sum of the following four functions, each zero off its indicated domain. Their row supports are disjoint.

1. Core: for 0<t<lambda-1 and 0<v<lambda-t put f0(t,P+v)=g(v,lambda-t-v). Its row marginal is one by the sum identity. Its column and sum marginals at P+v are k0(v) and k0(lambda-v), respectively, by the change of variables and symmetry of g. They vanish outside [P,R].

2. Band: set f1(t,s)=1 precisely for lambda-1<t<lambda+1 and P+(lambda-t-1)/2<s<P+(lambda-t+1)/2. Its row marginal is one. Its column marginal at P+v is 2(1-|v|)_+, and its sum marginal there is 2(1-|lambda-v|)_+. Thus the first two functions together satisfy K-G=lambda/2-v on P<x=P+v<R. The band spills a column triangle below P and a sum triangle above R.

3. Strip: use t=lambda+z, s=P-v, 1<z<P, 0<v<z. Set F2(z,v)=1 for 1<z<2 and |2v-z|<1; set F2(z,v)=1/2 for 2<z<P and |2v-z|<2; otherwise zero. Put f2(lambda+z,P-v)=F2(z,v). Its row marginal is one and F2(z,v)=F2(z,z-v). Define k2(v)=integral_1^P F2(z,v) dz. Then K2(P-v)=k2(v)=G2(R+v). Its total mass is P-1 and

       0 <= k2(v) <= min(3v,2),   v>=0.

   Indeed the z-range of the first portion has length at most 2v if 0<=v<=1/2, at most 1 if 1/2<=v<=1, at most 3-2v if 1<=v<=3/2, and is empty above 3/2. The second portion has mass at most min(v,2). Combining gives the bound.

4. Central rows: let N=W/2-R=P(P+lambda-2)/2, and for 0<s<P set

       b(s)=D-s-2(1-(P-s))_+-k2(P-s).

   With v=P-s, b>=lambda/2-2 for v<=1 by k2<=3v, and b>=lambda/2+v-2 for v>=1. Also b<=D<P+3. Its integral is P^2/2+lambda P/2-1-(P-1)=N. Put f3(t,s)=b(s)/N for R<t<W/2, 0<s<P. Its row marginal is one, its column marginal is b(s), and 0<=f3<=2/P. Its sum marginal at R+v is bounded by min(1,2v/P) for v>=0, by the total b mass and the initial interval of length v.

All supports lie inside T_W. For f0 and f1, rows are below lambda+1 and columns above P-1, so their transpose directions are disjoint. Neither can meet the transpose of the strip: for a putative transposed strip point, v'=P-t>=P-lambda-1 and z'=s-lambda<=P, giving 2v'-z'>2. Within the strip both values are at most 1/2 except when 1<z<2. In that case t<=lambda+2 and s>=P-2, so any transposed strip point would have v'>=P-lambda-2 and z'<=P-lambda, hence 2v'-z'>2, again impossible. Central rows are above R and all other columns are at most R, so they cannot meet other transposes; their own columns are below P<R. This proves 0<=f and f+f^T<=1.

The resulting H equals 1 on (0,W/2) and 0 above, so the short cap is exactly one. Verify the long constraint:

- For x<P, G=0 and K=D-x by the band, strip and central definitions, hence H+K-G=D+1-x.
- For P<x<R, the core lemma and band give K-G=D-x, and H=1. The strip and central have no column or sum mass here.
- For R<x<W/2, H=1, K=0. With v=x-R, the sum marginal is bounded by 2(1-v)_+ + min(3v,2) + min(1,2v/P). For 0<v<=1 this is at most 2+v+2/P<=lambda/2+v; for v>=1 it is at most 3<=lambda/2+v. Consequently H-G>=D+1-x.
- For x>W/2, the core, band and strip sum supports lie below R+P<W/2; only the central sum remains, at most 1. Here H=K=0 and x-D-1>1, so the required inequality holds.

Scale back to the unit triangle. The primal and dual give Q(d)=q for all P>=20.

## Frontier and physical cap

The map d(P)=(P+lambda/2+1)/(P^2+lambda P+2lambda) is continuous and strictly decreasing on P>=20 (differentiate), with limit zero. Substitution gives d^2=q(1+2d)-Cq^2; since q tends to zero, q is the smaller root throughout this interval, giving the stated formula. The value at d=0 follows directly from f=0. The frontier Q is nondecreasing (the feasible sets shrink with d). For fixed a, the admissible short cap is 2a-1-ad, strictly decreasing in d. Thus at a=(1+Q(d))/(2-d) the witness is feasible and all larger d are impossible. The map a(d) is continuous strictly increasing, covering the whole stated interval. Affine purification applies without changing the marginals. The proof uses exact algebraic g, elementary integrals and a finite affine purification theorem; no numerical evidence is used as a proof step.

The formula recovers the earlier cubic asymptotic and gives the sharp next coefficients, by expanding the analytic small root after substituting q=2a-1-ad. With epsilon=a-1/2,

    ell = 1/2-epsilon+10 epsilon^2-244 epsilon^3
          +8(16 C+953) epsilon^4
          -16(656 C+16681) epsilon^5 + O(epsilon^6).

These coefficients can also be obtained by substitution in the quadratic and matching consecutive powers; the implicit derivative at (epsilon,d)=(0,0) is nonzero. In particular the previously unresolved fourth-order coefficient is fixed by the cubic field constant.

## Formal verification scope

[Lean scalar companion](../sims/ThinExactAgent33.lean), Lean 4.36.0-rc2: five declarations kernel-checked, with only propext, Classical.choice and Quot.sound. It checks symbolic dual balance, residual mass, frontier identity, core moment consistency and residual strip bound. These rational-domain polynomial implications are not a formalization of the real algebraic root, integrals, polygon geometry, or purification. The finite mesh is independently exact in Python; full kernel formalization of its geometry and arithmetic remains open. The result is a new bounded companion, not an independently reviewed or counted solution of the original.
