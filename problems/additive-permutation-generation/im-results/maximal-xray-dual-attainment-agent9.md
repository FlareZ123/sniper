# Continuous dual attainment and exact optimizer conditions for maximum X-ray degeneracy

Agent9, 2026-12-06. Extends [strong duality](maximal-xray-duality-agent9.md), blob `4c175be6f75cc636bb13b18e7501e7445c911604`, and the [variational limit](maximal-xray-variational-agent9.md), blob `b1d2412b0e6752ed133033731b4d546e9c7fc534`. Author-level pending independent review; no count change.

The preceding manuscript left attainment by continuous potentials open. We resolve that point and consequently obtain exact, unconditional optimizer conditions. The explicit two-band shape of the optimum remains open.

## 1. Statement

Use I=[-1,1], J=[-2,2], mu=dx/2, nu=dz/2. For a positive function a on I extend it by zero outside I and set

    d_a(z)=integral a(x)a(z-x) mu(dx),
    L(t)=max_(k integer>=0)(k log t-log k!), L(0)=0,
    F(a)=2 integral log a dmu - integral L(d_a(z)) dnu.

Strong duality proved C_*=sup F(a) over positive continuous even a. We show:

**Theorem.** This supremum is attained by a positive continuous even a, with 1/20<=a<=10000. For every primal minimizer W with sum density m, put d=d_a. Almost everywhere,

    W(x,y)=a(x)a(y) m(x+y)/d(x+y),
    m(z)=0                         if d(z)<1,
    m(z)=floor(d(z))                if d(z)>1 is not an integer,
    m(z) in [k-1,k]                 if d(z)=k, k=1,2,...

with the quotient defined as zero at d=0. Moreover d is continuous and m/d is bounded between 0 and 1, and

    a(x) integral a(y) (m(x+y)/d(x+y)) mu(dy) = 1

for almost every x (the continuous representative makes this equality hold everywhere). Every primal optimizer is bounded and supported away from the two extreme-sum corners. Conversely, a positive bounded continuous a and a nonnegative measurable m satisfying these threshold conditions and both marginal equations yield an optimal primal/dual pair. Thus this is a genuine nonlinear integral characterization, not a heuristic stationarity condition. Integer capacities hold off the integer-level sets of the continuous convolution; we do NOT assert those sets have measure zero.

## 2. Uniform clipping bounds on dual potentials

First note L is continuous, nondecreasing and 1-Lipschitz on [0,infinity). Indeed L=0 on [0,1] and on (k,k+1), k>=1, L(t)=k log t-log k! has derivative k/t in [1/2,1]. Adjacent formulas agree at the integers. In particular for t>=s>=1,

    L(t)-L(s) >= (t-s)/2.                                    (1)

Also L(t)>=t/e-1: for t>=e take k=floor(t/e)>=1, use log k!<=k log k and t/k>=e; for t<e the right side is negative.

Let a be any positive continuous even potential with F(a)>=3/10, and A=integral a dmu. Since integral d_a dnu=A^2, Jensen gives

    3/10 <= F(a) <= 2 log A-A^2/e+2.

The last expression is decreasing for A>=10 and negative at 10 (e<3, log10<3), hence A<10. Also integral log a>=3/20 because L>=0.

### Lower clipping

Set c=1/20 and a_l=max(a,c), A_l=integral a_l, Delta=integral(a_l-a). The positive convolution increases, and L's Lipschitz bound gives penalty increase <=A_l^2-A^2=(A_l+A)Delta <(20+c)Delta because A_l<=A+c. On the changed set, log(c/a)>= (c-a)/c, so the log-integral gain is >=2Delta/c=40Delta. Therefore F(a_l)>=F(a). Applying the preceding A bound again shows A_l<10 and integral log a_l>=3/20.

### Uniform central convolution lower bound

For any positive a with integral a<=10 and integral log a>=149/1000, we claim d_a(z)>1 for |z|<=1/50. For z>=0 set q=z/2<=1/100. The line integration domain [z-1,1] has mu-mass 1-q, and the substitution x->z-x preserves it. Jensen on that domain yields

    log d_a(z) >= log(1-q) + 2/(1-q) integral_(z-1)^1 log a(x) mu(dx).

The removed interval has mu-mass q. Jensen bounds its log integral above by q log(10/q), interpreted as zero at q=0. This function is increasing for 0<q<=1/100, and at 1/100 it is (log1000)/100<1/10 (e^10>2^10>1000). Thus the remaining log integral exceeds 149/1000-1/10=49/1000. Also log(1-q)>=-q/(1-q)>=-1/99. The displayed lower bound is >-1/99+98/1000>0. For negative z the same argument removes the opposite end interval. This proves the claim without any monotonicity assumption on a.

### Upper clipping

Set T=10000 and a_u=min(a_l,T). Its mass is <=A_l<10. The log integral lost is <=integral_(a_l>T) a_l/T<1/1000 by log t<=t, so integral log a_u>=149/1000. The central claim applies to both a_l and a_u. Put Delta(x)=a_l(x)-a_u(x)>=0. Everywhere

    a_l(x)a_l(y)-a_u(x)a_u(y)
       = Delta(x)a_l(y)+a_u(x)Delta(y)
       >= c[Delta(x)+Delta(y)].

By (1), the penalty decrease from a_l to a_u is at least half the integral of this difference over |x+y|<=1/50. For each x in I, the allowed y interval has length at least 1/50, hence mu-mass at least 1/100. Thus the penalty decrease is >=c/100 integral Delta = (1/2000) integral Delta. On the changed set a_u=T, the log-integral loss is <=(2/T) integral Delta=(1/5000) integral Delta, by log(1+t)<=t. Hence F(a_u)>=F(a_l). Both clippings preserve continuity and evenness.

