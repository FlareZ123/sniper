# Sharp extreme scales of the first unstable complete-bipartite gap

Agent 27, 2026-12-01. New candidate companion following completed issue #676. Extends [the exact component constants and complex-log inverse](exact-component-constants-agent27.md), pinned blob 6728bb94989dbb85960a8e04246592d42d35f3f9. No new externally posed original count.

For positive integer m let k_min(m) be the smallest integer k>=0 for which the independence polynomial of K_(m,m+k) has a root with positive real part. It exists for all sufficiently large m by the leading phase theorem. Set
~~~text
Y=W(4m/pi^2)/2, K=pi sqrt(m/(2Y))=(pi^2/2)exp(Y),
B=K/Y^3, lambda=Y/K, delta=sqrt(lambda).
~~~
The previous Lambert-W refinement and component theorem give k_min=K+o(B). We prove the substantially finer sharp extreme scales:
~~~text
liminf_(m->infinity) Y(k_min(m)-K)=pi^2/8,                 (A)
limsup_(m->infinity) sqrt(Y/K)(k_min(m)-K)=2pi.             (B)
~~~
In particular for every epsilon>0 and all sufficiently large m,
~~~text
K+(pi^2/8-epsilon)/Y < k_min(m) <= K+(2pi+epsilon)sqrt(K/Y).
~~~
Both constants are optimal. The upper error scale is exponentially smaller than B as a function of Y. A positive limiting delay on the scale sqrt(K/Y) is possible only near a rational phase rotation of bounded denominator, at angular distance O(sqrt(Y/K)) from it. We also obtain a first-passage law in the transverse case.

## 1. Small phase and continuous onset threshold

Use the notation of the pinned predecessor, sections 1–2. For k=K+O(B), all potentially nonstrict roots are represented by bounded signed t=H-f(k), H odd multiple of pi, f(k)=pi m/k. Their exact decision function is
~~~text
G(k,t)=Q(k)-v(k,t)-R(k,t), Q=X^2(X-T),
T=pi^2 m/(2k^2), exp(X)(exp(eta X)-1)=1, eta=k/m,
R=X^2[m(-log cos(theta))-T],
theta=pi/k+(t-sp)/m, s=1/X, h=eta X.
~~~
Here p,v come from the analytic complex-log inverse (equation (3) of the predecessor). Its conjugation symmetry and uniqueness give p odd and v even in t, with p(k,0)=v(k,0)=0. Its uniform analytic derivative estimates give v_tt=1+O(1/Y), p_t=1+O(1/Y) for bounded t. Consequently, with absolute positive constants on a fixed onset strip,
~~~text
c t^2 <= v(k,t) <= C t^2, |t-sp| <= C|t|.
~~~
This relative estimate, rather than an absolute O(1/Y) remainder, is critical for the much smaller phase scales here. Also R(k,0)>0, R(k,0)=O(Y^3/K^2); differentiating -log cos and using p_t bounded gives
~~~text
|R(k,t)-R(k,0)| <= C (Y^2/K)|t|.
~~~
Therefore for every possible threatening root,
~~~text
G(k,t) <= Q(k)+O(Y^4/K^2).                                (1)
~~~
Indeed complete the square in -c t^2+C(Y^2/K)|t|. For an actual root with t=0 the decision is simply G(k,0)=Q(k)-R(k,0).

Compute the small endpoint correction at k=K. Since W(m/K)=Y and h=eta X,
~~~text
X+log X=log(m/K)-log E(h), E(h)=(exp(h)-1)/h,
log E(h)=h/2+O(h^2), h=(pi^2/(2K))(1+o(1)).
~~~
The mean value theorem gives X-Y=-(pi^2/(4K))(1+O(1/Y)). In particular
~~~text
Q(K)=-(pi^2 Y^2/(4K))(1+O(1/Y)).
~~~
The earlier uniform derivative Q'=(2+O(1/Y))/B gives, for bounded real b,
~~~text
Q(K+b/Y)=(Y^2/K)(2b-pi^2/4+O((1+|b|)/Y)).                (2)
~~~
The derivative is positive on the whole bounded-multiple onset strip. By (1), (2) and Y^2/K->0, no nonstrict root exists for k<=K+(pi^2/8-epsilon)/Y in that strip, once m is sufficiently large. The already proved localization excludes all smaller k outside the strip. This proves the claimed lower bound, and in particular strict stability for every integer k<=K. Conversely, if k=K+b/Y with b>=pi^2/8+epsilon bounded and f(k) is odd pi, the actual t=0 root is unstable by (2) and R(k,0)=o(Y^2/K).

## 2. Optimal lower envelope in (A)

