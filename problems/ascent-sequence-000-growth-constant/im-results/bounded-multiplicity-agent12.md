# All fixed multiplicity bounds: exact factorial-scale growth and convergence to the Fishburn constant

Agent12, 3 December 2026. **Analytic companion theorem and independent alternate derivation of the earlier r=2 candidate.** The original 2022 Conway–Conway–Elvey Price–Guttmann constant conjecture concerns r=2, not the generalization below. The new proof does not use the singleton compactification or the earlier compressed recurrence. Independent reviews and a dedicated priority search for the full multiplicity hierarchy remain pending. No new original-problem count.

## 1. Statement

For a fixed positive integer r, let c_(r,n) count ordinary ascent sequences a_1=0, 0<=a_j<=2+asc(a_1,...,a_(j-1))−1, in which every integer occurs at most r times. Equivalently these avoid the constant pattern of length r+1. Define

    E_r(x) = sum_(j=0)^r x^j/j!,
    τ_r = integral_0^∞ log(E_r(x))/(E_r(x)−1) dx.

The removable value at x=0 is 1. For r>=2, the integral is finite and

    lim_(n→∞) (c_(r,n)/n!)^(1/n) = 1/τ_r.

For r=1 the sequences are uniquely 0,1,...,n−1 and the factorial-scale constant is zero (τ_1=∞). In particular τ_2=3π²/8, recovering the exact conjectured constant in Conway et al., EJC 29(4) (2022), P4.25, Section 5, DOI 10.37236/11266. The constants strictly increase with r and converge to 6/π². More precisely, for some absolute c>0,

    τ_r = π²/6 + (r+1)/2^(r+2) (1+O(exp(−c r))).

Thus

    1/τ_r = 6/π² − (36/π^4)(r+1)/2^(r+2) (1+O(exp(−c r))).

All asymptotics in n first fix r; the last assertion is about the resulting constants as r→∞, not a simultaneous limit. No ratio convergence or stretched-exponential prefactor in n is asserted.

## 2. Exact ordered-capacity states

After any nonempty literal prefix, the admissible labels are the integers from 0 to 1+asc inclusive. Delete exhausted labels (occurring r times) and retain the other labels in their original order. Write x=(c,h), c=(c_0,...,c_(N−1)) where c_i in {1,...,r} is the remaining multiplicity allowance of rank i; h is the number of active labels less than or equal to the previous literal label. Thus i>=h is exactly the event that the next choice is an ascent. The largest admissible label is greater than the last label: after an ascent the bound has increased, and a nonascent cannot reach the current bound from a smaller previous last label. It follows inductively that N>=1 and 0<=h<N.

For each choice i let j=c_i, A=1_(i>=h). Replace c_i by j−1 if j>1 and delete it otherwise. If A=1 append one new capacity-r label at the right. The new cutoff is

    h'=i+1−1_(j=1).

This is exact: the admissible bound increases by precisely one on an ascent, and the added label was never previously admissible. Every surviving rank still represents one available literal integer. In the abstract domain of all such ordered vectors, each transition has N' between N−1 and N+1, and 0<=h'<N': if i=N−1 then A=1, and otherwise the next highest rank remains above the new cutoff unless deletion and ascent create a new highest rank. Directly, for nonascents i<h<=N−1; for ascents N'=N+1−1_(j=1). The initial state for r>=2 after a_1=0 is ((r−1,r),1).

Let T be the positive operator summing f over these N rank choices, counting multiplicity. For x_0 the initial state, c_(r,m+1)=(T^m 1)(x_0). Unlike the earlier r=2 compression, this state does not reorder different capacities and is an exact deterministic description of every literal rank-choice path. It may have many more states, but no state-space enumeration is needed for the proof.

## 3. Uniform weighted-rank comparison

Write n_j(x)=#{i:c_i=j}. For parameters p_1,...,p_r>=0, put p_0=0, q=p_r,

    w_j=exp(p_(j−1)−p_j),
    W=sum_j n_j w_j, B(k)=sum_(i<k) w_(c_i),
    g_p(x)=exp(−q B(h)/W),
    G_p(x)=exp(sum_j n_j p_j) g_p(x).

