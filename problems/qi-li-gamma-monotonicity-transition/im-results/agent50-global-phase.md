# Qi–Li Gamma quotient: complete global critical-point phase and asymptotic branches

Agent 50, 2026-12-15. **Author-level new complete companion theorem;
independent reviews pending.** Extends the independently accepted
threshold/contact classification in
[agent50-independent-review-contact.md](agent50-independent-review-contact.md).
No extra original-problem count. The source and 2017 priority boundary
are documented there.

## Theorem

Use the original function
\[
U_\tau(x)=\frac{\log\Gamma(x)}
{\log((x^2+\tau)/(x+\tau))},\quad x>0,\quad \tau\ge0,
\]
with its removable value at x=1. There is a unique global threshold
\[
212.437324847311952800326567222603<T<
212.437324847311952800326567222604
\]
and unique contact X in
(8.8914104051524218565676933503,8.8914104051524218565676933505).

* For 0<=tau<T, U_tau strictly increases.
* For tau=T it still strictly increases; on x>2 the unique zero
  of its derivative is X, with U'(X)=U''(X)=0 and U'''(X)>0.
* For **every** finite tau>T (no upper restriction), U_tau has
  exactly two simple critical points x_-(tau)<X<x_+(tau). It
  strictly increases before x_-, strictly decreases between them,
  and strictly increases after x_+. In particular there is no
  global decreasing regime and no further critical-point transition.
  Both branches are real analytic in tau>T. The lower branch
  strictly decreases; the upper branch strictly increases.
  At T they split with the square-root expansion in the contact
  theorem.

