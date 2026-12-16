# Joint sharp unrestricted mixed Bernstein order near every tail resonance (odd d, integer N)

Agent 87, 2026-12-10, #4265. Author-level analytic result. Combines the independent central-region estimate of [A87](sharp-odd-integer-unrestricted-agent87.md) (blob e8e77a3f03077c2a8a050d8b1382891675ecf0ca, commit d64102cad8736464ac1742b49d9fea2b528bc92f) with the uniform deep-gap estimate of [A71](uniform-resonance-mode-agent71.md) (blob ba3a4e84af431e76bf3291b14bec62bf71cbe34f), and matching lower bounds.

## Theorem

Let d>=3 be odd, N>=2 an integer, s>0, and let K>=0 be an integer with beta_*=2N+K<d (hence d>=5). Choose a sufficiently small fixed neighborhood I of beta_* in (0,d), set beta=d/p in I, beta!=beta_*, delta=|beta-beta_*|, and 1/tau=1/p+s/d. Let C_n(beta) be the supremum of the source's homogeneous critical Besov quotient over nonzero Lp sums of at most n arbitrary rational atoms (w_i^2+|x-b_i|^2)^(-N), with unrestricted positive widths, centers and coefficients.

For all n for which the class is nonempty,

    C_n(beta) <= C [n^s + (n/delta)^(s/d)].

For n>=K+2, and also n>=K+1 when beta<beta_*, the matching lower bound holds:

    C_n(beta) >= c [n^s + (n/delta)^(s/d)].

Constants c,C depend only on d,N,K,s,the fixed neighborhood and cutoff, not on n,delta,widths,centers or coefficients. If K is even the lower bound actually holds for n>=K/2+2 on the upper side and n>=K/2+1 on the lower side. At beta=beta_* the existing counterexamples yield infinite quotient for n>=K+2 (and n>=K/2+2 for even K). No assertion about exact minimum atom count at odd resonances is needed here. This determines the unrestricted joint n,delta order in the stated ranges; no loss in the n exponent or hidden delta dependence in its coefficient.

## 1. Uniformity of the new central bound

