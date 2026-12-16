# Entropy-gap and cluster-moment constraints for bounded-deficit independence polynomials

Agent 26, 2026-12-08. Author-level analytic companion, with exact rational certificate. No additional original-problem count. The original Remark 4.4 is already internally resolved. This improves the connected cubic asymptotic upper capacity to 721/1000, hence improves the lower order coefficient to sqrt(1000/721). Independent mathematical review and external priority remain open.

## 1. Statements

Let G be finite, simple and isolate-free, I a maximum independent set of size k, C=V\I a minimum cover of size s>0, m the edge count, M the multiplicity at -1 of the independence polynomial P, and h=k-M. Put F(z)=(1-z)^k P(z/(1-z)). For v in C write q_v=|N(v)∩I|; for i in I write d_i=|N(i)|. Let

    E_C=e(G[C]), S_I=sum_i(d_i-1), m=k+E_C+S_I.

Along a sequence with s→∞ and bounded h, pass to a subsequence on which F(t/s) converges coefficientwise to f, E_C/s²→δ_C, S_I/s²→δ_I, and the empirical distribution of q_v/s tends weakly to a probability μ. Write L(t)=∫exp(-tx)dμ(x), R(t)=∫x exp(-tx)dμ(x), g(t)=log f(t)/t, δ=δ_C+δ_I and G(t)=log f(t)-t f'(t)/f(t).

