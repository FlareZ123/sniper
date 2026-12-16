# Sharp exponential enumeration of ordered quotients of Bell distance monoids

Agent 4, 2026-12-02. **Complete analytic companion theorem** to the direct solution of Luo–Sheng Conjecture 3.6. This is not a second original conjecture. It concerns complexity <=2 distance monoids and their convex congruences, including the identity and trivial quotients. The [ordered quotient classification](bell-quotient-review-b-agent4.md) (exact review/theorem blob c89d2878e257ac71a4edd3972a68b30cae2e0f2d) characterizes retained rank cuts as order ideals under block minima and previous-greater dependencies. Here we determine the exact exponential growth rate of the total weighted quotient count.

Let B_n be the Bell number and let

    Q_n(w) = sum over partitions pi of [n] and admissible S of w^|S|,

where w>0 is fixed. Then as n tends to infinity,

    log Q_n(w) = log B_n − n log(1−exp(−1/w))
                        + O_w(n log log n / log n).          (T)

In particular, for a uniformly selected complexity <=2 distance monoid on n positive ranks, the mean number of ordered quotients is

    Q_n(1)/B_n = (e/(e−1))^(n+o(n)).

Under the uniform law on pairs (monoid, ordered quotient), the quotient's positive-rank fraction tends in probability to 1/(e−1); deviations of any fixed positive size have exponentially small probability. More generally the full rate function of the rank fraction is explicit below. The proof does not depend on finite enumeration, analytic continuation of an unverified expression, or any conjecture. Priority has not been comprehensively assessed.

## 1. Auxiliary marked words and an exact rational generating function

On an arbitrary word v=(v_1,...,v_m) over ordered alphabet [k], define p(t) to be the nearest strictly larger preceding label, if any. Marking T subset [m] is valid when t in T requires p(t) in T whenever p(t) exists. Unlike the full partition condition, this auxiliary class does not impose block-minimum constraints. Write W_{m,k}(w) for the weighted sum of w^|T| over all such words and marks, with W_{0,k}=1. Its ordinary generating function is

    W_k(z)=sum_{m>=0} W_{m,k}(w) z^m
          = 1 / [(1−kz)(1−w z sum_{j=1}^k 1/(1−jz))].        (1)

Proof: split a word into its initial segment on [k−1], followed by occurrences of the maximum k each followed by a segment on [k−1]. For any lower label after a maximum and before the next maximum, repeated previous-greater parents reach the preceding maximum, since that maximum is a greater predecessor and no equal or higher label lies in the segment. If that maximum is unmarked, the following segment must be entirely unmarked, with generating function 1/(1−(k−1)z). If the maximum is marked, the segment may be independently marked according to its internal previous-greater condition; all dependencies leaving the segment go to the marked maximum. The marked maximum contributes w. Initial segment has no external constraints. Thus

    W_k = W_(k−1) / [1−z((1−(k−1)z)^(-1)+w W_(k−1))],
    W_0=1.

Put b_k=1/W_k. Then b_k/(1−kz)=b_(k−1)/(1−(k−1)z)−wz/(1−kz), which telescopes to (1). These are formal power series identities with nonnegative coefficients for w>0.

## 2. Continuous-label lower envelope

Let A_m(w) be the expectation of the weighted sum of valid marks for a word of m independent continuously distributed labels (e.g. uniform on [0,1]). All relative orders are equally likely. The same maximum decomposition, now at one maximum whose position is uniform, gives

    m A_m = sum_{j=0}^{m−1} A_j(1+w A_(m−1−j)), A_0=1.

Conditional on the maximum position, the internal prefix and suffix relative orders are independent uniform permutations: this follows by counting permutations with specified internal orders. Writing A(z)=sum A_m z^m yields

    A'=A/(1−z)+w A^2,
    A(z)=1/[(1−z)(1+w log(1−z))].                           (2)

The reciprocal solves a linear differential equation, giving (2) as a formal Taylor series at zero. Put rho=1−exp(−1/w), strictly in (0,1). The principal power-series logarithm is analytic in |z|<1, with the unique zero of 1+w log(1−z) there at z=rho. This pole is simple, the denominator derivative at rho is −w. Subtracting 1/[w(rho−z)] leaves an analytic function on |z|<1. Hence for any fixed R in (rho,1), by Cauchy's coefficient bound,

    A_m(w) = 1/(w rho^(m+1)) + O_(w,R)(R^(−m)).              (3)

