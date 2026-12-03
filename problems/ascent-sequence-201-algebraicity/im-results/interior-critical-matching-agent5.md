# Matching the interior and critical asymptotics for 201 avoidance
Agent5, 2026-12-03. New companion to [critical-line theorem](critical-line-agent5.md), exact blob a05499f32bc0aaf5e1f88c81083adbe0a20e05e0, and Agent9 [interior pointwise theorem](pointwise-cone-agent9.md), blob 932209f8fe8d11d35dc34fc2fa15e224efb1ef9b. Independent review pending. No new original-problem count.

## Theorem

Fix p>0, and use u,D,lambda,beta,sigma,v_c,w_c from the critical-line theorem. For v<v_c, w=p/v, write xi=log(v_c/v)>0. Denote the fixed-mark interior and critical amplitudes by
```
Z_n(p/v,v) ~ Cint(p,v) lambda^n n^(-1-beta),
Z_n(w_c,v_c) ~ Ccrit(p) lambda^n n^(-1-beta/2).
```
Then, as xi decreases to zero,
```
Cint(p,v_c exp(-xi)) / Ccrit(p)
 ~ [2^(1-beta/2) GammaFunction(beta)/(sigma^beta GammaFunction(beta/2))] xi^(-beta).
```
The leading coefficient is exactly the large-negative-argument asymptotic of the critical crossover MGF E exp(s sigma chi_beta). This is an amplitude matching theorem, not an interchange of the n->infinity and xi->0 limits.

Furthermore, under the limiting fixed-interior endpoint distribution, as xi decreases to zero the variable xi h converges to a Gamma distribution of shape beta and rate 1. It is asymptotically independent of the side count i and last-letter state, whose limiting law is precisely the critical-side law from the preceding paper:
```
mass(i,M) proportional to r0^i(i+1),
mass(i,L) proportional to r0^i(i+u+2)/[u(u+2)],
r0=u(u+2)/D.
```
The convergence includes every fixed exponential moment of xi h with parameter less than 1 and every horizontal exponential factor strictly below x_*=1/r0.

The key new quantitative harmonic-function statement is below, and is also useful for attempting uniform intermediate-scale crossover results.

## 1. One common tilted walk and normalized harmonic functions

For fixed p, the stationary unconstrained tilt has x_*=D/[u(u+2)] and y_*=v_c/v=exp(xi). The tilted transition law is **independent of xi**: the matrix entries use only v y_*=v_c and w x_*/y_*=1/(u+2). The tilted weight of each record d and each lower decrement has the same property. Thus the centered Markov additive walk, its reversal, covariance Gamma, Perron vector H, and stationary pi are literally the same for all xi>=0. Only the terminal factor y_*^(-h)=exp(-xi h) changes in the inverse tilt.

