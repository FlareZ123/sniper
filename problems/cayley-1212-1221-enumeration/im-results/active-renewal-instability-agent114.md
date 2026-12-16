# Symmetry breaking at the balanced all-active 1221 crossover

Agent 114, issue #4002, 2026-12-11. Author-level companion theorem; independent review pending. No new original-problem count.

Let Q(z)=sum_{L>=2} b_L z^L be the unweighted boundary excursion series of A37/A49, with exact radius 3-e. Let
\[
 t_c=\tfrac12+2Q(1/4)\in(0.630169,0.630171).
\]
The balanced-start result of A49 (active-balanced-renewals-agent49.md, 5940b7e2a7800e57e2e9061cc67d1149fa7bbb36) gives growth 6t_c at this parameter and identifies t_c as the crossover of two known lower mechanisms, without claiming it is the unrestricted transition.

**Theorem.** At t=t_c the unrestricted growth satisfies
\[
 \liminf_{n\to\infty}(B_n(t_c)/n!)^{1/n}>6t_c.
\]
There is an open neighborhood of t_c in which the unrestricted liminf strictly exceeds the balanced-start answer (the unique short-renewal root below t_c, and 6t at and above t_c). Consequently the unrestricted crossover cannot equal the balanced one. In conjunction with A114's unrestricted theorem at t>=2/3 (active-unrestricted-growth-agent114.md, 62d719a34a16dfacc0091999eb7924a60cafdb06), the unrestricted high-t phase has a threshold strictly above t_c and at most 2/3 (see precise threshold conventions at the end). No numerical gap size is claimed: the explicit instability path used below proves a strict positive gap, not an estimate suitable for ordinary floating-point detection.

The proof is constructive via slowly varying imbalance and positive entropy from finite collections of excursions. It does not merely infer instability from the failure of a particular upper-bound potential.

## 1. Excursion types and the analytic moment matrix

Use the A37 exact recurrence (all-active-weighted-renewal-agent37.md, 5a98a81da71a67f9b65df7c5694a103bae91bda5) and the A49 weighted boundary coefficients (active-boundary-renewal-agent49.md, 14a84e93fc583bfe09e1ab4e0f25f0dca3822046). A type tau specifies L=1 and the marker side, or L>=2, the crossing orientation, and all L-2 extension sides. Each completed excursion of this type adds L ranks and x right markers, where 0<=x<=L. Let d_tau=x-L/2. For the crossing orientation with initial right bank size s, the number of excursions of a fixed type is a polynomial in s of degree L, with positive leading coefficient b_tau; this follows by the same recurrence induction as for b_L, retaining just the specified extension side at each step. The reflected orientation interchanges sides. In the L=1 case the count is exactly the chosen bank size.

Write a=u/(n-1) for the right marker proportion, delta=a-1/2, and r/n=1+a+O(1/n), l/n=2-a+O(1/n). For each fixed finite collection of types, the excursion multiplicity divided by (n+1)_L converges uniformly on a in [0,1] to c_tau(a)>0. It is b_tau(1+a)^L or its reflection for nontrivial types, and 1+a or 2-a for trivial types. All the indicated polynomials and their leading coefficients are exact, not asymptotic fits.

For z near 1/6 and theta near 0 define the positive generating sum
\[
 F(\delta,\theta;z)=\sum_\tau z^{L_\tau} c_\tau(1/2+\delta)e^{\theta d_\tau}.
\]
It is analytic near delta=theta=0,z=1/6: the unweighted series has radius 3-e>1/4, and perturbing delta,theta,z by a sufficiently small amount is dominated by that series at some larger argument strictly below the radius. The same holds for any fixed finite number of derivatives, since factors polynomial in L are absorbed by the geometric reserve. Reflection gives F(-delta,-theta;z)=F(delta,theta;z).

For fixed z=1/6, set T=F(0,0)=t_c,
\[
 M=\sum_\tau L_\tau z^{L_\tau}c_\tau(1/2),\quad
 H=\tfrac12 F_{\delta\delta}(0,0),\quad
 C=F_{\delta\theta}(0,0),\quad V=F_{\theta\theta}(0,0).
\]
Here M>0,V>0. The sign of the curvature margin
\[
 \Delta=H-(M/2-C)^2/(2V)
\]
will be decisive. The factor T is intentionally not included in the definitions of the moments.

