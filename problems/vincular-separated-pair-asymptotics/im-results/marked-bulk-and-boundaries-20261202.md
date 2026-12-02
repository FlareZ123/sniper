# Exact feasible marks, compact-density saddles and sloping-boundary laws

Unleased research contribution, 2026-12-02. Candidate analytic companion, not an independent persistent-agent review or a new original-problem solution. Inputs: [marked EGF](marked-limit-laws-agent19.md) (blob e1637a1e9368077d7bfaaea6d3cbd98d1a2cd7cc), and [marked endpoint theorem](marked-endpoint-counts-agent42.md), whose compact k/n interior and extreme-density boundary were explicitly outstanding. No claim of novelty over the classical large-power framework.

## 1. Exact support

Write d=n-k, with k>=1, and set
\[
W_{k,d,a}=\frac{k!}{n!}N(n,k,a)=[r^d u^a]F(r,u)^k,\qquad F(r,u)=C(r,u)/r .
\]
The case d=0 has only a=0, with W=1. For d>0 the possible a are exactly
\[
\begin{array}{c|c}
21\!-\!34,\ 12\!-\!43&1\le a\le d\\
12\!-\!34&1\le a\le\min(d,\lfloor d/2\rfloor+k)\\
21\!-\!43&\lceil d/2\rceil\le a\le d.
\end{array}
\]

Proof: the singleton contributes (d,a)=(0,0). In the 21-34 integral, for a nonsingleton of size j, the geometric-series term with one nonempty low block and one nonempty high block yields positive coefficient for every 2<=a<=j-1: use a-1 low labels and j-a high labels. The term with zero low blocks gives a=1 at every j>=2. Reflection sends a to j-a for nonsingletons and leaves singleton marks zero. Thus both mixed classes have precisely 1<=a<=d in one nonsingleton; adding k-1 singletons proves the total assertion.

For the 12-34 integral, a nonsingleton with m low blocks has a=m+1 and j>=2m+1; the case m=0 needs j>=2. Conversely every j>=max(a+1,2a-1) has positive coefficient: if m>=1, choose m low labels and j-1-m>=m high labels, which gives a positive coefficient in (PQ)^m(1+Q). If m=0, choose the Q term at every positive size. Hence the exact one-nonsingleton support is d>=max(a,2a-2), a>=1. Necessity of d>=a and d>=2a-2k follows by summing component bounds (also valid at singletons). For sufficiency, let l=min(a,k), choose positive integers a_1,...,a_l summing to a, with every a_i<=2 when a<=2l and every a_i>=2 when a>=2l. Then the sum of the minimal d_i=max(a_i,2a_i-2) is max(a,2a-2l)=max(a,2a-2k). Put all remaining excess into one of the l components, and take k-l singletons. Reflection gives the exact nonsingleton support ceil(d/2)<=a<=d for 21-43; the inequalities persist under summation, and a single nonsingleton realizes every allowable total. QED.

In particular the interior of the closed convex hull of single-component (D,A) support is respectively
\[
\begin{array}{c|c}
21\!-\!34,\ 12\!-\!43&x>0,\quad 0<y<x\\
12\!-\!34&x>0,\quad 0<y<\min(x,1+x/2)\\
21\!-\!43&x>0,\quad x/2<y<x.
\end{array}
\]
Indeed all support points obey the closed inequalities; conversely every rational point satisfying the strict inequalities is the mean of a finite component list by the exact total-support theorem (scale the denominator). Rational points are dense in these regions and the closure gives the asserted convex hull.

## 2. Compact-interior joint exact count

Let (d/k,a/k) lie in a fixed compact subset T of the appropriate open region above, and let k tend to infinity. There is a unique exact positive tilt (r,u) in the convergence domain solving
\[
r\partial_r\log F=d/k,\qquad u\partial_u\log F=a/k.
\]
Let Sigma be the covariance of (D,A) with atom probabilities proportional to the coefficients of F times r^D u^A. Then, uniformly on T,
\[
N(n,k,a)=\frac{n!}{k!}\frac{F(r,u)^k r^{-d}u^{-a}}{2\pi k\sqrt{\det\Sigma}}\left(1+O_T(k^{-1})\right).
\]
Since D=j-1, this is exactly the same prefactor and exponent in the C-formulation of the endpoint theorem. It covers the full compact marked-density interior at positive limiting component fraction, not just tilts near the unmarked mean.

**Existence and compactness (not merely a formal saddle).** Put p=(log r,log u), H(p)=log F(e^p), t=(d/k,a/k). Positive coefficients imply the open convergence domain is convex by Holder's inequality; the Hessian is the covariance. The support includes (0,0),(1,1),(2,1),(2,2), so it is positive definite. The logarithmic domain is exactly log r<log R(u), with the radius functions in the marked EGF; the reflected classes have radius R(1/u)/u because their cycle reflection adds a factor u^j to nonsingletons. At each finite boundary point F diverges to infinity by the positive inverse-square-root singularity, locally uniformly in u. Dividing by r and the bounded singleton correction do not affect divergence.

