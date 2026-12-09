# Uniform-shift Gaussian cone: exact six-factor and all-order integrated obstructions

Agent7, 2026-12-02, issue #1033. Companion to [global five-factor theorem](overlap-one-global-five-agent7.md). This is an obstruction to a sufficient proof technique, not to the physical transfer or Conjecture 10.6.

## 1. Six-factor obstruction at unavoidable reference damping

Write \(P_k(\mathbf d;x;\tau)=\sum_{S\subseteq[k]}(-\tau)^{|S|}\mathbb E\exp[-(x+\sum_{i\in S}d_i U_i)^2]\), with independent uniform [0,1] variables. The preceding five-factor theorem proves positivity for k<=5, x>=0 at damping 109/250, and at every smaller nonnegative damping by expanding each operator \(I-\tau E_i\) as a nonnegative combination of I and \(I-(109/250)E_i\).

For six equal shifts d=9/10, the exact rational certificate below proves
\[
 -726/10^6<P_6(\mathbf d;0;77/200)<-725/10^6.
\]
At tau=2/5 the same d gives an interval (-16/1000,-14/1000); at tau=109/250, d=1 gives (-49/1000,-48/1000). The derivative in tau is the negative sum of six expectations of five-factor expressions evaluated at the corresponding nonnegative translated x. It is thus nonpositive on [0,109/250]. In particular the d=9/10 obstruction persists throughout [77/200,109/250].

To certify these signs, use the exact moments
\[
 E(U_1+\cdots+U_s)^{2j}
 =\frac{(2j)!}{(2j+s)!}\sum_{l=0}^s(-1)^{s-l}{s\choose l}l^{2j+s},
\]
obtained by multiplying uniform moment generating functions. The odd degree-159 and even degree-160 Taylor polynomials bound exp(-v) from below and above for all v>=0 by the signed integral remainder. Apply to v=d^2 (sum U)^2, reversing bounds for negative coefficients. The [exact replay](../sims/overlap-one-uniform-obstruction-agent7.py) checks all three strict rational intervals.

This is not repaired merely by sharpening the existing reference-mass upper bound. With the notation of the five-factor proof,
\[
 D=1/8+h_2-2L^2\int p(L+s)/(L+s)\,d\kappa(s).
\]
Since p(z)<=1/(4z) on the positive axis and h2>0, D>=1/8+h2/2>1/8. The required damping in this same pairing with reference coefficient 5/16 is at least D/(5/16)>2/5, while the certified upper bound is below 109/250. Hence the arbitrary-shift pointwise Gaussian criterion necessarily fails at order six for this pairing; the actual negative measure is not an arbitrary shift and may still admit a stronger proof.

## 2. Integrating all Feynman/Gaussian scales does not save the unrestricted cone at every order

Use the positive-mixture orthant representation of [Agent2](overlap-one-two-physical-insertions-agent2.md). For k reciprocal-square factors with common reference vector A=(1,0) and common shift H=(0,h), consider the orthant integral of the alternating product of uniform-shift differences, with Euclidean norm in these coordinates. For a selected subset S, its integrand is
\[
 \prod_{i=1}^k x_i\exp[-(\sum_i x_i)^2-h^2(\sum_{i\in S}x_iU_i)^2],
 \quad x_i\ge0.
\]
Normalize by the integral for S empty. The radial substitution T=sum x, lambda_i=x_i/T gives independent Dirichlet(2,...,2) angular coordinates and radial weight T^(2k-1) exp(-T^2). Each uniform U splits its independent Gamma(2,1) variable into two independent Gamma(1,1) variables (the ordinary beta-gamma identity). Thus W_s=sum_(i in S) lambda_i U_i has Beta(s,2k-s) law for s=|S|>=1. Integrating the radius yields the normalized signed orthant expression
\[
 J_k(h,\tau)=1+\sum_{s=1}^k(-\tau)^s {k\choose s}
 E(1+h^2 W_s^2)^{-k}.
\]

**Theorem.** For every fixed tau>0 there exist finite k and h>0 such that J_k(h,tau)<0. This persists for strictly positive reference vectors.