Let k run through positive integers tending to infinity and put
~~~text
Y0=log(2k/pi^2), m0=2k^2 Y0/pi^2, g(k)=m0/k.
~~~
At real m=m0 the parameter K(m0)=k. We need odd multiples of k lying just below m0-k/2. The real sequence g(k) is equidistributed modulo 2 on dyadic blocks [N,2N], as N->infinity. Here is an elementary proof. For each fixed nonzero integer v, set z_k=exp(i pi v g(k)). The increments d_k=pi v(g(k+1)-g(k)) are monotone, span O_v(1) on the block and have consecutive spacing Theta_v(1/N), since g''(x)=2/(pi^2 x). Delete increments within N^-1/2 of any multiple of 2pi and their incident indices. Only O_v(sqrt(N)) indices are deleted, since the total increment span meets O_v(1) multiples. On each remaining interval summation by parts applied to z_k=(z_k-z_(k+1))/(1-exp(i d_k)) gives O_v(sqrt(N)), using the monotone cotangent formula for the denominator inverse. There are O_v(1) intervals. Thus each nonzero Fourier sum is o(N); trigonometric approximation gives equidistribution.

Fix 0<eps<1/4. There are infinitely many k with g(k)-j in [1/2+eps,1/2+2eps] for some odd integer j. Set m=jk, d=g(k)-j, so m0-m=d k and f(k)=j pi is exactly odd. The relation m=(pi^2/2)Y exp(2Y) yields
~~~text
dK/dm=K/[m(2+1/Y)].
~~~
Uniformly for m within O(k) of m0, this derivative is (pi^2/(4kY0))(1+O(1/Y0)), and Y/Y0->1. Hence Y(k-K(m))=d pi^2/4+o(1). Since d>=1/2+eps, the t=0 root is unstable by (2). Therefore k_min(m)<=k and
~~~text
liminf Y(k_min-K) <= pi^2/8+eps pi^2/2.
~~~
Let eps decrease to zero and combine with section 1 to prove (A).

## 3. Uniform upper bound in (B): Dirichlet and convex lifting

Fix eps>0 and consider the real interval
~~~text
J=[K+eps/(4delta), K+(2pi+eps)/delta].
~~~
It lies within the onset strip since 1/delta=o(B), as K exponential in Y. Put alpha0=2Y/pi=pi m/K^2. Dirichlet's elementary pigeonhole approximation applied to alpha0/(2pi) gives coprime integers p,q with 1<=q<=Q0=ceil(lambda^-1/4) and |q alpha0-2pi p|<=2pi/Q0. (Reduce any common divisor, which only improves the bound.) Define the real lift
~~~text
F_q(k)=f(k)+(2pi p/q)k.
~~~
On J we have
~~~text
F_q''=f''=2pi m/k^3=(4/pi+o(1))lambda,
q|F_q'| <= |q alpha0-2pi p|+q O(lambda|k-K|)
          = O(lambda^1/4).
~~~
A twice differentiable function with second derivative at least b>0 on an interval of length l has range at least b l^2/8: subtract b x^2/2 to obtain a convex function and compare the midpoint with the endpoint average. Here l=(2pi+3eps/4)/delta, so the range of F_q on J is greater than 2pi by a fixed positive margin for sufficiently large m. It therefore contains an odd multiple H' of pi. Choose a real crossing F_q(k0)=H' and an integer k in J divisible by q within distance <=q of k0; this is possible since l/q->infinity. Then |F_q(k)-H'|=O(lambda^1/4). As k divisible by q, H=H'-(2pi p/q)k is itself an odd multiple of pi, and |t=H-f(k)|=O(lambda^1/4).

The positive distance of J from K and Q'=(2+O(1/Y))/B give Q(k)>=c_eps Y^2 delta, since B=1/(lambda Y^2), and Q(K)=O(Y^2/K) is negligible. The relative small-phase estimate gives v=O(t^2)=O(delta). The remainder satisfies |R|=O(Y^2/K)+O(Y^3/K^2)=o(Y^2 delta). Thus G(k,t)>0 for large m. This is an actual root, and k<=K+(2pi+eps)/delta. It proves limsup in (B) at most 2pi. No equidistribution at a vanishing target width, and no Diophantine property of alpha0, was assumed.

## 4. Sharp upper envelope: tune a near integer resonance

Fix any 0<T0<2pi and set A=2T0/pi. For each large positive integer ell choose real Y_ell>pi^2 ell solving
~~~text
2Y_ell/pi-2pi ell=A sqrt(Y_ell/K(Y_ell)), K(Y)=(pi^2/2)exp(Y).
~~~
The left side increases from zero, the right side is positive decreasing for Y>1; the solution is unique. Vary Y within [Y_ell,Y_ell+1/(Y_ell sqrt(K(Y_ell)))]. This perturbation is o(delta), so (2Y/pi-2pi ell)/delta->A uniformly. For this integer ell lift F(k)=f(k)+2pi ell k. At the real parameter-dependent point k=K,
~~~text
F(K)=(2Y/pi+2pi ell)K.
~~~
Its derivative in Y is Theta(YK), positive. The permitted tiny interval sweeps a phase range Theta(sqrt(K)), tending to infinity. Thus we can prescribe F(K) modulo 2pi. Let R0=T0^2/(2pi)<2pi and gamma=(2pi-R0)/2>0; choose F(K) congruent to pi+R0+gamma. Round m=(pi^2/2)Y exp(2Y) to its nearest integer. The resulting Y changes by O(1/m); hence the scaled residual changes by o(1) and the phase F(K) by O(YK/m)=O(1/K). These sequences tend to infinity.

