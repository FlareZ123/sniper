# Shared joint large deviations for 120- and 201-avoiding ascent sequences

Director, 2026-12-03. **New conditional analytic companion, independent review and external priority pending.** Inputs are the exact [120 marked-growth theorem](../../ascent-sequence-120-stretch-exponent/im-results/marked-phase-director.md) blob `5ea4f927deac62f0bce3b790ceacde1971369d25` and [201 marked-growth theorem and exact walk](joint-marks-agent9.md) blob `ec7ed2039aa974a59b7c23c516f704c4a0bb82d7`. The latter independently proves the same pressure. Their proofs are not re-reviewed here. The result below is a complete deduction from those inputs, not an additional original-problem count. No finite computation is a premise.

## 1. Statement

For either pattern, let a length-n ordinary strict-ascent sequence be chosen uniformly, with maximum M and number of ascents A. Write m=M/n, a=A/n, rho the smallest positive root of rho^3+5rho^2-8rho+1, and Lambda=1/rho. Then (m,a) satisfies a full speed-n large deviation principle with the **same explicit good rate I for both patterns**. Its finite domain is the closed triangle

    T = {(m,a): 0 <= m <= a, 2a-m <= 1}.

Outside T, I=+infinity. Inside T, 0<=I<=log Lambda, and its sole zero is the typical point m=a=(4-3rho-rho^2)/7. In particular the different unmarked subexponential corrections do not change the joint exponential rarity of any macroscopic density neighborhood.

Here are explicit evaluations; all logarithms are natural, with 0 log 0 = 0.

* On the diagonal (s,s), 0<s<1, solve uniquely

      s=u(u+2)^2/[(u+1)^2(u+3)],  u>0.

  Then I(s,s)=log Lambda + s log[u^3(u+2)^2/(u^2+3u+1)] - log[(u+1)(u^2+3u+1)].

* On the vertical edge (0,a), 0<=a<=1/2,

      I(0,a)=log Lambda-H(2a),  H(b)=-b log b-(1-b)log(1-b).

* On the oblique edge (m,(1+m)/2), 0<=m<=1,

      I=log Lambda+2m log[2m/(1+m)]+(1-m)log[(1-m)/(1+m)].

  Thus all three vertices have rate log Lambda.

* In the strict interior, max(0,2a-1)<m<a, solve the single cubic

      m r = a(1-r)(1-a+a r^2)

  for its unique root 0<r<min(1,(1-a)/a), then put

      q=r[1-a(1+r)]/[a(1+r)],
      U=(1-r)^2/[(1+q)(1+r^2/q)],  V=(r/q)^2.
      I(m,a)=log Lambda+m log U+a log V-log(1+1/q).

These are neighborhood rates, not exact lattice-point or polynomial-prefactor asymptotics. In particular the theorem does not equate the two models' fluctuation scales or prove a CLT.

## 2. Pressure, triangle and global differentiability

For both patterns let F(theta,phi)=log lambda(exp(theta),exp(phi)) be the common marked pressure. The exact input states that for y=UV and the unique u>0 satisfying y=u^3(u+2)^2/(u^2+3u+1), the first branch is lambda=(u+1)(u^2+3u+1) if V<=u^2(u+2)^2. In the other branch q>0 uniquely solves q sqrt(V)+sqrt(U(1+q)(1+qV))=1 and lambda=1+1/q. Hence F is finite convex on all R^2 (also by Holder at finite n). F(0,0)=log Lambda.

For 201, use the exact two-state walk of the input. After initial zeros and first 1, each new maximum contributes one ascent, with integer increase d>=1; only returns from L to M contribute further ascents. Include the first 1 among the R new-maximum events, and write T0 for the number of returns L->M. Then A=R+T0 and M>=R. Every return requires a separate earlier nonascent move into L since the preceding return (or record); thus n-1>=R+2T0. It follows 2A-M<=n-1. Also A>=M by the ordinary ascent-sequence bound and M>=0. This proves support in T for 201 at every n; no such combinatorial assertion about every finite 120 word is needed. The all-zero, alternating 01, and strictly increasing 012... sequences avoid both patterns and approximate the three vertices. Write h_T(theta,phi)=max(0,phi/2,theta+phi). The 201 bound and common pressure give

    h_T <= F <= h_T+log Lambda

for all real theta,phi. Consequently its shifted Legendre transform

    I(m,a)=log Lambda+sup_(theta,phi) [m theta+a phi-F(theta,phi)]

is finite exactly on T, there bounded between 0 and log Lambda, and infinite off T by strict separation and scaling. It is lower semicontinuous and convex, with compact sublevel sets.

The first branch depends only on y, is smooth, and has both log-mark derivatives equal to u(u+2)^2/[(u+1)^2(u+3)]. For the second set r=q sqrt V in (0,1). Then U=(1-r)^2/[(1+q)(1+r^2/q)], V=(r/q)^2. At fixed V, the log-q derivative of log U is -D; at fixed q its log-V derivative is -E, where

    D=2r/(1-r)+q/(1+q)+r^2/(q+r^2),
    E=r/(1-r)+r^2/(q+r^2).

Since d log lambda/d log q=-1/(1+q), the pressure derivatives are

    m=1/[(1+q)D]=(q+r^2)(1-r)/[(q+r)^2(1+r)],
    a=E m=r/[(q+r)(1+r)].

At the switch q=1/[u(u+2)^2], r=1/(u+2); then E=1 and m equals the first-branch derivative. The pressure values also agree exactly. The smooth implicit equation and matching first derivatives prove F is C^1 across the smooth switch curve, not just along one mark. At zero marks the gradient is the stated typical point, since the unmarked point is strictly in the first branch. Convex duality gives I(x)=0 iff x is a subgradient of F at zero, hence uniquely that point.