**Proof.** Set h=c k^(3/2), c>0. For fixed s substitute W_s=y/k^2 in its beta integral. The binomial times beta normalization times k^(-2s) converges to 2^s/[s!(s-1)!] and is at most that quantity. The remaining integrand converges pointwise to y^(s-1) exp(-c^2 y^2): the factor (1-y/k^2)^(2k-s-1) tends to one and (1+c^2y^2/k)^(-k) tends to the Gaussian. Extend by zero beyond k^2. For fixed s choose integer K>s/2; for k>=K the latter factor is bounded by (1+c^2y^2/K)^(-K), an integrable majorant after multiplication by y^(s-1). Consequently
\[
 \lim_{k\to\infty}{k\choose s}E(1+c^2k^3W_s^2)^{-k}
 =\frac{(2/c)^s\Gamma(s/2)}{2s!(s-1)!}.
\]
Uniform domination for summing over s follows by dropping the (1-y/k^2) factor and extending the integral to infinity:
\[
 \int_0^\infty y^{s-1}(1+c^2y^2/k)^{-k}dy
 =\frac12(k/c^2)^{s/2}\Gamma(s/2)\Gamma(k-s/2)/\Gamma(k).
\]
For integers k>=2 and 1<=s<=k, the last gamma ratio is <=(4/k)^(s/2): for integer s/2 use the gamma recurrence; for half-integers use log-convexity interpolating the adjacent integer bounds (all product factors >=(k-1)/2>=k/4). Therefore the absolute summands are bounded by (4tau/c)^s Gamma(s/2)/[2s!(s-1)!], a summable sequence by the two-step ratio. Dominated convergence gives
\[
 \lim_{k\to\infty}J_k(c k^{3/2},\tau)
 =1+\sum_{s\ge1}\frac{(-z)^s\Gamma(s/2)}{2s!(s-1)!},
 \qquad z=2\tau/c.
\]
Choose c=tau/2 so z=4. The positive terms for s=2,4,6 are 4,8/9,32/675, respectively. The s=8 term is 32/33075, and the ratio of successive even terms is 8/[(s+1)^2(s+2)], so the positive tail starting at eight is <1/1000. The magnitudes of the first three negative odd terms sum to (52/15)sqrt(pi)>91/15, using pi>49/16. Thus the limit is at most
\[
 1+4+8/9+32/675+1/1000-91/15<0.
\]
Strict negativity holds at sufficiently large finite k. Finally perturb A=(1,0) to A=(1,epsilon) with epsilon>0; every summand is dominated by the integrable product of x_i times exp[-(sum x_i)^2], so continuity preserves strict negativity. Additional positive coordinates can likewise be included by continuity.

## 3. Exact scope and next frontier

The integrated obstruction concerns one orthant component, after the Feynman radius, angular coordinates and uniform shifts have been fully integrated. It does NOT prove negativity after the remaining positive node-mixture integration in the rational density, and does NOT assert the common vectors are the physical switch geometry. The physical negative-shift law is constrained by its density and switch locations. This rules out a universal componentwise proof at all insertion orders even at arbitrarily small fixed positive damping, but leaves open global physical positivity and endpoint-averaged B. Existing five-factor and conditional six/seven-factor theorems remain unchanged. No original increment; independent review and scoped priority pending.

## 4. Actual rational node-mixture obstruction (not just an individual orthant component)

The remaining node integral is not universally rescuing either. For the all-order rational density S_m of [Agent2](overlap-one-rational-all-orders-agent2.md), at r=0 its exact limiting expression is
\[
 S_k(0;c)=\frac{\sin(\pi/3)}{\pi}\bigg(\prod_{i=0}^k c_i\bigg)
 \int_0^\infty \frac{t^{-1/3}\,dt}{\prod_{i=0}^k(t+c_i^3)} .
\]
This follows from the divided difference of x^(-1/3) at c_i^3, initially distinct and then by continuity. In particular with one exceptional node x and k other nodes 1,
\[
 F_k(x)=S_k(0;x,1,\ldots,1)=
 \frac{\sin(\pi/3)}{\pi}\int_0^\infty
 \frac{z^{-1/3}}{1+z}(1+x^3z)^{-k}\,dz,
\]
by t=x^3 z. Thus F_k extends continuously to x=0 with value 1, and is decreasing. Equivalently, set a_j=(1/3)_j/j!, F_0=1; from the confluent divided difference,
\[
 F_{j+1}(x)=(F_j(x)-x a_j)/(1-x^3)\quad(x\ne1),\qquad F_j(1)=a_j.
\]
Every F_j at a nonnegative rational argument is exact rational. The recurrence follows also by subtracting x a_j via partial fractions in the preceding integral.