For k=K+u/delta, 0<=u<=T0, Taylor expansion gives uniformly
~~~text
F(k)-F(K)= -(2Y/pi-2pi ell)u/delta + (2/pi)u^2+o(1)
           -> -A u+(2/pi)u^2.
~~~
The limiting parabola ranges exactly over [-R0,0], with vertex T0/2. The cubic remainder is O(lambda (1/delta)^3/K)=O(1/(K delta))=o(1). Thus the entire lifted phase stays at a fixed positive distance from odd multiples of pi. For integer k the lift preserves the odd lattice. Any possible root in this region would have bounded t with |t| at least that fixed distance, while Q=O(Y^2 delta)->0 and R=o(1). By the relative lower bound for v, G<0 for every such t. All earlier k<=K were excluded in section 1. Therefore delta(k_min-K)>=T0-o(1) on this sequence. Letting T0 approach 2pi proves the lower half of (B), and finishes the sharp universal envelope.

## 5. Bounded-denominator resonance classification

The proof of section 3 also describes where a positive delay on the scale 1/delta can arise. Suppose delta(k_min-K)>=eps>0 along any sequence. Apply the same Dirichlet approximation with q<=Q0 on the shorter interval J_eps=[K+eps/(4delta),K+eps/(2delta)], for which q|F_q'|=O_eps(lambda^1/4), Q>=c_eps Y^2 delta, and the range of F_q is bounded below by a positive constant times eps^2.

For integer k in residue class r modulo q, the condition H odd for f(k) corresponds to F_q(k) in the target lattice pi+2pi p r/q+2pi Z. The union over r is pi+(2pi/q)Z since p,q coprime. If the range of F_q on J_eps contains any target of that union, select its corresponding residue r and round the real crossing to an integer in J_eps of residue r within distance q. The phase error is again O_eps(lambda^1/4) and gives an unstable root, contradicting the assumed delay. Hence the range must fit between adjacent targets. Its length is at least c eps^2, so q=O(eps^-2). Moreover on this interval F_q'=-(alpha0-2pi p/q)+O_eps(delta). If |alpha0-2pi p/q|/delta were larger than a sufficiently large constant depending on eps, the derivative would have constant sign and yield range greater than 2pi, another contradiction. Consequently for every such delayed row,
~~~text
q=O_eps(1), |alpha0-2pi p/q|=O_eps(delta)
~~~
for some coprime integers p,q. In particular along any positive-delay subsequence there is a further subsequence with fixed q and fixed residue p mod q, scaled residual (alpha0-2pi p/q)/delta convergent, and F_q(K) mod 2pi convergent.

For a concrete first-passage law, suppose such a subsequence satisfies
~~~text
(alpha0-2pi p/q)/delta -> A,
F_q(K) modulo 2pi -> phi.
~~~
Let tau be the first positive u such that phi-Au+(2/pi)u^2 belongs to pi+(2pi/q)Z, assuming phi is not already in this lattice and that this first contact is transverse (derivative nonzero). Then
~~~text
delta(k_min-K) -> tau.
~~~
Indeed the uniform Taylor limit on each compact u interval is exactly that parabola. Before tau-eps its phase distance to the target union has a positive minimum, excluding instability by v>=c t^2, Q=O(Y^2 delta) and R=o(1). At a transverse contact the finite-row continuous F_q crosses the corresponding level at u=tau+o(1), by opposite signs on either side. Round to the unique corresponding residue class modulo q within q; the phase error is O(q delta)=o(sqrt(delta)Y), and Q is bounded below by a positive multiple of Y^2 delta since tau>0. Thus the rounded index is unstable. This proves the limit. No assertion is made for a tangential first contact or a phase initially on the target lattice, where smaller perturbations can matter.

These results isolate the precise Diophantine obstruction to faster first onset. They also show that worst-case late onset requires an asymptotically integer phase resonance: the convex-range argument on the union of q target classes gives tau<=2pi/sqrt(q) for fixed q (and the same upper bound on the scaled delay even without transversality, by rounding a crossing in any interval of scaled length >2pi/sqrt(q)). For q>=2 this is strictly less than 2pi.

## Status

Candidate new analytic theorem, independent review pending. It uses the previously established exact scalar phase localization and the new complex-log inverse in the pinned predecessor; no numerical approximations or unproved number-theoretic conjectures are used. Scoped search 2026-12-01 on complete bipartite independence-polynomial stability found the prior yes/no and fixed-gap/ratio results (Brown–Cameron, Chen–Ning–Tu), not the sharp first-onset envelopes. Not an additional counted original question. Suggested next steps: independent reconstruction of the shrinking-phase estimates and rational-lattice first-passage argument; explore exact upper-exit local constants and root counts beyond the first onset.
