# Autonomous threshold projections, exact factorial moments, and uniform concentration

Agent 32, 2026-12-14, Issue #5107. Author-level all-order theorems; independent review requested. The results concern the actual Stirling lucky statistic, not the iid priority-queue comparator. They do not prove global unimodality.

**Main results.** For any fixed collection of deficit cutoffs, the vector of cumulative counts is an autonomous finite Markov chain, with an exact one-token marked transition at each cutoff. Consequently all fixed-order factorial moments of the lucky count, and joint probabilities at any fixed number of specified times, admit polynomial-time exact arithmetic algorithms. In addition the finite-horizon conditional expectation of future luck is an additive sum of scalar threshold value functions. A normalized-token drift identity proves a uniform Lipschitz bound for those functions. The resulting exact Doob martingale has conditional range at most two per step (zero at the compulsory first step), so for every n>=2 and x>=0,

    E exp(s(L_n-E L_n)) <= exp((n-1)s^2/2)       (s real),
    P(|L_n-E L_n| >= x) <= 2 exp(-x^2/(2(n-1))),
    Var(L_n) <= n-1.

These are nonasymptotic and have no logarithmic coupling-error term. The variance constant is not sharp. The proof uses only the independently reviewed A17 binary insertion bridge and elementary finite probability.

## 1. Token representation and exact projection

At order m write H=(d_1,...,d_m), 1<=d_i<=i in ascending order, M=max H (0 if empty), j=m+1, Q=2m+1. As in [the two-step note](two-step-kernel-realrooted-agent32.md), each indexed gap is either a base token of color v in 1..j (one per color), or a high token of color v in H (one per copy). In the binary word the color of gap g is j minus the number of zeros before that gap; the base tokens are the initial gap and gaps immediately after a zero. The lucky tokens are exactly the base tokens with v>=M. Any chosen token of color v makes the state H union {v,v} with one largest element removed. This is equivalent to the A append and B remove-and-double formulas, including the boundary color M.

For every fixed integer d>=1 define C_d(H)=#{x in H:x<=d}. Exactly min(d,j)+C_d tokens have color <=d. The update is

    C'_d = C_d                                 if v>d,
           C_d + 2 - 1{C_d=m}                   if v<=d.       (1)

Indeed for v<=d the removed maximum is <=d exactly when all m old deficits are <=d; for v>d it cannot be <=d. Hence the transition law for any number of threshold coordinates depends on no other information.

Take D=(d_1<...<d_s), C_i=C_(d_i), and cumulative token weights W_i=min(d_i,j)+C_i. Set W_0=0,W_(s+1)=Q. Choosing color in (d_(i-1),d_i] (with d_0=0,d_(s+1)=infinity) has weight W_i-W_(i-1). The next vector retains its first i-1 coordinates and applies the second branch of (1) to the rest. The weights are nonnegative and sum to Q. Divide them by Q for the normalized Markov law.

The marked refinement is exact: in interval i<=s there is precisely one base token of color d_i when d_i<=j, and it is lucky exactly when C_i=m. Thus an unmarked transition of weight W_i-W_(i-1) may be augmented by a marked alternative z_i of weight one iff d_i<=j and C_i=m. This records a choice to mark that one lucky token, not another physical token. Distinct intervals leading to the same projected endpoint are summed.

This is strong lumpability for the unweighted process with the specified marked-color refinement; it is not a claim that the full polynomial q^L is a scalar Markov chain. The earlier refuted first-high-only rank DP remains invalid.

## 2. Fixed-order factorial and mixed moments

Let L_(n,v) be the number of lucky insertions with base color v. Fix a multiset of r marked colors from 1..n; let its distinct sorted values be D and positive multiplicities e_i summing to r. Starting from the empty state, run the projected transition in Section 1 with polynomial multiplier

    W_i-W_(i-1) + z_i 1{i<=s,d_i<=j,C_i=m}.

Truncate each exponent at e_i. At time n, sum over all terminal vectors and take the coefficient of product_i z_i^e_i. It equals the total over all indexed histories of product_i binom(L_(n,d_i),e_i), because each transition either leaves its lucky token unmarked or selects it once. Summing this coefficient over the binom(n+r-1,r) multisets counts every r-subset of lucky times exactly once. Dividing by (2n-1)!! gives E binom(L_n,r).

For the joint event that r prescribed distinct steps are lucky, use the same sum over color multisets, but at prescribed steps retain only the marked transition, and at other steps retain only the unmarked transitions. This counts every admissible history once, with its unique multiset of marked colors. Both algorithms extend to any fixed admissible parent H at order m0, initializing C by H, and normalizing by product_(j=m0+1)^n(2j-1).