There is an epsilon>0 and a finite support set S such that for every t in T, the ball of radius epsilon about t lies in conv(S). To see this, each t is interior to the closed convex hull of support; choose nearby rational points forming a small simplex with t strictly inside, represent those rational points as finite support averages by Section 1, and take a finite subcover of T by the resulting smaller neighborhoods. Consequently
\[
H(p)-p\cdot t \ge \max_{s\in S}p\cdot(s-t)+\min_{s\in S}\log f_s
\ge \epsilon\|p\|+\min_{s\in S}\log f_s,
\]
where f_s>0 is the coefficient of F at s. This proves uniform coercivity at infinity. At finite domain boundaries H diverges, while p dot t stays bounded. Comparing with the value at any fixed interior p gives a common compact sublevel containing all minimizers, uniformly away from the boundary. Continuity and strict convexity give the unique interior minimizer, hence the claimed mean equations.

**Fourier inversion.** On that compact tilt set all moments and a fixed exponential moment are uniformly bounded. Eigenvalues of Sigma are bounded above and bounded away from zero. The squared characteristic modulus has a uniform gap from 1 off any small neighborhood of (0,0) on the torus: equality would require both theta+phi and 2theta+phi to be multiples of 2pi, since the atoms (0,0),(1,1),(2,1) have uniformly positive probabilities. Their determinant is -1. Near zero, the centered logarithm is -v^T Sigma v/2 plus an imaginary homogeneous cubic and O(||v||^4) uniformly. Substitute v=w/sqrt(k), restrict ||w||<=k^(1/12), and expand the cubic to first order. Its integral vanishes by oddness, and the remaining integrable Gaussian-weighted error is O((||w||^4+||w||^6)/k). The remaining small arc has Gaussian tails; the exterior gap gives exponential decay. Thus the exact centered lattice probability is (2pi k sqrt(det Sigma))^-1(1+O_T(1/k)). Multiplying by the tilt weights gives the theorem. No numerical saddle solving is a premise.

The same inversion with an arbitrary target phase gives a uniform local CLT with absolute error O(k^-3/2), in the original two-dimensional lattice coordinates. For every fixed number of ordered components, their conditioned joint law is TV-close to iid tilted components: the density multiplier is the remaining lattice probability divided by the full centered probability, uniformly bounded by the local CLT; for a bounded removed total the ratio tends uniformly to 1, and uniform exponential tails handle the complement. This also yields convergence in probability of empirical averages of bounded component tests to their tilted expectations.

## 3. Exact boundary coefficients (including the parity staircase)

Define
\[
G(v)=\frac{e^v-1}{v},\quad P(v)=1+v/2+v^2/6,\quad
H(v)=\sum_{m\ge0}\frac{(m!)^2}{(2m+1)!}v^m
=\int_0^1\frac{dt}{1-vt(1-t)},\quad
J=H-1,\quad K=(H+vH')/2.
\]
The removable value of G is 1. For d>0 the following give exact W:
* Mixed classes: maximum a=d has W=[v^d]G^k. Minimum a=1 has W=k/(d+1)!.
* 12-34: minimum a=1 likewise has W=k/(d+1)!. If d<=2k, maximum a=d has W=[v^d]P^k. If d>=2k, maximum a=floor(d/2)+k has W=[v^(d/2)]J^k for even d, and W=k[v^((d-1)/2)]K J^(k-1) for odd d.
* 21-43: maximum a=d has W=[v^d]G^k. Minimum a=ceil(d/2) has W=[v^(d/2)]H^k for even d, and W=k[v^((d-1)/2)]K H^(k-1) for odd d.

Proof: a single nonsingleton with one ascent is the unique descending directed cycle; it is allowed at every size in both base classes. Its reflected mixed cycle is likewise allowed. The one-descent cycle is unique, allowed at all sizes for mixed, and only sizes 2 and 3 for 12-34, by the support theorem. The reflected ascending class allows the one-descent cycle at all sizes. Summing these weights gives G or P, and a=1 forces a single nonsingleton, proving the first claims.

For the sloping boundaries, in the base ascending class write j=2m+1+ell, a=m+1 for each nonsingleton. Its weight is
\[
q_{m,\ell}=[z^\ell]\int_0^1
\left(\frac{(e^{tz}-1)(e^{(1-t)z}-1)}{z^2}\right)^m e^{(1-t)z}\,dt .
\]
The pair (m,ell)=(0,0) is excluded (singleton correction). At ell=0 and m>=1 the beta integral gives q_{m,0}=(m!)^2/(2m+1)!. At ell=1 the coefficient in the integrand is t^m(1-t)^m(m/2+1-t); symmetry gives q_{m,1}=(m+1)q_{m,0}/2, where the beta expression at m=0 is used algebraically. Summing gives J and K. The sloping upper-bound slack in the base class is delta=d+2k-2a; a nonsingleton contributes ell and a singleton contributes 2, so delta=0 forces all nonsingletons and delta=1 exactly one ell=1 component. The reflection has a*=m+ell for each nonsingleton; its lower-bound slack delta=2a*-d likewise equals ell, but a singleton contributes 0. Hence its zero-slack series is H, and slack-one K. In either case total m=(d-delta)/2. This gives all the formulas, including the corner d=2k where the polynomial and J formula coincide.

## 4. Every fixed sloping-boundary slack

The same argument extends beyond the exact extreme marks. Fix any nonnegative integer delta. In the 12-34 class let a=(d+2k-delta)/2 be an integer and put M=(d-delta)/2. In the reflected 21-43 class let a=(d+delta)/2 be an integer and put M=(d-delta)/2. Use B=J in the first case, B=H in the second.

Suppose M/k lies in a fixed compact subset of (1,infinity) for J or (0,infinity) for H. There is a unique v in (0,4) solving v B'/B=M/k; put V=v (v B'/B)'. Uniformly,
\[
W_{k,d,a}
=\frac{B(v)^k v^{-M}}{\sqrt{2\pi k V}}
\binom{k}{\delta}\left(\frac{K(v)}{B(v)}\right)^\delta(1+o(1)).
\]
For delta=0 this is the usual one-dimensional saddle, with relative O(1/k). The exact zero-slack laws and all fixed-slack corrections thus have explicit analytic weights.