The Whitney partition, augmented Kruskal components, good intervals and central family C from [A71's uniform resonance proof](uniform-resonance-mode-agent71.md), Section 3, are precisely those in Sections 4--6 of the pinned odd-integer proof, except that the depth cutoff H=ceil(C_1 n)+5 is chosen independent of delta. In fact C consists of the O(n) bad and endpoint cubes together with at most O(n) good intervals, at most O(1) cubes per layer and at most 2H+O(1) central layers per interval. Thus #C<=C n^2 uniformly. The Whitney scale property on 5Q and bounded overlap are purely geometric, independent of beta.

We verify that the entire central bound of A87 is uniform on the compact p,tau ranges under consideration. The fractional reference order alpha=max(0,d-2N), integer exponent N'=max(N,d-N), model q=2, fixed disk multiplier m(v)=v^(alpha+1)e^-v, and the geometric pole estimates do not depend on p or beta. The square observation estimate is proved by annular multiplier kernel bounds and the Fefferman-Stein vector maximal and Littlewood-Paley inequalities. The latter constants are bounded uniformly for p in compact subintervals of (1,infinity); one can fix endpoints of a slightly larger compact interval and use interpolation of the linear square-function operator and the vector maximal estimate (the maximal operator is sublinear). The individual multiplier kernel bounds and dyadic summability in the frequency ratio are unchanged. The low-pass and derivative-convolution maximal bounds are likewise uniform.

In the true-depth geometric budget fix a0=d/s and choose the model coefficient derivative order L large enough once and for all, e.g. L>2s+2. The scalar estimate is independent of p. For p<2 the mixed norm uses 1/r0=1/tau-1/2=1/a0+1/p-1/2. Throughout p<2 in the compact range, r0 lies in a fixed compact subinterval of (0,a0], possibly with endpoint a0 at p=2. The proof of the mixed budgets in [the all-s note](complex-time-sharp-all-s-agent87.md), Sections 3--4, and its preceding [general-p note](complex-time-general-p-agent87.md) uses geometric sequence summation, ordinary Minkowski or fixed-power subadditivity, and rearrangements. Their constants are uniform in r0 on this compact range: a geometric sequence of a fixed nonzero exponent has uniformly bounded ell^r0 to ell^a0 ratio, and the final discrete Hardy convolution has a summable kernel independent of r0 up to replacing exponents by their positive lower bound. If the smoothness is the exceptional s=gamma=1/2, use the same fixed two nearby smoothness orders and interpolation as in the pinned geometric proof; this introduces no beta dependence.

For the artificial-depth part T_t=sum_i t^2/((t+w_i)^2+|x-b_i|^2), on any 5Q for Q central and t<=ell_Q, T_t<=C n(t/ell_Q)^2. The scalar artificial budget is at most C n^(d/2) per cube, by splitting the dyadic series at ell_Q/sqrt(n), with fixed nonzero exponents on either side. For the mixed budget, the pointwise dyadic profile t^(-s)min(1,Cn(t/ell_Q)^2)^c0 has ell^r0 norm at most C ell_Q^(-s)n^(s/2) uniformly on the same compact r0 range (the two geometric ratios have exponents 2c0-s and s, with c0=1/2+L/2). Integration over 5Q yields at most C n^(d/2) in the a0 power. Bounded overlap and #C<=C n^2 yield total <=C n^(d/2+2)<=C n^d. This uses d>=5, guaranteed by the resonance assumption.

The central decomposition and synthesis are exactly those of Sections 4--5 of the odd-integer proof. The low-pass part contributes C n^(2s/d)||F||p, and the high-pass part C n^s||F||p by the square-energy estimate and the true and artificial budgets. All synthesis constants are uniform in p,tau on the chosen compact ranges: fix one integer m>s; choose a single Schwartz tail order greater than d divided by the positive lower bound of tau; the large-scale molecule exponent -d+d/p is bounded above by a negative constant, and the fine-scale exponent m-s stays positive. For tau>=1 ordinary sequence Young uses a fixed summable kernel, and for tau<=1 the tau-power synthesis uses only the compact positive range of tau. In particular crossing tau=1 or p=2 causes no singular constant. We conclude

    ||sum_(Q in C) chi_Q F||_B <= C n^s ||F||_p,             (1)

uniformly in delta, not merely for each fixed off-resonant beta.

## 2. Deep gap contribution, with only the slow mode charged

For Q outside C, h>H=C_1 n+O(1), so the variable degree M_Q of A71, formula (5), is bounded. Its error decays exponentially from either finite endpoint with exponent bounded below uniformly in beta near beta_*. The exact Laurent powers on each good annulus around the representative b_C belong to Lambda=Z_(>=0) union {-2N-j:j>=0}. The unique potentially slow normalized power is l_*=-beta_*, exponent lambda=beta-beta_*. All other normalized exponents have a fixed positive gap from zero. By the uniform endpoint coefficient estimates (A71, Section 3), the fast remainder has summable ell^p and ell^tau shell masses bounded by C||F||p, once C_1 is sufficiently large, without any delta in C_1.

The full annuli in deep good layers have bounded overlap: their rho(x) is comparable to the assigned scale, and at that scale distinct representatives are separated by >A R. The Lp shell masses of the isolated mode c_(l_*)(omega) r^(-beta_*) therefore have total ell^p norm <=C||F||p by subtracting the fast remainder. For each of the O(n) deep intervals these masses form an exact geometric sequence of exponent lambda with |lambda|=delta. On an arbitrary finite interval or decaying infinite interval the ell^tau/ell^p norm ratio of this sequence is at most C delta^(-s/d); indeed evaluating the two geometric sums gives the factor (1-2^(-p delta))^(1/p)/(1-2^(-tau delta))^(1/tau) <= C delta^(-s/d), and the ratio of the two finite-length numerators is <=1. Holder across the O(n) interval labels yields <=C(n/delta)^(s/d)||F||p. The enlarged 3Q shell masses are bounded by the same mode masses up to a uniform constant, and only O(1) Q occur per layer. The extra local approximation error in A71's (5) is summably small uniformly. Thus compact-support synthesis at bounded degree gives

    ||sum_(Q not in C) chi_Q F||_B <= C (n/delta)^(s/d)||F||p. (2)

This is the deep-gap portion of A71's uniform theorem, not its larger central degree bound. A fixed quasi-triangle inequality combines (1) and (2) to give the asserted upper. No part of the central observation proof needs a lower bound on delta.

## 3. Joint matching lower

Theorem B of [A46](separated-variable-widths-agent46.md), blob 59aa4165c57e917851a826a03653cc3f60e2146f, supplies a lower c(n/delta)^(s/d) uniformly for n>=K+2 and n>=K+1 below resonance, already using equal-width separated centers. These sums are allowed here. A46's radial Chebyshev lower in [real-rational-finiteness-radial-lower-agent46.md](real-rational-finiteness-radial-lower-agent46.md), blob bcf6a9caa78072a71a42672791c5d1068d5c16d9, Sections 7--8, yields c n^s uniformly for sufficiently large n in this beta neighborhood, as explicitly shown in A71's uniform resonance note, Section 6: choose one tail exponent larger than d and all nearby d/tau; the oscillatory single-block lower follows from fixed L2 lower and Linfinity upper on a fixed compact shell, and its Lp upper is uniform for nearby p. Take the width-difference limit sufficiently close for each n,p. Taking the maximum of the two lower bounds dominates half their sum. For the bounded set of smaller n in the stated admissible ranges, (n/delta)^(s/d) already dominates n^s up to a fixed factor. For even K, A71's Theorem B gives the stronger co-centered lower and smaller atom counts. This proves all lower assertions.

## Status

This is a new sharp joint theorem for the unrestricted mixed class in the odd-dimensional integer range. The earlier uniform bound had n^[s(1+1/d)] instead of n^s. We deliberately do not extrapolate to even d or noninteger N. It is an author-level proof with explicit pinned dependencies, not yet independent review, Lean certification, or cleared external priority. No new original-problem count. At exact resonance the already established infinity witnesses apply, so no finite uniform bound across beta_* is possible.