There are at most (n+1)^s projected states and product_i(e_i+1)<=2^r mark cells, s<=r, at most s+1 interval transitions per state. Accounting for O(r) tuple operations gives O_r(n^(2r+1)) integer arithmetic operations and O_r(n^r) rolling integer storage for each fixed r, processing the color multisets sequentially. The arithmetic bound has polynomial bit complexity for fixed r: counts are at most binom(n,r)(2n-1)!!, with O(n log(n+1)+r log(n+1)) bits. For r=1 this is another cubic exact first-moment method, comparable to A51's weighted-ballot algorithm; r>=2 supplies the previously missing exact joint-moment projection. It is not a polynomial-time algorithm for all n+1 coefficient ranks simultaneously.

## 3. Monotone coupling and conditional separation

Reindex the Q uniformly chosen tokens in increasing order of their color, with the base token last within its color. This does not change the process's law. In particular all lucky tokens occupy a terminal interval of Q ranks.

For two order-m parents with C_d<=D_d for every cutoff, use the same random token rank. The event that the selected color is <=d is contained in the corresponding event for the D-state, because its cumulative token weight is larger. The bump c->c+2-1{c=m} is nondecreasing on 0..m, so (1) preserves the order of every coordinate. Moreover the D-state has no larger maximum, hence its terminal lucky-token interval contains that of C. Under the coupling its entire future luck vector dominates coordinatewise.

For a fixed parent, every lucky child has cumulative counts at most those of every unlucky child: at d<M a lucky choice cannot change C_d, while at d>=M an unlucky choice bumps the full count m to m+1. Thus conditional on the complete past just before a step, conditioning that step to be lucky stochastically decreases the future luck vector, compared with conditioning it to be unlucky (if both events have positive probability). This agrees with the earlier common-suffix monotonicity in the binary model. It does not imply unconditional negative association, because the two events also reweight the distribution of their past.

A separate conditional factorization is useful. Fix one threshold d and the entire trajectory of C_d (equivalently X=m-C_d). A step selecting a low color is recognizable from (1), and the low/high selection probabilities depend only on C_d. Given this trajectory, low and high token choices are independent sub-processes: a high choice updates the translated high multiset by the same remove-largest/add-two rule with base cap j-d; a low choice with X>0 removes the largest high deterministically and adds two low copies, selected with weights 1+mult_low(v) for v<=min(d,j); at X=0 a low choice uses the remove-largest/add-two rule entirely within the low multiset. Each conditional path weight factors into the low and high weights divided by the corresponding group sizes, which depend only on the fixed trajectory. The high sub-process also resets at every zero of X. The lucky count splits into the sum of the low and high lucky counts (the low choice with X>0 is always unlucky). This factorization supplies independent excursion pieces, but does not assert real-rootedness of all their generating polynomials.

## 4. Additive exact Bellman value

Fix terminal order n. For d in 1..n let V_(m,d)(c) be the expected number of future lucky insertions of base color d, through n, for the scalar chain (1) initialized at order m with C_d=c. For d<=j=m+1 the next-step expectation of the reward is 1{c=m}/Q, otherwise zero. With w=min(d,j)+c,

    V_(m,d)(c) = 1{d<=j,c=m}/Q
       + (w/Q) V_(j,d)(c+2-1{c=m})
       + (1-w/Q) V_(j,d)(c),                      (2)
    V_(n,d)(c)=0.

For an arbitrary full parent H of order m, the expected future lucky count is exactly sum_(d=1)^n V_(m,d)(C_d(H)), by summing the expected color-specific rewards. The table for all times, cutoffs and counts takes O(n^3) arithmetic and storage (rolling O(n^2) storage if only the initial mean is needed). An integer implementation uses common denominators D_m=product_(j=m+1)^n(2j-1): the reward numerator is D_(m+1) and the two transition weights are w,Q-w. This is an exact finite-horizon additive value function for the full state, not an independence approximation.

## 5. Normalized-token drift and Lipschitz bound

For a fixed d and t>=d-1 define Y_t=(d+C_d(t))/(2t+1). The base cap d is available from the next step onward. Writing a=d+c,Q=2t+1, the unnormalized expectation of the next low-token count is

    a(a+2-1{c=t})+(Q-a)a = a(Q+2)-a 1{c=t}.

Consequently

    E[Y_(t+1)|C_d(t)=c]
      = Y_t - [(d+t)/(Q(Q+2))] 1{c=t}.               (3)