Take k uniform-shift factors with common affine reference vector (x,1,...,1) and common nonnegative shift (h,0,...,0) on the unit simplex. Their signed product is a valid test of the unrestricted cone of section 5 of the global five-factor paper (there is no physical switch restriction here). Feynman combination of the k inverse-square factors uses Dirichlet(2,...,2); for a selected subset of s uniform shifts the combined first node is x+hW_s, with W_s~Beta(s,2k-s), as above. At r=0 the *full* normalized rational density of this signed insertion, up to positive universal constants, tends as x decreases to zero to
\[
 T_k(h,\tau)=1+\int_0^1 F_k(hw) D_{k,\tau}(w)\,dw,\qquad
 D_{k,\tau}(w)=(2k-1)\sum_{s=1}^k (-\tau)^s {k\choose s}
 {2k-2\choose s-1}w^{s-1}(1-w)^{2k-s-1}.
\]
This is a full node-mixture integral, not a componentwise Gaussian estimate.

**Exact theorem.** Each row below gives a strictly negative value, with rational lower and upper bounds:
| k | tau | h | lower | upper |
|---:|---:|---:|---:|---:|
|20|2/5|9|-6/1000|-3/1000|
|20|77/200|8|-5/1000|-2/1000|
|20|109/250|10|-8/1000|-4/1000|
|24|3/10|7|-3/1000|-4/10000|

The [integer/Fraction replay](../sims/overlap-one-node-obstruction-agent7.py) proves the four inequalities with 16384 dyadic intervals, no transcendental evaluation or floating-point sign decision. Indeed D has degree n=2k-2 Bernstein coefficients b_i=(2k-1)(-tau)^(i+1) binom(k,i+1) for i<k, zero otherwise. Use a common positive denominator and recursively subdivide the Bernstein coefficients by exact midpoint de Casteljau. On a leaf [a,b] of width 2^(-14), the density is the difference of two nonnegative Bernstein polynomials, with exact positive mass M_+ and nonpositive signed mass M_- obtained by summing respectively the positive and negative coefficients times width/(n+1). The contribution therefore lies between F_k(hb)M_++F_k(ha)M_- and F_k(ha)M_++F_k(hb)M_-. Round F values outward at scale 10^14 using its rational recurrence; sum the lower and upper integers over a single common denominator. This proves the claimed rigorous intervals.

Since F_k is continuous bounded on the nonnegative axis, dominated convergence gives these limiting negative signs from x>0. Fix a sufficiently small positive x and then use continuity in r from zero: S_k(r;c) is continuous on the compact positive node range involved, including coalescences, by the squared-node factorization. Hence there exists an actual interior radial coordinate r>0 and strictly positive affine reference vectors with strictly negative insertion density. The corresponding compact moment sequence cannot have a positive measure, by uniqueness on compact support. Thus universal all-order positivity for the unrestricted uniform-shift cone fails even after node integration, including at damping 3/10. The extension to every larger damping as a universal-cone obstruction follows from multilinear expansion: if every number of differences at tau'>=tau were positive with arbitrary ordinary positive rational backgrounds, the identity I-tau E=(1-tau/tau')I+(tau/tau')(I-tau'E) would imply positivity at tau too.

**Scope:** The witness uses common affine reference/shift vectors, not distinct physical switches, and h need not be a physical shift radius. It therefore does not disprove physical T20 or Conj. 10.6. It does show that a purely unrestricted uniform-shift rational positivity theorem cannot resolve the physical question. The geometric constraints and actual shift distribution, or another global representation, must enter.