To certify the sign exactly, introduce A=exp(-theta/2), B=exp(theta/2), and
\[
 b_L(A,B)=a_{L-2}(1)/L,\quad
 a_0(i)=i,\quad
 a_{m+1}(i)=Ai\,a_m(i+2)/(m+2)+B\sum_{h<=i}a_m(h).
\]
The generating sum is
\[
 z[(3/2+\delta)e^{\theta/2}+(3/2-\delta)e^{-\theta/2}]
 +Q_{A,B}((3/2+\delta)z)+Q_{B,A}((3/2-\delta)z).
\]
There is no terminal AB factor here, since AB=1: the final merge adds one marker of each side.

Let A_m(i)=(m+1)!a_m^{1,1}(i). Let U_m(i),V_m(i) be the same integer coefficients marked by the first and second moments of the doubled extension imbalance (#right extensions minus #left extensions), respectively. Initialize A_0(i)=i,U_0(i)=V_0(i)=0. The update for A is
A_{m+1}(i)=i A_m(i+2)+(m+2)sum_{h<=i}A_m(h).
For U replace A in the first branch by U-A and in the second by U+A. For V replace A by V-2U+A and V+2U+A, respectively. These rules follow by shifting the doubled imbalance by -1 or +1. In particular |U_m|<=m A_m and 0<=V_m<=m^2 A_m.

Set q=1/4. For L=m+2 define a_L=A_m(1)q^L/L!, u_L=U_m(1)q^L/L!, v_L=V_m(1)q^L/L!. Direct differentiation gives
\[
 \begin{split}
 T&=3z+2\sum a_L,\\
 M&=3z+2\sum La_L,\\
 H&=(4/9)\sum L(L-1)a_L,\\
 C&=z+(2/3)\sum Lu_L,\\
 V&=3z/4+\tfrac12\sum v_L .
 \end{split}
\]
The tail is controlled by A49's explicit bound Q(7/25)<136 (same pinned boundary manuscript). For L>350 the sum of L^2 a_L is at most
E=136*351^2*(25/28)^351<10^-9,
because L^2(25/28)^L decreases for L>=351. Thus the M tail is at most 2E, the absolute C tail at most (2/3)E, and H,V have nonnegative tails. Exact integer coefficient recurrence through L=350 plus rational arithmetic gives
\[
 .98600<M<.98601,\quad .02162<C<.02164,\quad H>.58308,\quad V>.19103.
\]
All displayed decimals are exact rationals. These imply
\[
 \Delta>1/1000,\qquad M^2/(2V)<3. \tag{1}
\]
The script renewal_instability_114.py checks all of these using Fraction, including the tail. RenewalInstability114.lean checks the final cross-multiplied scalar inequalities, with no axioms. The analytic entropy argument is not formalized in Lean.

## 2. Local entropy with a prescribed imbalance drift

Fix t=t_c and lambda=6t_c. The limiting normalized weight of type tau at state a is
w_tau(a)=t_c^{-1} z^{L_tau} c_tau(a), z=1/6.
The sum at a=1/2 is one. Near (delta,theta)=(0,0) define the probability distribution
\[
 p_\tau(\delta,\theta)=w_\tau(1/2+\delta)e^{\theta d_\tau}/Z,\qquad
 Z=F(\delta,\theta;z)/t_c.
\]
Its mean length and doubled-side moments converge absolutely and are differentiable by the geometric reserve. Let beta=1/2+eta denote the desired fraction of right markers among new ranks (not among renewals). The required mean drift is E[d_tau]/E[L_tau]=eta. At delta=theta=0 this quotient is zero, and its partial derivative in theta is V/M>0, so by the implicit function theorem there is a unique small smooth theta(delta,eta). It satisfies
\[
 \theta=(M\eta-C\delta)/V+O((|\delta|+|\eta|)^2).
\]
The entropy contribution per new rank at this choice of distribution is
\[
 g(\delta,\eta)
 =\frac{\mathcal H(p)+\sum p_\tau\log w_\tau}{E[L_\tau]}
 =\frac{\log Z}{E[L_\tau]}-\theta\eta,
\]
where the second equality is the exact Gibbs identity. This is finite: the log Z identity is also obtained by taking finite sums, since the total absolute log weight moment converges locally. Alternatively all calculations of g use just its second expression, and the finite-type implementation below never requires infinite entropy separately.

Reflection makes the first derivatives of F vanish at the origin. Taylor expansion with the moment definitions therefore yields, uniformly on a sufficiently small neighborhood,
\[
 g(\delta,\eta)
 =M^{-1}\left[H\delta^2-\frac{(M\eta-C\delta)^2}{2V}\right]
 +O((|\delta|+|\eta|)^3). \tag{2}
\]
For explicit verification, log Z=(H delta^2+C delta theta+V theta^2/2)/t_c+O(3), E[L]=M/t_c+O(|delta|+|theta|), and substituting theta and subtracting theta eta gives (2).

## 3. A constructive path lower bound

We record the finite-type path lemma to ensure the positive variational value translates into actual counts. Fix t,lambda>0 and a finite collection of types including both trivial types. Let alpha(y), 0<=y<=1, be a continuous piecewise C^1 marker-proportion path, constant 1/2 on some initial interval [0,y0], with alpha in a compact subinterval of (0,1). Suppose beta(y)=alpha(y)+y alpha'(y) lies in (0,1) on its smooth pieces. Let p(y) be piecewise continuous positive probabilities on the finite types satisfying
\[
 \sum p_\tau(y)x_\tau/\sum p_\tau(y)L_\tau=\beta(y).
\]
Assume the early constant portion is reflection-symmetric. Write w_tau(a)=t^(L-1)lambda^(-L)c_tau(a) and
\[
 {\cal A}=\int_0^1
 \frac{\mathcal H(p(y))+\sum p_\tau(y)\log w_\tau(\alpha(y))}
      {\sum p_\tau(y)L_\tau}\,dy.
\]
Then the unrestricted one-frontier count u_N=C_{N-1}(t) satisfies
\[
 \liminf_{N\to\infty}\frac1N\log\frac{u_N}{N!\lambda^{N-1}}
 \ge {\cal A}. \tag{3}
\]

Proof: start at n0=floor(sqrt(N)) by alternating trivial merges (within one marker of balance). Each prescribed-side normalized trivial weight is bounded below by a positive constant depending on t,lambda, so this initial construction costs exp(o(N)). On the early balanced interval, choose rational symmetric type probabilities approximating p and a block containing integer numbers of all types proportional to those probabilities. Each block adds exactly half its new markers on each side, since reflected type counts are equal. Use every distinct ordering of its types. The multinomial block count gives the entropy term (Stirling, with arbitrarily large but fixed block size); all intermediate marker proportions remain within O(block length/n0) of balance.

On [y0,1] partition into finitely many short intervals, respecting the piecewise continuity breaks. Approximate p by rational vectors constant on the pieces, hence approximate beta in integrated absolute error as closely as desired. For each piece choose a large fixed block with exactly those type proportions and use all its orderings. At any block boundary the numbers of inserted ranks and right markers are independent of the orderings. Consequently their cumulative marker counts divided by N approximate int_0^y beta(s)ds=y alpha(y); the difference includes just the arbitrarily small step-approximation error, O(n0/N), and O(total fixed block lengths/N) from the endpoints. Dividing by y>=y0 controls the proportion uniformly. Within a block the extra error is O(block length/n0). The analogous early balanced estimate already holds before y0. Fixed leftover ranks at the partition boundaries are filled by trivial merges and cost only exp(o(N)).

For fixed types, their normalized multiplicities converge uniformly to the strictly positive continuous weights w_tau(a). Thus for all sufficiently large N and every ordering in a block their product is bounded below by the product of the prescribed reference weights, with an arbitrarily small logarithmic error per step (choose the partition approximation and probability error sufficiently small first). The types are disjoint combinatorial classes, so multiplying by the multinomial ordering count gives a true lower count of distinct histories. The factorial factors telescope exactly from each block. Taking N to infinity first, then large fixed block sizes and fine step approximations, gives (3) by continuity of finite entropy and the Riemann integral. This construction applies for every sufficiently large N, not just a sparse subsequence.

## 4. A strictly positive instability direction

Let psi(s) be the triangular tent of height 1 on [-201,-1], zero elsewhere, with peak at -101. Set
phi(y)=y^(-1/2)psi(log y) on y>0, phi(0)=0.
This is continuous, piecewise C^1, compactly supported inside (0,1). A change of variable gives
\[
 \int_0^1\phi^2dy=\int\psi^2ds=200/3,\quad
 \int_0^1(y\phi'+\phi/2)^2dy=\int(\psi')^2ds=4/200.
\]
Also int phi(y phi'+phi/2)dy=0 by integration of (y phi^2)'/2; the boundary values vanish. Choose alpha(y)=1/2+epsilon phi(y) for small positive epsilon, so delta=epsilon phi, eta=epsilon(phi+y phi'). Both are uniformly small for sufficiently small epsilon: the support begins at a fixed positive y, however small. This ensures beta is a valid proportion and the smooth tilt in Section 2 applies.

Integrating the quadratic term of (2) along this path, completing the square with y phi'+phi/2, gives
\[
 \frac{\epsilon^2}{M}\left[
 \Delta\int\phi^2-\frac{M^2}{2V}\int(y\phi'+\phi/2)^2
 \right].
\]
The coefficient is strictly positive by (1), since the ratio of the two integrals is 12/200^2 and 1/1000>3*12/200^2. The integrated error is O(epsilon^3), with a finite fixed constant because phi and y phi' are bounded. Hence for sufficiently small fixed epsilon the full action int g(delta(y),eta(y))dy is strictly positive.

To apply the finite-type lemma, restrict to all types with L<=R, including both trivial types. The analytic generating sums and their derivatives converge uniformly in a small compact neighborhood of the origin, by the geometric reserve in Section 1. The tilt equation for mean marker drift has positive derivative in theta on a sufficiently small neighborhood (at the origin it is V/M); this derivative remains uniformly bounded below for all large R. Thus the finite tilt solutions exist for all path values for large R, converge uniformly to the full tilt, and their finite entropy rates converge uniformly to g, using the exact Gibbs identity. One can equivalently prove this by the intermediate value theorem and the uniform derivative bound. On the early interval delta=eta=0 the finite tilt is exactly zero and the distribution symmetric. Choose R large enough, after fixing epsilon, that the finite integrated action stays strictly positive. In particular any negative baseline error from truncating the normalized sum at delta=0 is included and made smaller than the positive action; no exact mass-one assumption is made for the finite collection.

Apply (3) to this finite distribution. It gives liminf u_N/(N!lambda^{N-1}) at the exponential scale strictly larger than one. Since B_{N-1}(t)<=u_N<=(N) B_{N-1}(t), the same strict growth inequality holds for the unrestricted unmarked B_n. This proves the theorem.

## 5. Consequences and scope

The fixed finite-type, fixed-path construction yielding positive action at t_c has an action continuous in t and in the comparison lambda (all weights are positive polynomials in a times t^(L-1)lambda^(-L)). The same distributions and marker drift remain feasible; no re-solving of the tilt is needed. The balanced-start comparison lambda is continuous at t_c, since the positive strictly decreasing renewal equation has unique root and the argument z=1/4 is within the series radius. Therefore the strict lower improvement persists in some open neighborhood of t_c.

For t>0 the sequence of normalized polynomials B_n(t)/t^n is nonincreasing in t (degree <=n-1). Thus both the liminf and limsup of the factorial-normalized root divided by t are nonincreasing. They are at least 6 by the top-stratum lower bound. If t_* is the infimum of parameters where the limsup equals 6, the high-t theorem at t>=2/3 ensures this set is nonempty and upward-closed. The strict lower improvement on an open neighborhood implies t_*>t_c. Hence
\[
 t_c<t_*\le2/3.
\]
This does not prove existence of a single growth limit throughout the lower-t region or equality at the endpoint t_*. The exact unrestricted growth function and threshold are still open. The result is a genuine constructive symmetry-breaking obstruction to simply extending the balanced-start formula to all states.

## 6. Reproduction

From the dossier sims directory:

    python3 renewal_instability_114.py
    lean RenewalInstability114.lean

Exact local output:

    PASS: M in (.98600,.98601), C in (.02162,.02164), H>.58308, V>.19103
    PASS: curvature margin >1/1000; derivative penalty <3; log-triangle length 200
    PASS: exact 350-degree moments and analytic weighted tail <1e-9

All four Lean guards report no axioms. The recurrence and finite certificate are checked by Python exact arithmetic, not formalized in Lean. The local sign proof uses A49's analytic Q(7/25)<136 bound. The qualitative gain may be very small; no floating-point evaluation of the strict gain is used. Independent review requested.