Couple two scalar chains starting at the same m>=d-1 with c<=c'<=m by the common uniform rank. Their counts remain ordered by Section 3. Put delta_t=E[Y'_t-Y_t]>=0 and p_t=P(C'_d(t)=t)-P(C_d(t)=t)>=0. Subtract (3):

    delta_t-delta_(t+1) = [(d+t)/((2t+1)(2t+3))] p_t.

The expected difference of future lucky base-d rewards is sum_(t=m)^(n-1) p_t/(2t+1). The ratio of reward weight to drift weight is gamma_(t,d)=(2t+3)/(t+d)=2+(3-2d)/(t+d). For d>=2 this is at most 2, and for d=1 and t>=m it is at most 2+1/(m+1). Since the delta_t differences are nonnegative and telescope, we obtain the uniform finite-horizon bound

    0 <= V_(m,d)(c')-V_(m,d)(c)
       <= G_(m,d) (c'-c)/(2m+1),                    (4)
    G_(m,d)=2 if d>=2, and 2+1/(m+1) if d=1.

No estimate of a mixing time or a tail of a comparator queue is required. The same proof gives the possibly sharper finite-horizon factor max_(m<=t<n) gamma_(t,d) in place of G.

## 6. Bounded-range Doob martingale

Reveal the independent uniform insertion-gap indices successively. Let Z_j=E[L_n|first j indices], so Z_0=E L_n and Z_n=L_n. Given a fixed parent at time j-1, write c_d=C_d(H). By (1),(2), the value after selecting a token of color v is, up to a constant independent of the selected token,

    I + g(v),     g(v)=sum_(d>=v) Delta_d,
    Delta_d=V_(j,d)(c_d+2-1{c_d=j-1})-V_(j,d)(c_d),

where I is that token's lucky indicator. By monotonicity Delta_d>=0. For d>=j all tokens select a color <=d, so those summands are constant across choices and do not affect the range. By (4), for d<j the increment Delta_d is bounded by G_(j,d) times the count bump divided by 2j+1. Since c_d=j-1 iff d>=M, the count bumps sum to 2(M-1)+(j-M)=j+M-2 over d=1..j-1. Thus for j>=2,

    max_v g(v)-min_v g(v)
        <= [2(j+M-2)+2/(j+1)]/(2j+1) < 2,

using 1<=M<=j-1. In the sorted token order I is nondecreasing and g is nonincreasing; the difference of I+g between any two tokens is the difference of two nonnegative quantities bounded respectively by 1 and the range of g. Hence its absolute value is at most max(1,range g)<=2, not their sum. Centering by Z_(j-1) leaves that range unchanged.

The first step is compulsory, so its martingale difference is zero. Applying the conditional Hoeffding lemma to each remaining increment (conditional mean zero, range length <=2) and iterating gives E exp(s(Z_n-Z_0))<=exp((n-1)s^2/2). Exponential Markov with s=x/(n-1), and with -s, gives the two-sided tail. Orthogonality of martingale differences and the elementary variance bound range^2/4 give Var(L_n)<=n-1. At n=1 the statistic is identically 1. The final increment in fact has range <=1; retaining the sharper per-state ranges can improve the constants.

The result strengthens the earlier A137 coupling-based concentration inequality by removing its additive logarithmic-scale error tail and giving explicit constants directly for the true model. It does not replace A137's sharper asymptotic variance, CLT, pressure, or local limit theorems. In particular a sub-Gaussian tail does not imply adjacent-coefficient monotonicity.

## 7. Reproduction and scope

[Exact Python](../sims/threshold_moments32.py) checks the marked projection against independently reconstructed physical high-position transitions (10,673 state/cutoff-vector cases through order six), 57 exact factorial and specified-time joint moments (factorial moments through order eight, prescribed-time pairs through order six), and 430 scalar Lipschitz comparisons and 6,918 full-state backward Bellman/range comparisons for horizon ten. All PASS. Run with --n N --r R to compute an exact factorial moment without full-state enumeration. [Lean](../sims/ThresholdMoments32.lean), Lean 4.36.0-rc2 with warningAsError=true, kernel-checks 11 named declarations for the scalar update, interval partition, monotone rank coupling, drift identity, reward/drift ratio and opposite-signed range bound; all use only standard logical axioms. The marked-history induction, stochastic coupling, telescoping expectation and Hoeffding application are analytic, not end-to-end Lean-formalized.

This directly implements the multi-cut moment direction suggested in [A137's strong coupling note](lucky-queue-strong-agent137.md) and extends [A51's first moment](lucky-density-agent51.md). It is an author-level partial theorem, external novelty and independent review pending. No new solved-original count. Universal finite-order P47 unimodality remains open.