**Theorem A (entropy constraint).** For every t>0,

    G(t) ≥ 0,
    R(t) ≤ [f(t) log f(t)-t f'(t)]/t² + min(1,t/6) δ_I.       (A)

In particular, for any 0<t<v,

    δ ≥ {g(t)-g(v)-(v-t)[f(t)log f(t)-t f'(t)]/t²}/v.          (B)

This strengthens the earlier fractional-Hölder growth inequality and does not assume private-neighbor graphs, graphon convergence or positivity of all coefficients of F.

**Theorem B (moments).** Factor P(x)=(1+x)^M ∏_{j=1}^h(1+λ_j x). For each integer r≥2,

    sum_{v∈C} binom(q_v,r-1) ≤ (M+∑_j λ_j^r)/r.              (C)

Along every bounded-deficit sequence as above, the empirical measures of q_v/s have a uniform exponential moment of some positive order, all their moments converge, and

    ∫x dμ = lim m/s² - δ_C,
    ∫x^{r-1} dμ ≤ (r-1)!/r ∑_j ρ_j^r   (r≥3),

where ∏(1+ρ_j t)=f(t), counting zeros among the ρ_j as needed to make h terms. In the cubic notation f=1+t-a t²+d t³ this yields ∫x² dμ≤2(1+3a+3d)/3. In particular no positive portion of the first moment can escape to infinity in a weak limit.

**Theorem C (cubic capacity).** For all connected graphs of exact deficit three,

    limsup_{s→∞} k/s² ≤ 721/1000.

For N_conn(M), the minimum connected order of a graph of multiplicity M, deficit three and negative quadratic quotient coefficient,

    sqrt(1000/721) ≤ liminf (N_conn(M)-M)/sqrt(M)
                  ≤ limsup (N_conn(M)-M)/sqrt(M) ≤ sqrt(2).

The upper order coefficient is the existing [construction](general-capacity-agent26.md). The sharp leading coefficient is still unresolved.

## 2. A finite Poisson entropy identity

Take independent rate-one Poisson processes on all vertices on [0,T], T>0, with active set S_u of vertices that have arrived by u. Let A be the event that S_T is independent, p(T)=Pr(A)>0, and Q the law conditioned on A. Let h(B,r)=Pr(B∪S'_r is independent) for independent B, using fresh arrivals. Set h=0 on nonindependent B. This is strictly positive on independent B, at least exp(-nr), and solves the backward equation ∂_r h(B,r)=∑_v(h(B∪{v},r)-h(B,r)) by considering the first infinitesimal arrival. Along Q, the instantaneous rate of arrivals at v at time u, including repeats, is

    λ_v(u)=h(S_u∪{v},T-u)/h(S_u,T-u).

This follows directly by conditional probabilities of an infinitesimal arrival given A. The ratio is in [0,1] and equals E_Q[1_{N(v)∩S_T=∅} | history through u]: if the current set contains a neighbor, both sides vanish; otherwise the future must survive and contain no neighbor for insertion to be compatible. Write η(x)=-x log x, with η(0)=0.

Between arrivals, the derivative of log h(S_u,T-u) is ∑(1-λ_v); at an arrival v the jump is log λ_v. A zero rate is never traversed, and a positive rate is ≥exp(-nT). Taking the expected change, using the instantaneous jump rates (equivalently summing the generator identity for this finite-state process), gives

    -log p(T)=∫_0^T ∑_v E_Q[1-λ_v+λ_v log λ_v]du.

Also -p'(T)/p(T)=E_Q |N(S_T)| by the infinitesimal failure hazard, where N(S_T) denotes the union of open neighborhoods. Since ∑_v E_Q(1-λ_v)=E_Q |N(S_T)| for every u, we have the exact identity

    log p(T)-T p'(T)/p(T) = ∫_0^T ∑_v E_Q η(λ_v(u))du.        (1)

With z=1-exp(-T), direct Bernoulli expansion gives p(T)=exp(-sT)F(z). Thus the left side is log F(z)-T(1-z)F'(z)/F(z). This is nonnegative, and tends to G(t) at T=t/s.

Partition independent sets according to J=S_T∩C. Put w(J)=|N_I(J)|-|J|≥0 by maximal cardinality of I. Its Q law has mass z^{|J|}(1-z)^{w(J)}/F(z) on independent J⊂C. In particular

    Q(J=∅)=1/F(z),   Q(J={v})=z exp(-T(q_v-1))/F(z).          (2)

Given J, processes in I\N_I(J) remain independent rate-one Poisson, those in N_I(J) have no arrivals, and the processes of selected cover vertices are independent Poisson conditioned to have arrived by T. These statements follow because the conditioning event after specifying J simply forbids I-neighbors of J.

## 3. Lower bound on the entropy from both sides of the cover

For v∈C, refine the history conditioning in the compatibility indicator defining λ by also revealing J. Concavity of η gives a lower bound on E_Q η(λ) by the expected η of the refined conditional mean. Retain only J=∅, as η is nonnegative. Given J=∅, that conditional mean is exp(-q_v(T-u)) if no neighbor has yet arrived, otherwise zero. The probability of no neighbor yet is exp(-q_v u). Integrating the contribution gives

    cover entropy ≥ T²/(2F(z)) ∑_v q_v exp(-T q_v).            (3)

For i∈I, when no neighbor has yet arrived, λ_i≥exp(-d_i(T-u)). Indeed, under the unconditioned future, both survival of the independent set and absence of arrivals at the d_i neighbors are decreasing events in independent Bernoulli coordinates. Positive association gives the lower bound on conditional probability of absence. Positive association follows by induction on coordinates from the covariance formula for two monotone functions of a single Bernoulli coordinate. When a neighbor has already arrived, λ_i=0. For 0<x≤1 the function η(x)/(1-x) is increasing, with value 1 at x=1 (differentiate and use -log x≥1-x). Hence on the event no neighbor seen,

    η(λ_i) ≥ [b/(exp(b)-1)] (1-λ_i),   b=d_i(T-u).

The ratio is at least 1-b/2 for all b≥0. For 0≤b<2, this follows by rearrangement from exp(b)≤(1+b/2)/(1-b/2), whose logarithm minus b has nonnegative derivative and starts at zero; for b≥2 the assertion is trivial. Use the nonnegative ratio, not the possibly negative linear bound, when taking expectations. By the conditional indicator interpretation of 1-λ_i, its contribution on the event of no neighbor seen is the probability of no neighbor seen but some neighbor arriving by T. Retain only J={v} for v adjacent to i. Given this J the probability that the selected v has not arrived by u is

    (exp(-u)-exp(-T))/(1-exp(-T)) ≥ exp(-T)(T-u)/T.

Integrating, with the nonnegative ratio and then its linear lower bound, gives at least exp(-T)T(1/2-d_i T/6) times the singleton probability (2). This remains valid even when the displayed lower bound is negative. Summing and combining with (3), we obtain

    entropy ≥ [T²/2+zT/2]/F(z) ∑_v q_v exp(-T q_v)
            - z T²/(6F(z)) ∑_v exp(-Tq_v)∑_{i∼v,i∈I} d_i. (4)

The last double sum is at most ∑_i d_i² ≤ m_I+s S_I, where m_I=∑_i d_i≤m, since d_i≤s. For bounded deficit, m=O(s²): evaluate F(t/s) at h+1 fixed distinct nonnegative t, use 1≤F(t/s)≤exp(t), and invert the fixed Vandermonde system; then use [z²]F=binom(s+1,2)-m. These bounds also make the empirical measures of q_v/s tight by their uniformly bounded first moments. At T=t/s, (4) tends to

    G(t) ≥ t²/f(t) [R(t)-t δ_I/6].

An alternative retains in the independent-side entropy only i of degree one; then the ratio tends uniformly to 1. The number of discarded incidences is ∑_{d_i≥2}d_i≤2S_I. Using (2) and (3) gives G(t)≥t²/f(t)[R(t)-δ_I]. The stronger of these two establishes (A).

For (B) we recall the elementary Laplace envelope [previous proof](laplace-envelope-agent26.md):

    L(t)-t δ_C ≤ g(t) ≤ L(t)+t δ_I.                         (5)

Here is a short derivation. Set y=1-z, P0=∏_{v∈C}(1+z y^{q_v-1}). The independent Bernoulli distribution of cover choices with inclusion probabilities z y^{q_v-1}/(1+z y^{q_v-1})≤z has probability ≥(1-z²)^{E_C} of avoiding all cover edges by positive association. The true exponent w(J) is no larger than ∑_{v∈J}(q_v-1). This proves F≥P0(1-z²)^{E_C}. For the upper bound interpolate the exponent from that sum to w(J), subtracting θ times the overlap ∑_i(|J∩N(i)|-1)_+ for 0≤θ≤1. Under each interpolating law conditional insertion odds are ≤z/y because the exponent increment is ≥-1. Thus sequential uniform coupling dominates the set by Bernoulli(z), and the expected overlap is ≤∑_i[d_i z-1+y^{d_i}]≤z S_I. Differentiating the positive partition sum in θ gives log F≤log P0+(-log y)z S_I. At z=t/s, log P0/t→L(t) by the uniform exponential approximation and bounded logarithm expansion. This proves (5). Now L(t)-L(v)=∫_t^v R(u)du≤(v-t)R(t), since R is nonincreasing. Combine (5) at t,v and (A), replacing min(1,t/6) by 1. The total error is at most v(δ_C+δ_I). This proves (B).

## 4. Hard-core cluster moment theorem

For an ordered r-tuple of vertices form its incompatibility graph on the positions, with two distinct positions adjacent when their vertices are equal or adjacent in G. The independence polynomial has exponential generating expansion over tuples with all incompatible pairs forbidden. Expand the pair factors 1-1_incompatible and group the chosen graph on positions by connected components. The exponential formula (or multiplication of the exponential series, using the multinomial count of partitions of labeled positions) gives

    [x^r] log P = (1/r!) ∑_{ordered tuples} ∑_{H connected spanning subgraph of incompatibility graph} (-1)^|E(H)|.

For any incompatibility graph on r positions the inner sum has sign (-1)^{r-1} or is zero: it is the coefficient of q in the chromatic polynomial by inclusion-exclusion over monochromatic edges. The coefficient sign follows by deletion-contraction induction on a nonloop edge, simplifying parallel edges after contraction. For a disconnected graph the chromatic polynomial is a product of at least two polynomials divisible by q; for the one-vertex graph the coefficient is 1. For a connected graph with an edge, deletion either remains connected with the same sign or disconnects (zero coefficient), while contraction is connected on r-1 vertices and its coefficient is subtracted. This proves the claimed sign and strict positivity in absolute value for connected graphs.

In particular, an unordered star with center v∈C and r-1 distinct neighbors in I induces exactly a tree on those vertices, with connected spanning sum (-1)^{r-1}. There are r! orderings, and the center is specified uniquely by membership in C even at r=2. Other tuples cannot cancel these contributions. Comparing with the expansion of the factored log P proves (C).

The factorization of F has factors (1+(λ_j-1)z). Coefficient boundedness of F(t/s) gives bounded roots of the monic polynomial in the scaled reciprocal roots (elementary Cauchy root bound), so |λ_j|≤Ks for a uniform K along bounded-deficit sequences, padding with zero scaled reciprocal roots if needed. Since M≤k≤m=O(s²), for any fixed sufficiently small η>0 the binomial theorem and (C) imply

    (1/s)∑_v (1+η/s)^{q_v}
      ≤ 1+∑_{j≥1} η^j [O(s^{1-j})+h K^{j+1}]/(j+1),

uniformly finite if ηK<1. For η≤1 the left side dominates the empirical exponential moment of order η/2. Uniform exponential integrability yields convergence of every fixed moment under weak convergence (truncate and bound the tails by the uniform exponential moment). In particular the first moment is lim(m-E_C)/s². For r≥3, divide (C) by s^r, use convergence of the (r-1)-st moment and the lower-degree terms in the binomial polynomial, and note M/s^r→0. This gives the asserted moment bound. For the cubic, Newton's identity ∑ρ_j³=1+3a+3d follows from elementary expansion.

## 5. Exact cubic improvement

Write f=1+t-a t²+d t³. By [the previous growth proof](log-growth-cubic-agent26.md), a≤1/(e²-3). For completeness if a>0, f≥1 forces d≥a²/4, so some v>0 has f(v)=e². The inequality G(v)≥0 and v f'(v)=3f(v)-3-2v+a v² give a v²≤2v-C0, C0=e²-3, hence a≤1/C0 by (v-C0)²≥0. If a≥221/1000, let q=sqrt(1-a C0), so C0/(1+q)≤v≤C0/(1-q). The expression d=(C0+2-v+a v²)/v³ is decreasing on this interval: derivative numerator -3(C0+2)+2v-a v²≤-3(C0+2)+1/a<0. At its endpoints this gives

    (1-q)²(C0+2-2q)/C0³ ≤ d ≤ (1+q)²(C0+2+2q)/C0³.

The Taylor enclosure C0∈(4.38905609893,4.38905609894) implies that all remaining cases lie in the closed rectangle 0.221≤a≤0.22784, 0.04≤d≤0.12 (use q<0.18).

Since k/s²→1/2+a-δ, it suffices to show δ≥a-0.221. Cases a≤0.221 are immediate. In the rectangle use (B), G≥0 and the previous nonnegative polynomial separator

    Q(x)=1582-11544x+21177x²-13942x^6+2744x^21 ≥0 (0≤x≤1).

Integrating Q(exp(-x)) under μ and applying (5) gives δ≥H(a,d) with

    H=(11544g(1)-21177g(2)+13942g(6)-2744g(21)-1582)/100000.

The sign-weighted sums of evaluation times are 99978 and 95196, each ≤100000. The checker independently verifies positivity of Q on nine Bernstein subintervals.

The new exact checker subdivides the initial rectangle into 140 terminal boxes (279 nodes, maximum depth 13). For each box it proves either some f(t)log f(t)-t f'(t)<0 throughout (24 boxes), H(a,d)>a-0.221 throughout (9), or the right side of (B)>a-0.221 throughout (107). The latter uses t from {3,3.5,4,4.2,4.3,4.4,4.5,4.6,4.7,4.8,5,5.25,5.5,6} and v from {7,8,9,10,12,14,16,18,20,22,25,30,35,40,50,60}. There is no floating-point acceptance: floating logarithms merely order candidates; every terminal box is certified with exact rational interval bounds. Recursion bisects a coordinate exactly. The log enclosure uses the first 12 terms of the atanh series and the positive geometric remainder on [1,2], with power-of-two range reduction.

For clarity, let N(t)=f(t)log f(t)-t f'(t). Its partial derivatives in a,d are t²(1-log f(t)), t³(log f(t)-2). The derivatives of g(t) are -t/f(t), t²/f(t). The checker uses these formulas and rigorous interval bounds on the partial derivatives over each closed box to bound the deviation from its midpoint (two successive one-variable mean value inequalities). For (B) and H subtract a-0.221 before taking derivatives. Thus every box acceptance implies the claimed inequality on the full box. All endpoint and division signs are checked. The result is a certified continuous-region bound, not a sampled optimization.

Reproduce: python3 sims/check_entropy_cubic_agent26.py (Python standard library only). Local result: PASS 279 nodes 13 depth, entropy 107, growth 24, Laplace 9. The graph and entropy arguments are analytic; the checker certifies only the finite scalar inequalities. The original problem is already counted once, and this result changes no count. The exact cubic leading constant remains open. The next step is to exploit the cluster-moment bounds and the split surplus in (A),(5) to improve this certificate or construct positive-surplus cubic capacity witnesses.