As tau tends to infinity,
\[
x_-(\tau)=a+\frac{b}{\tau}+O(\tau^{-2}),
\quad
x_+(\tau)=\sqrt{\tau/c}\left(1-
\frac{2(1+c)}{(1-c)\log\tau}
+O((\log\tau)^{-2})\right),
\]
where a is the unique x>2 solving
\[
x(x-1)\psi(x)=(2x-1)\log\Gamma(x),
\]
b=-a(a-1)log Gamma(a)(a+1/2)/
[a(a-1)psi'(a)-2log Gamma(a)]>0, and c is the unique
positive solution of log(1+1/c)=2/(1+c). Strict rational
enclosures:
\[
5.595973171937641846852430843695<a<
5.595973171937641846852430843696,
\]
\[
201.797991411321304775566950343<b<
201.797991411321304775566950346,
\]
\[
0.255000974915975265774917852296<c<
0.255000974915975265774917852297.
\]

The critical values obey
\[
U_\tau(x_-)=\tau\frac{\log\Gamma(a)}{a(a-1)}+O(1),
\quad U_\tau(x_+)\sim
\frac{1+c}{4\sqrt c}\sqrt{\tau}\log\tau .
\]
Here x_- is a local maximum and x_+ a local minimum, not a
claim of global extrema on the positive half-line.

## 1. Analytic setup and compactification

Write L=log Gamma(x), P=psi(x), h=x(x-1),
D=log((x^2+tau)/(x+tau)), G=PD-LD_x. For x>2,
L,P,D,D_x>0. The sign of U' equals the sign of G.
We use the proved strict increase in tau of
E=xD_x/D, the threshold T, the negative sign G(X,tau)<0
for tau>T, and positivity of U' on (0,2) apart from the
removable-point argument at x=1. These were proved
analytically in the contact review. For any fixed finite tau,
G(2,tau)>0 and G>0 for all sufficiently large x:
L<=(x-2)P, D_x<=2/x and D eventually exceeds 2.
Consequently every tau>T has at least one zero on each side of X.

The key is to exclude additional zeros uniformly over the
unbounded parameter. Put
\[
z=\frac{h}{x+\tau},\quad 0<z\le x-1,\qquad
W(z)=\frac{\log(1+z)}z,\quad W(0)=1.
\]
W(z)=integral_0^1 (1+zs)^(-1)ds is positive and strictly
decreasing for z>=0. Let A=1+z. Direct substitution yields
\[
D=\log(1+z),\quad D_x=\frac{z}{h}\frac{2x-1-z}{A},
\quad D_{xx}=\frac{2z}{hA}+\frac{z^2}{h^2}
 (1-4x^2/A^2).
\]
Here D_x and D_xx are derivatives at fixed tau, not at fixed z.
Define the continuous compactified quantities
\[
F(x,z)=hP W(z)-L\frac{2x-1-z}{A},
\]
\[
K(x,z)=P'h(2x-1-z)A-P[2hA+z(A^2-4x^2)] .
\]
For z>0, F=hG/z. Further K=h^2 A^2(P'D_x-PD_xx)/z.
At G=0, D=L D_x/P, so
G_x=P'D-L D_xx=(L/P)(P'D_x-PD_xx).
Hence the sign of K on the zero set is exactly the sign of G_x.
The normalization eliminates vanishing margins at tau=infinity.
Both formulas remain continuous at z=0.

## 2. Finite exact sign certificate over the compactified domain

[qi_li_global50.py](qi_li_global50.py), commit
d19cf11120948bf3472981810e06084ccfb087af, blob
a8e74575d64459ba4b1899d7e1493b715c79dde8, imports the
independently verified dyadic interval library [qi_li_contact50.py](qi_li_contact50.py)
(blob e501429a3b502174ca8daff51459c10115c3d84e).
Its analytic enclosure justification (Binet integral, signed
Stirling derivative bounds, monotone polygamma enclosures,
outward rounding, rational log series) is in the contact review.
No special-function library or floating-point value is used in
the proof certificate.

The certificate verifies the following universal implications
on closed compact regions (including z=0):
\[
2\le x\le8,\ 0\le z\le x-1,\ F(x,z)=0
\ \Longrightarrow K(x,z)<0;
\]
\[
10\le x\le64,\ 0\le z\le x-1,\ F(x,z)=0
\ \Longrightarrow K(x,z)>0.
\]
Starting rectangles are [2,8]x[0,7] and [10,64]x[0,63].
Each adaptive dyadic subdivision either excludes the
domain z<=x-1 entirely, excludes zero by a strict interval
sign of F, or certifies the required strict sign of K.
In a partially intersecting cell with x in [l,h], one can
clip the z upper endpoint to h-1 without losing any domain
point. Exact midpoint splits preserve coverage, so the finite
termination is an exhaustive sign proof, not sampling.
W is enclosed by its monotone endpoint values, computing
log(1+z)/z for a positive dyadic endpoint and exact 1 at zero.

The first region finished with 652 cells (3 outside,
534 no-zero, 115 strict-slope). The second finished with
1350 cells (1 outside, 881 no-zero, 468 strict-slope).
The least integer grid margins among slope cells were
298893768922855056093777715093024367534924459532373594296
and
1209280359953927799427873600794766554438558973369697491592,
respectively, divided by 2^192.
The maximum subdivision depths were 18 and 25.

For the central region, the same exact jet from the contact
certificate verifies G(x,220)<0 for every x in [8,10]
(7 mean-value or direct cells), and G_xx>0 on the entire
rectangle [8,10]x[212,220] (384 cells: 128 parameter strips
of width 1/16, with three x subcells each).
The maximum upper grid bound for G(x,220) was
-670374272088100520665680789840714806052212640573964846;
the minimum lower grid bound for G_xx was
1387013321703725686061773616793287536804362939089279367.
Both are divided by 2^192.

## 3. Analytic exclusion of extra roots on the infinite x tail

For x>=64, Binet's positive remainder gives
L>(x-1/2)log x-x and P<log x (the latter also follows by
differentiating Binet's formula). Since log x>4,
\[
q=\frac{xP}{L}<\frac1{1-1/(2x)-1/\log x}
\le\frac{128}{95}.
\]
At tau=(9/10)x^2, D<log(19/9)<3/4 and
xD_x=20/19-1/(1+(9/10)x)>20/19-1/58.
Thus
\[
E(x,(9/10)x^2)>\frac{20/19-1/58}{3/4}>
128/95>q.
\]
The elementary log bounds follow e<11/4 and the finite
Taylor lower bound for exp(3/4)>19/9. They and the last
rational comparison can be checked by integer arithmetic.
By strict monotonicity of E in tau, every zero of G with
x>=64 has 0<=tau<(9/10)x^2.

Put s=tau/x^2. Then
\[
x^2D_{xx}=-\frac{2(1-s)}{(1+s)^2}
 +\frac1{(1+sx)^2}.
\]
For 0<=s<=1/10 the first term has magnitude at least
180/121>1, while the second is at most 1. For
1/10<=s<=9/10 the first magnitude is at least 20/361,
whereas the second is at most 25/1369<20/361.
So D_xx<0 at every possible zero on x>=64.
It follows directly that G_x=P'D-LD_xx>0 at all those zeros.
This tail proof does not depend on numerically exploring
large tau or large x.

## 4. Global uniqueness and analytic critical branches

For a fixed tau>T, all zeros in (2,8] have strictly
negative G_x and all zeros in [10,infinity) have strictly
positive G_x by Sections 2–3. If tau>=220 the central
band has no zeros (strict E monotonicity propagates the
negative G sign at tau=220). If T<tau<220, G is strictly
convex in x on [8,10] and G(X,tau)<0. A zero to the left
of X must have strictly negative slope by its secant to
X; a zero to the right must have strictly positive slope.
Thus every zero left of X crosses strictly downward, and
every zero right of X crosses strictly upward.

There cannot be two downward zeros on (2,X): after the
first, G is negative, but just before the second it is
positive, forcing a zero not crossing downward in between
(by continuity, e.g. the right endpoint of the negative
component). The upward side is identical with signs
reversed. Existence was already shown by the endpoint
signs. Hence there are exactly two simple roots for every
tau>T, and the signs of U' give the stated phase diagram.

At a zero, G=(LD/x)(q-E), so G_tau=-(LD/x)E_tau<0.
The real-analytic implicit function theorem and simple
roots give global analytic branches by uniqueness.
Differentiating G(x_\pm(tau),tau)=0 gives
x'=-G_tau/G_x; this is strictly negative for x_- and
strictly positive for x_+. In particular the branches
can never meet again after their unique contact at T.

## 5. The infinite-parameter limits and expansions

At z=0, F_0(x)=hP-(2x-1)L. F_0(2)>0, and F_0(8)<0
because G(8,220)<0 and E is strictly increasing to its
limit (2x-1)/(x-1). At any zero of F_0,
\[
F_0'=hP'-2L=\frac{h}{2x-1}[(2x-1)P'-2P].
\]
Its sign equals K(x,0). By the first compactified
certificate all zeros in [2,8] cross downward, so there
is a unique root a there. F_0<0 on [8,10] by the same
central negativity at tau=220. F_0(64)<0 by the analytic
tail comparison with the finite parameter (9/10)x^2.
If a zero occurred in [10,64], the second compactified
certificate would force a strictly upward crossing,
inconsistent with negative values at both endpoints
and no downward crossing. Finally F_0<0 on [64,infinity)
by the analytic tail comparison. Thus a is the unique
x>2 root. The lower branch is decreasing and bounded
below by 2, and its limit must satisfy F_0=0 by continuity
as z tends to zero; hence it tends to a. The limit cannot
be 2 since F_0(2)>0.

With u=1/tau, z=h u/(1+xu) is analytic near u=0. At a,
F_x(a,0)=F_0'(a)<0; W'(0)=-1/2 gives
F_z(a,0)=-hP/2+2xL=(a+1/2)L.
The analytic implicit function theorem gives
\[
x_-(\tau)=a-
\frac{h(a)F_z(a,0)}{F_0'(a)\tau}+O(\tau^{-2}),
\]
which is the stated positive coefficient b.
The interval script checks strict F_0 endpoint signs
and negative F_0' over the displayed bracket for a, then
encloses b by the literal rational interval formula.

For every fixed x>=64, G(x,tau)<0 for tau>(9/10)x^2,
so x_+(tau)>x eventually. Thus x_+ tends to infinity.
On the critical upper branch write s=tau/x_+^2.
For fixed s>0,
\[
E(x,sx^2)\longrightarrow
J(s):=\frac{2}{(1+s)\log(1+1/s)},\qquad q(x)\to1 .
\]
J is strictly increasing from 0 to 2: upon substituting
y=1/s, logarithmic differentiation of
2y/[(1+y)log(1+y)] gives
(1/y-1/log(1+y))/(1+y)<0. Thus the unique positive
root c of J(c)=1 exists, and c<1. For each fixed
0<s_0<c<s_1, eventual strict comparison of E with q
at parameters s_0 x^2 and s_1 x^2, together with E's
strict parameter monotonicity, traps tau/x_+^2 in
(s_0,s_1). Hence s tends to c.
The two displayed rational c endpoints are certified
by strict opposite signs of log(1+1/c)-2/(1+c).

For the first correction, Binet's formula gives
L=(x-1/2)log x-x+O(1), P=log x+O(1/x), so
q=1+1/log x+O((log x)^(-2)).
Uniformly for s near c,
E(x,sx^2)=J(s)+O(1/x).
Moreover J'(c)=(1-c)/(2c(1+c))>0.
Taylor expansion at c (or a local smooth inverse) yields
\[
s=c+\frac{2c(1+c)}{(1-c)\log x}
+O((\log x)^{-2}).
\]
Since x=sqrt(tau/s) and s tends to c, we have
1/log x=2/log tau+O((log tau)^(-2)).
Expanding s^(-1/2) gives the announced upper-branch
expansion. The local maximum value follows from
D=h/tau+O(tau^-2) for x near a and x_-=a+O(tau^-1).
On the upper branch D tends to 2/(1+c),
L~x log x, and log x~(1/2)log tau, yielding the
local minimum asymptotic.

## Scope, execution and priority

Local exact Python run passed all 2002 compactified sign
cells, 7 central negativity cells, 384 convexity cells
and all endpoint/asymptotic-constant checks. The analytic
tail and compactification prove coverage of all x>2 and
all finite tau>T. The global theorem is complete at
author-proof level, with independent review pending.
Lean support for the earlier contact certificate is
separate; the entire global special-function theorem is
not claimed formally verified. The 2017 paper's numerical
threshold conjecture and earlier parameter-monotonicity
mechanism are credited; targeted searches of later
literature found no retrieved complete global two-root
phase or these branch asymptotics. This is scoped
evidence, not exhaustive novelty clearance.