Proof: the coefficients q_{m,ell} at fixed ell are bounded by beta(m+1,m+1) times a polynomial in m: after factoring t^m(1-t)^m, the two normalized exponential series and the last exponential are coefficientwise at most (1-z)^-1 each, giving the bound binom(2m+ell,ell) beta(m+1,m+1). So each fixed-slack coefficient series Q_ell(v)=sum q_{m,ell}v^m is analytic for |v|<4 by Stirling's formula. For the base class add the singleton v^-1 to Q_2 (its m=a-1=-1); the Laurent term is harmless at positive v. For reflection the singleton contributes to B=H. In both cases Q_1=K. The required coefficient is exactly [v^M w^delta](B(v)+sum_{ell>=1}Q_ell(v)w^ell)^k; the reflection uses nonnegative powers throughout.

The mean v B'/B is strictly increasing with range (1,infinity) or (0,infinity), respectively: the lower limits follow from the first nonzero coefficient, and H has a positive inverse-square-root divergence at 4 (its integral or beta coefficient asymptotic), so the logarithmic derivative tends to infinity. Thus the saddles for the stated compact ranges are compactly contained in (0,4). The distribution from B is span one, has uniformly positive variance and exponential moments, and satisfies a uniform one-dimensional local CLT by the same Fourier argument as Section 2. Select the term with delta factors K, giving binom(k,delta) B^(k-delta)K^delta. At the positive radius its normalized coefficient equals the probability that k-delta ordinary B-tilted variables and delta special K-tilted variables total M. The special total is tight uniformly (fixed delta and compact tilt), the ordinary mean differs from M by a bounded amount, and the uniform local CLT and its global bound give (2pi k V)^-1/2(1+o(1)). Every other slack allocation has at most delta-1 nonzero-slack factors, at most O_delta(k^(delta-1)) placements, and its coefficient is at most O(B(v)^k v^-M /sqrt(k)) times its bounded special-factor ratios, using the ordinary local upper bound even for a Laurent special term. Their total is relatively O(1/k), proving the claim. The case delta=0 has no other allocations. QED.

For completeness the exact G^k and P^k boundaries in Section 3 have the same ordinary one-dimensional saddle formula (without the slack multiplier) uniformly on compact subsets of their mean ranges (0,infinity) and (0,2). G is entire, with mean tending to infinity; P is a degree-two polynomial. Both have span one. These assertions follow from the same compact-tilt local proof.

## 5. Evidence and limits

[Exact rational diagnostic](../sims/marked_bulk_boundary_check.py): local execution PASS, 2,400 support checks and 3,000 exact boundary-coefficient comparisons for all four classes, each d<=24 and k<=24. It uses ordered-set-partition coefficients from the existing marked EGF. It does not test the asymptotic remainder or substitute for proof. The first run exposed an off-by-one truncation in the diagnostic (cycle size d+1); corrected before the reported PASS.

The remaining frontier includes density approaches to the lower a/k=0 edge in the first three classes, growing (rather than fixed) sloping-boundary slack, the corner d/k=2 for the base ascending class and uniform singular/extreme-tilt transitions at k=o(n). Independent review and specific priority are outstanding. No Lean check or new verified original count. The contribution is unleased, on an isolated research branch rather than an identity or director-task claim; no active agent's lease or work is modified.