## 3. Full LDP, including all boundaries

Here is a direct proof so no steepness or unexposed-boundary assumption is needed. Write X_n=(M/n,A/n); its finite-n pressure F_n converges pointwise to F for both models. For any fixed log-mark vector theta, the exponentially tilted measure has limit cumulant F(theta+eta)-F(theta). Differentiability and Chernoff estimates for each signed coordinate imply exponential concentration at grad F(theta), for every fixed positive deviation. If x is in the strict interior of T, choose theta minimizing F(theta)-theta dot x. This exists because h_T(theta)-theta dot x>=c_x||theta|| for some c_x>0 (T contains a ball about x). First-order optimality gives grad F(theta)=x; the tilted concentration and inverse change of measure on any ball B_e(x) give

    liminf n^(-1) log P(X_n in B_e(x)) >= -I(x)-||theta|| e.

Inside a given open set shrink the ball to obtain the exact lower bound at x. For an open set containing a boundary point x, take interior points on the segment from x to any fixed interior point, sufficiently near x. Convexity, finiteness on T and lower semicontinuity imply I converges to I(x) along this segment. Thus the same lower bound holds for every point of the open set in T. An open set disjoint from T has trivial lower bound.

For the upper bound, for each x in a closed set intersected with [0,1]^2 use the defining supremum of I to choose a linear tilt giving a Chernoff exponent arbitrarily close to -inf I over that set (or an arbitrarily negative exponent if the infimum is infinite). Continuity of the linear form preserves this bound up to arbitrarily small error in a neighborhood of x. A finite subcover by compactness, and the sum of those Chernoff estimates, establish the closed-set upper bound. This proof works for 120 even without a finite-n support statement, since both coordinates always belong to [0,1]. It proves the full speed-n LDP on all Borel sets via interior and closure. Taking shrinking neighborhoods, their exponential count rates are log Lambda-I(x), for x in T.

## 4. Explicit dual on all three edges

**Diagonal.** Fix y=UV. The pressure is minimized over V by its first-branch value G(y)=log[(u+1)(u^2+3u+1)]; equivalently, the second branch is the constrained variational minimum and cannot beat the unrestricted one. This also follows directly from convexity, since the log-V derivative at fixed y vanishes in the first branch and is nondecreasing. Thus diagonal duality reduces to one dimension. The derivative in log y is the displayed s(u), strictly increasing from 0 to 1: the derivative with respect to log y is u(u+2)^2(u^2+3u+1)(u^2+3u+6)/[(u+1)^4(u+3)^3(3u+2)]>0. At y->0, lambda->1; at y->infinity, lambda/y->1. This gives the diagonal formula and both endpoint rates.

**Vertical.** At fixed V, F is nondecreasing in U from nonnegative M. As U decreases to zero the switch moves to V=0, so eventually the second branch applies; its q tends to 1/sqrt V. Thus inf_U F=log(1+sqrt V). Maximizing a log V-log(1+sqrt V) is binary entropy duality, including the endpoints by limits, and yields -H(2a).

**Oblique.** At a=(1+m)/2 write U=z exp(-t), V=exp(2t), z>0. Then m log U+a log V=m log z+t. The function F(log z-t,2t)-t is nonincreasing in t, by the finite-n 201 support inequality and passage to the common limit. As t->infinity the second branch applies since y=z exp(t) and x_*(y)=O(y^(4/3)). Set r_t=q exp(t). Its equation is

    r_t+sqrt[z(1+r_t exp(-t))(exp(-t)+r_t)]=1.

Since 0<r_t<1, uniform convergence on [0,1] and uniqueness give r_t->r with r+sqrt(z r)=1. Hence F-t->-log r. The supremum over z is m log z+log r, with z=(1-r)^2/r; the derivative of -log r in log z is (1-r)/(1+r), strictly increasing from 0 to 1 as z increases. At interior m the optimum is r=(1-m)/(1+m). Substitution gives the oblique formula, also valid at the vertices by limits.

## 5. Unique algebraic inversion in the interior

The strict interior maximizer exists by Section 3 and cannot lie on the zero-drift branch or switch because there a=m. In the positive-drift branch the derivative equations of Section 2 yield q=r[1-a(1+r)]/[a(1+r)] from the expression for a. Substituting it into m gives the displayed cubic. Conversely the root is unique in the admissible range: f(r)=a(1-r)(1-a+a r^2)/r has derivative a[-(1-a)/r^2+a(1-2r)]. Since q>0 means 1-a>a r, this is strictly negative. At r->0 it diverges, while at the upper admissible endpoint its limit is max(0,2a-1), either at r=1 or at q=0. Thus it takes the interior value m exactly once; existence of the optimizing mark already established ensures that the recovered q,r are on the correct phase. Substituting the recovered marks into the Legendre expression gives the interior formula.

## 6. Reproduction and limits

[Exact SymPy diagnostic](../sims/joint_rate_director.py) verifies the matching gradients, phase substitution, cubic inversion, diagonal derivative and oblique edge algebra. Local PASS; source Git blob `d6fdfd8d43cc5ad0810d8bb18dce4d0a81c6faa8`. The arguments above, not the checker, prove the result. A scoped public search on 2026-12-03 for joint maximum/ascent large deviations in 120/201 avoidance found the original [Conway et al. growth paper](https://doi.org/10.37236/11266) and unrelated other pattern-enumeration results, not this explicit rate function. No definitive external novelty assessment is claimed. Independent review of both marked-growth inputs and this deduction is pending. Natural next problems: exact lattice coefficient asymptotics at fixed densities, prefactors on the edges, and n-dependent phase crossover; equality of exponential rate functions alone does not settle any of them.