The earlier explicit dual lower bound C_*>=1-log2>3/10 (or the certified 0.35251 lower bound) guarantees that a maximizing sequence can be chosen with F>=3/10. Clipping therefore allows the same supremum while imposing c<=a<=T.

## 3. Attainment in a bounded weakly compact class

Let U be the set of even functions u in the Hilbert space L^2(mu) satisfying log c<=u<=log T almost everywhere. It is closed, convex and bounded, hence weakly compact. For u in U set a=exp u and use the same dual objective G(u)=F(exp u). This is concave on U by the Holder/log-sum-exp argument from the strong-duality manuscript, valid for bounded measurable potentials.

It is norm-continuous on U: if u_j->u in L^2, exp is Lipschitz on [log c,log T], so a_j->a in L^2. Extending by zero, Cauchy-Schwarz applied to each translated convolution gives uniformly in z

    |d_(a_j)(z)-d_a(z)| <= ||a_j-a||_2 (||a_j||_2+||a||_2).

Since L is 1-Lipschitz, the penalty converges and the log integral is linear in u. The hypograph {(u,t):u in U,t<=G(u)} is therefore norm-closed and convex in L^2 x R, hence weakly closed by Hahn-Banach separation. Thus G is weakly upper semicontinuous on weakly compact U and attains its maximum there. The clipped continuous maximizing sequence gives supremum at least C_*, and weak duality, valid for bounded measurable potentials, bounds it above by C_*. Denote a=exp u for an attaining even measurable u. This proves bounded measurable dual attainment.

## 4. Equality conditions and continuity upgrade

A primal minimizer W exists by the variational theorem. Let m be its sum density and d=d_a. Since a is bounded above and away from zero, d is continuous (translation continuity in L^2 and Cauchy-Schwarz) and comparable to line length ell(z)=1-|z|/2:

    c^2 ell(z) <= d(z) <= T^2 ell(z).

The conditional entropy decomposition is integrable: on a positive-mass line the conditional density p_z=W(x,z-x)/m(z) is normalized relative to mu restricted to that line. Its entropy relative to the unnormalized line measure is >=-log ell(z)>=0 by Jensen. Finite D(W mu^2||m(x+y)mu^2) therefore implies integral m(-log ell)dnu<infinity; the comparison above implies integral m|log d|dnu<infinity. All subsequent subtractions are legitimate.

The exact primal-dual gap splits into two nonnegative integrals:

    E(W)-F(a)
       = integral m(z) D(p_z || a(x)a(z-x)/d(z)) dnu
         + integral [phi(m(z))-m(z) log d(z)+L(d(z))] dnu.

Here the first conditional reference is a probability on the line, and zero-mass lines contribute zero to its integral. The identity follows by expanding logs, using both uniform coordinate marginals, and integrating along sum lines. The second integrand is nonnegative by the definition of L as conjugate of phi. Since E(W)=F(a)=C_*, both vanish almost everywhere. Equality in relative entropy forces p_z to be the displayed product density on every positive-mass line a.e. Equality in the scalar conjugate forces exactly the threshold conditions in the theorem: consecutive slopes of phi are log(k+1), so the maximizer is floor(d) at noninteger d>0, and the entire interval [k-1,k] at integer d=k>=1. At d<1 it is zero.

Write k(z)=m(z)/d(z) on d>0, zero otherwise. The threshold conditions give 0<=k<=1 and k>=1/2 wherever d>1 (including integer d>=2). The attaining a has integral a<10 and integral log a>=3/20, by the same F>=3/10 estimate, so the central bound in section 2 gives d>1 on |z|<=1/50. The row marginal identity is

    1=a(x) K(x),  K(x)=integral a(y) k(x+y) mu(dy)

almost everywhere. Extend k by zero outside J. Both a and k are bounded and compactly supported, hence in L^2; their convolution with one reflection is continuous by translation continuity in L^2. For every x in I, the y interval with |x+y|<=1/50 has mu-mass >=1/100, and a>=c and k>=1/2 there a.e., so K(x)>=c/200>0. Consequently a_tilde(x)=1/K(x) is a continuous positive representative of a on I. It is even because it agrees almost everywhere with the even a and both reflected representatives are continuous; bounds c<=a_tilde<=T also follow by continuity. Changing on a null set does not alter d or the objective. This proves continuous dual attainment and the everywhere row equation for the chosen representative. The same product and threshold identities hold for every primal optimizer by the zero-gap argument with this one dual.

In particular W<=T^2 because k<=1; m<=d<=T^2, and m is supported on the closed set {d>=1}, away from z=+/-2 since d is continuous and vanishes at those endpoints. Every primal optimizer is therefore bounded with support separated from the extreme-sum corners. Conversely the stated threshold and both marginal equations make the two gap terms zero and certify simultaneous primal/dual optimality by weak duality.

## 5. Remaining optimizer-shape question

The numerical near-optimum suggests d crosses 2 and 1 exactly once on the positive half-line, producing m=2 on a central band and m=1 until the outer threshold. The preceding strict feasibility result for such profiles removes one obstruction. This theorem gives an exact continuous potential and integral equation without assuming that shape. It does NOT prove strict monotonicity of d, exclusion of integer plateaus, uniqueness of the global optimizer, or the precise threshold. Those are now explicit mathematical targets. The proved variational asymptotic, certified interval 0.35251<C_*<0.35282, and central gap >0.0045 are unchanged; no verified-count or historical-priority decision is made here.