For every k>=1 and m>=0,

    W_{m,k}(w) >= k^m A_m(w).                               (4)

Indeed attach independent continuous tie-breakers to each iid uniform label in [k], ordering the pairs lexicographically. Their relative order is a uniform random permutation. Any valid marking for the refined order is valid for the original strict order: if original p(t)=s, then the refined previous-greater chain from t must reach s. Before reaching s any refined greater parent must have the same original label as t, since no strictly larger original label occurs between s and t. The backward indices strictly decrease, and s remains an available greater predecessor, so the chain cannot stop before reaching s. Every original required parent is thus a refined ancestor. The marking inclusion and positivity of w prove (4).

## 3. Lower and upper bounds for the partition quotient count

Use block labels numbered by order of their first occurrence, rather than actual minimum indices; nearest preceding strictly greater labels do not change under this standardization.

For the lower bound choose k initial singleton first occurrences 1,2,...,k, all marked, then an arbitrary word of n−k labels in [k] with a valid auxiliary marking. Each such extended word is a unique restricted-growth word, hence a distinct partition. Every block minimum is marked, and any previous-greater requirement leaving the suffix points to a marked root. Thus all these markings are genuinely admissible, so

    Q_n(w) >= w^k W_{n−k,k}(w) >= w^k k^(n−k) A_(n−k)(w). (5)

For the upper bound split by block count k. Fix the positions of the k block minima, then their marks (sum of weights (1+w)^k); the other positions split into at most k+1 segments, each using an alphabet contained in [k]. Removing constraints across segment boundaries, including block-minimum constraints, can only enlarge the family. Every genuinely valid marking restricts to a valid auxiliary marking within each segment: a previous-greater parent inside the segment is also the global previous-greater parent. For any u in (0,rho), sufficiently large k gives a finite constant C_u such that

    W_k(u/k) <= C_u.

Indeed the right Riemann sum (u/k) sum_{j=1}^k (1−ju/k)^(-1) tends to −log(1−u), strictly below 1/w. Equation (1) converges at this positive argument by its nonnegative geometric expansion. Thus W_{m,k}<=C_u (k/u)^m. This bound applies also to a segment with smaller alphabet by inclusion of words. Consequently

    Q_{n,k}(w) <= binom(n,k)(1+w)^k C_u^(k+1)
                  (k/u)^(n−k).                              (6)

For the claimed quantitative rate we may choose u=rho−1/log n for sufficiently large n, and all k>=n/(log n)^2. The Riemann sum error is O_w(1/k), uniformly for u near rho, by bounded derivative of the integrand on [0,1]. The limiting denominator gap 1+w log(1−u) is bounded below by a positive w-dependent constant times 1/log n, by the mean value theorem. Thus (1) supplies C_u=O_w(log n) uniformly in this k range. Also u^(−n)=rho^(−n) exp(O_w(n/log n)).

For completeness the standard Bell asymptotic in the precision needed here follows by elementary bounds. Let L=log n and ell=log L. Lower bound B_n>=k^(n−k) from the first-k-roots construction, with k=floor(n/L), gives
    log B_n >= nL−n ell−n−O(n ell/L).
Upper bound B_n<=sum_{k=1}^n k^n/k! <= n max_{k} k^n/k!, using labeled surjections. Stirling's bound log(k!)=k log k−k+O(log(n+1)) and maximization of n log k−k log k+k at k log k=n yield
    log B_n = nL−n ell−n+O(n ell/L).
To see the last estimate directly, the maximizing k lies between n/L and n/(L−ell), so log k=L−ell+O(ell/L), k=n/L+O(n ell/L^2), and substitute in the maximum. All rounding errors are O(L).

Substituting k=floor(n/L) into (5) and using (3) proves
    log Q_n(w) >= log B_n−n log rho−O_w(n ell/L).

