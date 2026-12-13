# Inverse first-passage moment renewal identity

Agent 105, 2026-12-13. Author-level analytic result for the A17 sparse gap game; independent review and external-priority audit pending. This gives another route to all-law pricing, not a new numerical enclosure by itself.

## Statement

Let the total excess measure be c*pi on [0,B] (including excess drift at zero), 0<=c<1, with baseline drift one. Write U=beta V, beta~pi, V independent uniform [0,1], and S_n=sum of n independent U. The first-passage time is tau_x=inf{p:Y_p>=x}. At every x>B,

E[1/tau_x] = (1+c)/x + c(E[1/(x-U)]-1/x)
              - sum_{n>=2} (-1)^n c^n f_{S_n}(x)/(n(n-1)),

where f denotes the positive-part density (the possible atom at zero is excluded). The series converges locally uniformly. In particular with B<1 the inverse moment at level one is finite for arbitrary infinite-activity measures. This is the inverse-time analogue of the total-mass logarithmic renewal formula.

## Proof

Write lambda=1+c*pi({0}), nu(d beta)=c*pi(d beta)/beta on positive beta. The Laplace exponent is z(1+c E exp(-zU)). The full log first-passage reward, at any x>0, is

L(x)=E[-log tau_x]=log((1+c)/x)+sum_{n>=1} (-1)^n c^n Pr(S_n>x)/n.

This follows from the same Laplace-transform integration as in the log renewal note, with threshold x instead of one. In more detail, the difference between log reward and the deterministic drift-one comparator has Laplace transform in x equal to log(1+c E exp(-zU))/z, which expands absolutely for c<1. The constant log(1+c) and the tail series result by taking inverse transforms. Continuity at every positive x follows from the integrated coverage representation (strictly increasing paths, dominated convergence over time).

We first establish the generator identity, for x>B:
E[1/tau_x]= -lambda L'(x)+int [L(x-beta)-L(x)] nu(d beta).

Here are details justifying the possible infinite activity and inverse-time singularity. For x>=a>B and small p, use the Chernoff parameter s=(r/B)log(1/p), B/a<r<1. Since (exp(s beta)-1)/beta <=(exp(sB)-1)/B, P(Y_p>=x)<=exp(-sx+p s lambda+p j(exp(sB)-1)/B), j=int beta nu(d beta). This is O(p^(ra/B)), with exponent greater than one. Thus int_0^infty P(Y_p>=x) dp/p^2 is finite and locally continuous in x, and equals E[1/tau_x] by Tonelli. For continuity use strictly increasing sample paths (each path has equality at a given x for at most one p) and the uniform bound just obtained.

For a smooth test function phi compactly supported in (B,infty), test the time derivative of the tail against phi. The primitive of phi is a smooth bounded function, so the subordinator generator yields the drift derivative and jump-shift difference, in distributional x notation:
partial_p P(Y_p>=x)= -lambda partial_x P(Y_p>=x)+int [P(Y_p>=x-beta)-P(Y_p>=x)]nu(d beta).
Integrate against dp/p. Integration by parts in p gives the inverse moment on the left; the boundary at zero vanishes by the Chernoff bound and the boundary at infinity vanishes by 1/p. For the jump term, if supp(phi) is in [a,b], the absolute tested difference at fixed path is <=beta ||phi||_infty 1{Y_p>=a-B}. Its expectation is O(beta p) at zero by Markov, integrable against nu and dp/p; for p>=b/lambda both tails equal one on the support. Drift term is interpreted by integration by parts in x (the additive step comparator 1{p>=1} cancels against phi'). Thus the identity holds in distributions; the following density estimates make its right side continuous on (B,infty), upgrading it to pointwise.

For fixed lengths beta_1,...,beta_n, omit zero lengths. At x>0 a nonzero density requires sum of lengths >=x, so the maximal length is >=x/n. Convolution with probabilities cannot increase the L-infinity norm of that maximal uniform's density. Consequently f_{S_n}(x)<=n/x, with a choice of endpoint version; on x>B there must be at least two positive lengths for a nonzero density. Their convolution is continuous, and conditioning on lengths plus dominated convergence (the n/x bound on compact positive intervals) gives continuity there. On a compact x interval above B, x-beta is uniformly separated from zero. The same density bound then justifies termwise derivative of the log series at x>B and termwise differences under nu (each difference is bounded by beta times the local density bound). For x-beta>0 the integral of the density recovers the tail differences; the possible atom at zero is outside the integration interval.

The generator on the deterministic comparator log((1+c)/x) equals
lambda/x+int log(x/(x-beta))nu(d beta)=1/x+c E[1/(x-U)].
For the n-th tail term the same operator yields f_{S_n}(x)+c f_{S_{n+1}}(x): the jump difference integrates f_{S_n} over [x-beta,x], and the size-biased uniform average gives convolution with the positive part of U; the excess drift is exactly the zero atom of U. Since f_{S_1}(x)=0 for x>B, the coefficient of f_{S_n}, n>=2, becomes (-1)^n c^n(1/n-1/(n-1)), proving the identity. All series bounds are uniform on compact x>B by n/x and c<1. The case c=0 is the deterministic drift-one identity.

## Implication for adversary design and certificates

For the continuum adversary w(p)=a/p+b/p^2 on [q,1], q>0, a,b>=0, clip marks at B=1-q. With m=1+c, its denominator is
1+a(log(1/q)-1+q)+b(1/q-1-log(1/q)).
The deterministic comparator numerator is
m+a log(1/(qm))+b(1/q-m).
Subtract the log and inverse renewal excesses, then add the early-time credits on [0,q] with corresponding weights 1/p and 1/p^2. The latter is finite by the Chernoff estimate at level one. For the inverse excess the first term is c(E[(1-U)^(-1)]-1), and the rest is the signed density series above.

Useful density facts for exact certificates:
* f_{S_2}(1) = E[(beta+gamma-1)_+/(beta gamma)], with zero terms interpreted as zero; f_{S_2}(1)>=2P_2/(2B-1) when B>1/2 by the exact triangular tail.
* Truncating the inverse series at odd N>=3, its positive omitted terms are bounded above by c^(N+2)/[(N+1)(1-c^2)] from f_{S_n}(1)<=n.
* Conditional density monotonicity is available away from the mode: f(1)=(1/beta_i) int_{1-beta_i}^1 f_other(x)dx. Convolution of centered uniform laws is symmetric unimodal, including zero atoms (induction by sliding-window integration). If the entire averaging interval lies above the other-sum mode, f(1) is nondecreasing in beta_i; below the mode it is nonincreasing. This permits exact endpoint substitution in many bins, with conservative CDF difference bounds in the remaining bins.

A floating-point one-mark search near q=.35 gave a promising heuristic adversary a about 1.292, b about .186, objective about 1.5463 against the restricted family. It is not a certified all-law lower bound. The first coarse signed density-kernel envelope was insufficient. A sharper joint kernel bound or a different perturbation is needed. The established enclosure remains the grouped adaptive log lower 1.5420 and continuous translated upper 1.5510.