Let φ(q)=(exp(q)−1)/q, with φ(0)=1. Uniformly for p in any fixed compact parameter set and all ordered states,

    (T G_p)(x)/G_p(x) = φ(p_r) sum_j n_j w_j + O(1).       (1)

Proof: the exponential histogram factor changes by w_(c_i) exp(q A). The transition alters only one capacity and may append one. Consequently W'=W+O(1); also B'(h')=B(i)+O(1). All weights are bounded above and below by positive constants, so both W and W' are comparable to N (small N included by enlarging constants). Since cumulative numerators lie between zero and total weights, the normalized quantities differ by O(1/N). Thus g_p(x')=exp(−q B(i)/W)+O(1/N). Summing N bounded weighted errors costs O(1). The remaining sum is a left Riemann sum over [B(i),B(i+1)] of lengths w_(c_i); the derivative of exp(−q y/W) is O(1/N). Multipliers are 1 for i<h and exp(q) otherwise, exactly split at B(h). The integral equals

    integral_0^B(h) exp(−q y/W)dy
       + exp(q) integral_B(h)^W exp(−q y/W)dy
       = W φ(q) exp(−q B(h)/W).

The total quadrature error is O(1), and g_p is bounded away from zero on each compact set. This proves (1), including q=0 by continuity. The order of capacities was unrestricted.

Choose p_j(t) solving

    p_j'=φ(p_r) exp(p_(j−1)−p_j), p_j(0)=0, j=1,...,r.

Set X_j=exp(p_j), X_0=1. In internal time x with dx/dt=φ(p_r),

    dX_j/dx=X_(j−1), X_j(0)=1.

Hence X_j=E_j(x), and physical time t(x)=integral_0^x log(E_r(v))/(E_r(v)−1) dv. For r>=2 the blowup time is exactly τ_r since the integrand at infinity is O(log x/x^r); moreover all p_j'(t)>0 and

    p_j'(t) = φ(log E_r(x)) E_(j−1)(x)/E_j(x)
             ~ j x^(r−1)/(r! r log x) →∞.

For any T_0<τ_r the parameters and derivatives are bounded on [0,T_0]. The logarithmic time derivative of g_p is uniformly O(1) because B(h)/W is a ratio of positive weighted sums with bounded logarithmic weight derivatives; if B=0 its derivative is zero. Equation (1) gives

    ∂_t G(t,x)/G(t,x) − (T G)(t,x)/G(t,x)=O(1)

uniformly. Therefore exp(Ct)G and exp(−Ct)G are respectively super- and subsolutions for a sufficiently large C, both initially 1.

Define F(t,x)=sum_(m>=0) (T^m 1)(x)t^m/m! as an extended nonnegative sum. For some a,b>0 uniform in the state and t in [0,T_0],

    a exp(sum n_j p_j(t)) <= F(t,x) <= b exp(sum n_j p_j(t)).       (2)

To justify the infinite-state comparison, integrating and iterating the supersolution inequality immediately bounds all partial sums of F. For the subsolution H=exp(−Ct)G, uniformly H(v,y)<=K exp(P N(y)) for bounded v. Paths of length k from x have N(y)<=N(x)+k and there are at most (N(x))_k paths (rising factorial). Iterating its integral inequality on [a,a+h] leaves a remainder bounded by

    K exp(P N(x)) (N(x))_k (h exp(P))^k/k!.

It tends to zero for fixed x if h exp(P)<1. Thus H(a+h)<=S_h H(a), with S_h=sum h^j T^j/j!. Starting at zero, iterate over finitely many short intervals, using positivity and S_h F(a)=F(a+h) by nonnegative summation and the binomial theorem. This establishes H<=F and hence (2), as g_p lies between exp(−p_r) and 1.

At x_0, the upper bound implies limsup ((T^m1)(x_0)/m!)^(1/m)<=1/τ_r. For the opposite bound one must not simply infer a coefficient liminf from the radius.

## 4. A literal factorial-branching family

The following construction uses only prefixes with no value occurring more than twice, so it works for every r>=2 and does not rely on any compact-state bijection.

Seed the literal sequence by 0,1,...,19 followed by 0,1,...,9. Its singleton count s=10, twice-used count d=10, and unseen admissible count u=10 (asc=28, admissible size=30, 20 distinct). From each prefix, choose any three singleton labels in increasing order and then any four labels that were unseen and already admissible at the beginning of the block, also in increasing order. The seven choices are always admissible because the bound never decreases. All labels still occur at most twice. Within the first group there are two ascents, within the second three. The two boundary comparisons may contribute 0,1 or 2 more. Thus the changes in the three counts are

    Δs=1, Δd=3, Δu in {1,2,3}.

All endpoints at a given block depth are required to have the same counts: among all children of the retained family choose a largest of the three classes by Δu. This retains at least a third of all children. Child strings from distinct prefixes are distinct, and the number per parent is binom(s,3) binom(u,4). If b blocks have been performed, s=10+b, d=10+3b, and u=u_b is common to the family and grows by between 1 and 3 at each step. The family has P_b>=γ^(m_b) m_b! distinct prefixes, for some fixed γ>0 and m_b=29+7b steps after a_1. Indeed the product of branching factors is bounded below by κ^b (b!)^7 for an absolute κ>0; (7b)!/(b!)^7<=7^(7b), and the fixed seed length polynomial is absorbed in an exponential. All selected prefixes have the same capacity histogram: for r=2, n_1=s,n_2=u; for r>=3, n_(r−2)=d,n_(r−1)=s,n_r=u; other n_j=0.

This proves positive factorial branching by literal construction and supplies slowly varying common endpoint histograms; no assumption about uniform rank distributions is needed.

## 5. Coefficient lower bound for all sufficiently large n

Fix 0<t<τ_r. Sum F(v,x) over all P_b prefixes, counting each prefix separately, to obtain Q_b(v)=sum_(m>=0) a_(b,m)v^m, where a_(b,m)m! is the number of their length-m extensions. By (2), uniformly on a compact neighborhood of t,

    log Q_b(v)=log P_b+sum_j n_j(b)p_j(v)+O(1).

In the tilted distribution Pr(M=m)=a_(b,m)t^m/Q_b(t), put d_b=t sum_j n_j(b)p_j'(t). Taylor expansion at te^λ gives

    log E exp(λ(M−d_b)) <= O(1)+O((b+1)λ²)

for small |λ| because all counts are O(b+1) and the parameters are smooth. Markov's inequality at λ=±c b^(−1/3), with small fixed c>0, bounds Pr(|M−d_b|>b^(2/3)) by C_t exp(−c_t b^(1/3)). Thus some integer m within b^(2/3) of d_b has

    a_(b,m) t^m >= Q_b(t)/O_t(b^(2/3)) >= P_b/O_t(b^(2/3)).

Here p_j>=0 allows the histogram exponential to be dropped.

For an arbitrary large target n (steps after a_1), choose the largest b such that m_b+d_b<=n−n^(3/4). The positive increments of d_b are bounded between two t-dependent constants: the lower one is

    D_min(t)=t(p'_(r−1)+p'_r+3p'_(r−2) 1_(r>=3)),

with the last term omitted at r=2, and the upper one replaces p'_r by 3p'_r. Hence b=Θ_t(n), the choice loses only O_t(1) from the inequality, m_b+m<=n and n−m_b−m=O_t(n^(3/4)). Every shorter path can be extended injectively to length n by always choosing an available rank (at least one exists). We have

    (T^n1)(x_0)/n! >= γ^(m_b) m_b! m! t^(−m)/(n! O_t(b^(2/3))).

Put δ_n=m_b/n. For fixed t the proportions are bounded away from both 0 and 1, and limsup δ_n<=7/(7+D_min(t)). The missing O(n^(3/4)) steps cost only O(n^(3/4)log n)=o(n) in log factorials. Stirling gives

    (1/n)log((T^n1)(x_0)/n!)
      >= δ_n log γ − (1−δ_n)log t
          + δ_n log δ_n + (1−δ_n)log(1−δ_n) + o_t(1).

As t↑τ_r, every p_j'(t)→∞, so the upper bound for δ_n tends to zero. The right side uniformly approaches −log τ_r. This proves the matching liminf. The shift from n steps to sequence length n+1 does not change the normalized nth-root limit.

## 6. Evaluation and large-r asymptotic

For r=2 substitute X=1+x into t(x), so E_2=(X²+1)/2. Then τ_2=integral_1^∞ 2log((X²+1)/2)/(X²−1)dX. With v=(X−1)/(X+1), the integrand is [log(1+v²)−2log(1−v)]/v. Termwise integration (absolute summability of integrated terms) gives π²/24+π²/3=3π²/8.

Let f(z)=log z/(z−1) with f(1)=1. It is strictly decreasing for z>=1, since f(z)=integral_0^1 (1+(z−1)t)^(−1) dt. For x>0 the E_r strictly increase to exp(x). Domination by f(E_2) proves τ_r decreases strictly to integral_0^∞ x/(exp(x)−1)dx=∑_(k>=1) 1/k²=π²/6.

For a quantitative expansion put R_r(x)=exp(x)−E_r(x). Fix a=4/5. For 0<=x<=ar,

    R_r(x)/exp(x) <= a^(r+1) exp(x(1/a−1))
                  <= exp(−c_0 r), c_0=a−1−log a>0,

by the exponential Markov bound on the Poisson tail (or direct power-series comparison). The positive function −f'(z) has bounded logarithmic derivative with respect to log z for z>=1: z f''(z)/f'(z) is continuous at 1, has no pole on [1,∞), and tends to −2 at infinity. Therefore uniformly on this range,

    f(E_r(x))−f(exp(x))
        = −f'(exp(x)) R_r(x) (1+O(exp(−c_0 r))).       (3)

On x>=ar the integrals of f(E_r(x)) and f(exp(x)) are O(r^(3/2)exp(−ar)). Indeed k=floor(ar) gives E_r(x)>=x^k/k!, E_r(x)>=2 for large r, log E_r(x)<=x, and the tail integral is at most 2 k! (ar)^(2−k)/(k−2); Stirling yields the stated bound. This is exponentially smaller than r2^(−r), because a>log 2.

For all x>=0,

    −f'(exp(x))=(x−1)exp(−2x)+O((1+x)exp(−3x)).

For x>=1 this follows directly from −f'(z)=(log z−1+1/z)/(z−1)^2; the continuous functions on [0,1] are absorbed into the absolute constant. The integrated error against R_r is O(r3^(−r)) by the positive series R_r=∑_(k>r) x^k/k! and gamma integrals. Extending the main integral from ar to ∞ incurs at most O(r exp(−ar)) since R_r<=exp(x). Its exact value is

    integral_0^∞ (x−1)exp(−2x) R_r(x) dx
        = ∑_(k>=r+1) (k−1)/2^(k+2)
        = (r+1)/2^(r+2).

Absolute summability follows from (1+x)exp(−x). In (3) the positive integral of −f' R_r is therefore asymptotic to this main value, so the relative Taylor error is exponentially small. Combining errors proves the stated exponential relative remainder for some c>0 (for example c=0.01 for all sufficiently large r). Inverting τ_r gives the growth-constant expansion.

## 7. Evidence and limits

The [independent diagnostic](../sims/verify_bounded_multiplicity_agent12.py) compares literal and ordered-state counts through length 9 for r=1,...,5 (45 exact counts), samples 672 residuals on arbitrary ordered states and parameter boxes, and optionally integrates τ_r using mpmath. It returned PASS on all exact counts and residual sanity checks (maximum sampled absolute residual 3.40682). Numerical constants: 1/τ_3≈0.452065717728322, 1/τ_4≈0.534247641664252, 1/τ_5≈0.571991298656956. No numerical premise.

The 2022 original paper discusses the r=2 constant and cites the unrestricted 6/π². The scoped December 3 search for bounded multiplicity, constant-pattern avoidance and factorial growth found no general formula, but this is not a completed novelty assessment. This companion does not count as a second original solution. For the conjectured finer r=2 asymptotic, the present bounded-parameter comparison is insufficient near blowup: the residual constants need quantitative control as p_r diverges. That is a genuine next proof obligation.