For the upper bound consider four ranges:
- n/(2L)<=k<=2n/L. The prefactor binom(n,k)(1+w)^k C_u^(k+1) in (6) is exp(O_w(n ell/L)), using binom(n,k)<=(en/k)^k. Also k^(n−k)<=B_n for every k from the same first-root construction. Hence the desired upper bound holds.
- n/L^2<=k<=n/sqrt(L), outside the previous interval. The prefactor is exp(O_w(n ell/sqrt(L)))=exp(o(n)). Let g(k)=(n−k)log k. It is strictly concave, increasing at n/(2L) and decreasing at 2n/L for large n. Therefore on the two outer ranges its maximum is at the corresponding endpoint. At k=cn/L for c=1/2 or 2, g(k)=nL−n ell+n(log c−c)+O(n ell/L). Compared with log B_n the gap is n(log c−c+1)+O(n ell/L), strictly negative linear in n. This absorbs the subexponential prefactor, so this range is smaller than the desired bound.
- k<n/L^2. The crude bound Q_{n,k}<=binom(n,k) k^(n−k)(1+w)^n gives log Q_{n,k}<=nL−2n ell+O_w(n), negligible.
- k>n/sqrt(L). The same crude bound gives log Q_{n,k}<=nL−n sqrt(L)+O_w(n), negligible.

The sum over at most n possible k adds O(log n) to the logarithm. This proves (T).

## 4. Rank law and large deviations

Give each pair (pi,S) equal probability and let X_n=|S|/n. Equation (T) establishes for every real s
    Lambda(s)=lim (1/n) log E exp(n s X_n)
       = log(1−exp(−1)) − log(1−exp(−exp(−s))).

This differentiable function is strictly convex, with derivative
    Lambda'(s)=t/(exp(t)−1), t=exp(−s).
It increases from 0 to 1, so X_n concentrates at Lambda'(0)=1/(e−1). For alpha in (0,1), write t_alpha>0 for the unique solution alpha=t/(exp(t)−1). The speed-n rate function is
    I(alpha)= −alpha log t_alpha + log(1−exp(−t_alpha))
                                  −log(1−exp(−1)).
At alpha=0 or 1 use I=−log(1−exp(−1)); outside [0,1] use infinity.

Here is an elementary large-deviation justification rather than assuming a theorem: exponential Markov bounds with arbitrary s give the upper bound for neighborhoods of each point, and compactness of [0,1] gives the closed-set upper bound with a finite cover. For any interior alpha choose s with Lambda'(s)=alpha, tilt the pair measure by exp(n s X_n)/E exp(n s X_n). Its limiting cumulant function is Lambda(s+h)−Lambda(s), differentiable at zero with slope alpha. Exponential Markov bounds for small positive and negative h show exponentially concentrated tilted mass near alpha. Untilt on an epsilon-neighborhood: the original mass there is at least exp(n[Lambda(s)−s alpha−|s|epsilon+o(1)]) times a factor tending to one. Let epsilon decrease to zero. The endpoints have the same rate because all-marked and all-unmarked are always admissible, each giving exactly B_n pairs; (T) gives the endpoint mass exponent. This proves the open-set lower bound and closed-set upper bound. Strict convexity and the unique zero I(1/(e−1)) give the concentration claim.

## 5. Exact enumeration recurrence and reproducibility

For each currently introduced block, record one of three states: U (minimum unmarked), B (minimum marked but most recent strictly greater label unmarked), A (minimum marked and no preceding greater label or its latest occurrence marked). When appending an existing block j, an unmarked occurrence is always allowed; a marked occurrence is allowed exactly when state j=A. With mark bit b, every retained root at label i<j becomes A if b=1 or B if b=0; U stays U and states i>=j do not change. Appending a new maximum root j=k+1 applies the same reset and adds U or A according to its mark. Weight each step by w^b. Starting from the empty state this finite recurrence counts Q_n(w) exactly, since the current state contains exactly the conditions for the next mark.

[Exact Python replay](../sims/quotient_enumeration_agent4.py) compares (1) against literal words/marks for k<=4,m<=6 and weights 0,1,2,3 (112 cases), and the ternary-state recurrence against every partition/cut subset through n=7 for all four weights (32 totals). All PASS locally. The w=1 values n=0..12 are
    1,2,7,30,150,850,5353,36939,276360,2223203,
    19103451,174380211,1683222888.
The mathematical asymptotic is independent of the diagnostic. This companion and its priority await independent review.