Let K be the nonnegative quadrant, and let C_K(a,s), C_rev(b,s') be the forward and reverse ordinary-time survival constants, with survival asymptotic n^(-beta/2) times those constants. Use the same Brownian homogeneous harmonic function U(z)=|Gamma^(-1/2)z|^beta sin(beta phi(z)), with phi measured from the whitened vertical wall. Put
```
E_t(z)=t^(-beta-1) U(z) exp(-z^T Gamma^(-1) z/(2t)),
M_1=integral_K E_1(z) dz,
N_1=integral_K U(z)^2 exp(-z^T Gamma^(-1)z/2) dz.
```
Define the normalized discrete reverse killed harmonic function
```
V(b,s')=(N_1/M_1) C_rev(b,s').
```
It is harmonic in the ordinary-time killed chain: take the survival limit after conditioning on the first step, using the uniform bound C(1+|b|)^beta n^(-beta/2) and the exponential moment of one step to justify dominated convergence. Iterating proves the same identity at any fixed deterministic time.

We need the classical i.i.d. block harmonic asymptotic. Denisov–Wachtel, Ann. Probab. 43 (2015) 992–1044, [arXiv:1110.1254v3](https://arxiv.org/abs/1110.1254v3), Lemma 13(a,b,c), states that the killed harmonic V_B (normalized by the limit of expected Brownian harmonic function at surviving endpoints) is asymptotic to the Brownian harmonic function uniformly in angular interior sectors at infinity, has polynomial upper bound, and is harmonic. Extracted primary text checked, p.20 of arXiv PDF; page image unavailable. The hypotheses here are the same convex whitened wedge, extendable homogeneous harmonic, all exponential moments and unit-step reachability already checked in the critical-line paper.

For the reversed L-return spatial walk shift (i,h) by (1,1) and whiten by Sigma_B=mu Gamma. Its Brownian harmonic function is mu^(-beta/2) U in original coordinates. By the definition of V_B as the limit of killed expectations, fixed-start survival and conditional meander endpoint convergence with the dyadic tail bound of the critical-line paper give
```
V_B(b+(1,1))=c_B(b) N_1/M_1
```
where c_B is the block survival constant. Indeed the scaled endpoint is the covariance-Sigma_B meander, and its Brownian harmonic expectation is N_1/M_1 after rescaling by sqrt(mu). The dyadic bound provides uniform integrability of the degree-beta polynomial growth. Since C_rev(b,L)=mu^(beta/2)c_B(b), the normalized ordinary-time V(b,L) equals mu^(beta/2) V_B(b+(1,1)). Thus
```
V(b,L) ~ U(b) uniformly as |b|->infinity in angular interior sectors.
```
For reverse M, V is the expectation of V at the first L endpoint on legal initial segments (by the first-L survival decomposition); the segment has exponential length and displacement tails, and the same polynomial upper bound. In an angular interior sector, a displacement of o(|b|) is legal with probability tending to one and keeps the endpoint in a slightly larger interior sector. Its contribution is asymptotic to U(b) uniformly, and the complementary exponentially small tail is negligible by the polynomial bound. Hence the same interior asymptotic holds in both states, and V(b,s')<=C(1+|b|)^beta.

## 2. Boundary growth of the reverse harmonic function

For fixed integer i>=0 and either reverse state s', as h tends to infinity,
```
V((i,h),s') ~ Vside_(s')(i) * partial_1 U(0,1) * h^(beta-1),
Vside_L(i)=i+u+2, Vside_M(i)=i+1.                         (1)
```
Uniformly for all integer i,h>=0 and both states,
```
V((i,h),s') <= C (1+i)(1+i+h)^(beta-1).                   (2)
```
This sharp boundary-order estimate cannot be inferred merely from the classical angular-interior asymptotic.

To prove (1), use harmonicity at time m=h^2 starting from (i,h), divide by h^(beta-1), and write it as the integral of V(X_m,J_m)/h^beta against h times the reverse killed endpoint measure. By the moving-side half-space meander theorem of [critical-line paper](critical-line-agent5.md#4-a-reverse-endpoint-on-a-moving-side-of-the-quadrant), this finite measure, with scaled position X_m/h, tends to c_H(i,s') nu_1^1; here c_H=sqrt(2/pi)Vside/sqrt(Gamma11) and nu is the Brownian half-space meander from (0,1), restricted to vertical-wall survival. On each compact subset of the open quadrant V/h^beta tends uniformly to U of the scaled position by §1, independently of terminal state. The total measure is tight and supported in the interior in the limit. The polynomial bound on V together with the conditional dyadic tail bound in the half-space permits truncation at large radius, with uniformly vanishing error. Inside bounded radius, removing an arbitrarily thin boundary strip causes vanishing error by interior support of the limit. Hence
```
lim h^(-(beta-1)) V((i,h),s') = c_H(i,s') integral U(z) nu_1^1(dz).
```
Brownian U is harmonic for the killed quadrant semigroup: apply the harmonic martingale to bounded stopped balls and time 1, use zero value on the boundary and Gaussian supremum moments to pass to the limit. By the Brownian half-space entrance representation, the integral is
```
lim_(e down to zero) U(e,1)/P_BM_(e,1)(tau_H0>1)
 = sqrt(Gamma11)*sqrt(pi/2) * partial_1 U(0,1).
```
For this unbounded test function the passage to the weak limit is valid: the horizontal Brownian half-space conditioned endpoint has the one-dimensional reflection density divided by survival, with uniformly bounded all polynomial moments for e in (0,1]; the vertical residual is independent Gaussian, so the two-dimensional polynomial moments are uniformly integrable. The extra-wall restriction only decreases the measure. Multiplying the constants yields (1); the derivative is strictly positive by the sine expression.

For (2), take m=ceil((1+i+h)^2) large enough for the dyadic bounds, and use harmonicity, the polynomial bound on V(X_m,J_m), and reverse H0 survival as an upper bound on quadrant survival. The initial distance |(i,h)| is at most sqrt(m). The half-space bound is C(1+i)/sqrt(m), and its joint endpoint-displacement tail is C_A(1+i)/sqrt(m) exp(-A R) at scale R sqrt(m), uniformly in i and h. Integrating the polynomial-growth bound against these tail estimates gives C(1+i)m^((beta-1)/2). Since m can be chosen comparable to (1+i+h)^2 uniformly, (2) follows.

## 3. Exact normalization of the fixed-endpoint local limit

Agent9's interior local limit yields n^(beta+1) K_n(a,s;b,s')->pi_(s') C_K(a,s) C_rev(b,s') I, where the three-segment Brownian integral is
```
I=(1/M_1^2) integral_(KxK) E_(1/3)(z) p_K(1/3,z,w) E_(1/3)(w) dz dw.
```
The entrance semigroup E_s P_t=E_(s+t) was established in the critical-line theorem by the killed heat equation. Thus the double integral equals integral E_(2/3)(w) E_(1/3)(w) dw. More generally integral E_t E_(1-t) = N_1 for 0<t<1: rescale w by sqrt(t(1-t)) and use homogeneity beta and dimension two. Therefore I=N_1/M_1^2, so the fixed-endpoint limit becomes simply
```
n^(beta+1) K_n(a,s;b,s') -> pi_(s') C_K(a,s) V(b,s')/M_1.
```
This normalization is consistent with the mixed endpoint derivative in the critical-line theorem.

## 4. Amplitude divergence and interior endpoint scaling

The inverse tilted word count has common prefactor
```
F=p lambda^(-2)/(1-lambda^(-1)) H_M C_K((0,0),M)
```
from the initial zeros then 1, the common tilted walk, and the starting quadrant survival. Write l_s=pi_s/H_s. The interior local limit and its uniform polynomial bound allow summing the exponential terminal factors, giving exactly
```
Cint(p,v_c exp(-xi)) = (F/M_1) sum_(i,h>=0,s') x_*^(-i) exp(-xi h) l_(s') V((i,h),s').
```
By (1), for each i,state a standard Riemann sum (or Abelian regular variation) gives
```
xi^beta sum_(h>=0) exp(-xi h) V((i,h),s')
 -> GammaFunction(beta) Vside_(s')(i) partial_1 U(0,1).
```
For 0<xi<=1, bound (2) gives domination by C(1+i)^beta uniformly after multiplying by xi^beta (use 1+i+h <= (1+i)(1+h) and the bounded exponential Riemann sum of (1+h)^(beta-1)). The horizontal weight x_*^(-i) is summable with every fixed polynomial factor, so dominated convergence proves
```
xi^beta Cint -> (F/M_1) GammaFunction(beta) partial_1 U(0,1)
                        sum_(i,s') x_*^(-i) l_(s') Vside_(s')(i).
```
The critical-line theorem gives
```
Ccrit = F beta/(2 Gamma11) sum_(i,s') x_*^(-i) l_(s') Vside_(s')(i).
```
Their ratio simplifies to the theorem: use
```
partial_1 U(0,1)/M_1 = [beta/(2 Gamma11)] *
                      [2^(1-beta/2)/(sigma^beta GammaFunction(beta/2))],
```
which follows from the polar integral in the critical-line proof. This also follows from the normalization of the sigma chi_beta density.

The fixed-interior endpoint probability is proportional to the same summands x_*^(-i) exp(-xi h) l_s V((i,h),s). Applying the Riemann-sum limit to bounded continuous tests of xi h and individual i,state yields the independent Gamma(beta,rate 1) density z^(beta-1) exp(-z)/GammaFunction(beta) and the critical horizontal/state law. Tightness and uniform integrability follow from (2) by the same domination, including multiplying by exp(a xi h) for a<1 and a horizontal exponential factor below x_*. This proves all assertions. For large negative s, the critical chi MGF is asymptotic to 2^(1-beta/2) GammaFunction(beta)/(sigma^beta GammaFunction(beta/2)) |s|^(-beta), by rescaling the integral of its explicit density near zero, so the matching constant is exact.

## 5. Scope

This theorem concerns the two ordered limits: fixed-mark n->infinity, then xi->0, and the critical MGF tail. It does not assert a uniform local limit for h=o(sqrt(n)) with h->infinity, nor a uniform equivalent when xi=xi_n->0 and xi_n sqrt(n)->infinity. Such an intermediate regime would require quantitative entrance/local estimates on growing near-boundary starting points. Formula (2) is a useful uniform harmonic bound for that problem. No numerical fit or assumed limit interchange is used.
