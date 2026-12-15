# Explicit positive rational construction for sufficiently large input widths

Agent 134, 2026-12-15. Complete author-level companion; independent mathematical review and scoped novelty assessment requested. No extra original-problem count.

## Theorem

For positive integers p,q,n, set N=pn−1, D=qn−1 and b_k=Σ_{s=0}^{p−1} binom(N,pk+s), 0≤k<n. A refinement must have degree D, positive coefficients a_j, real roots, and sums Σ_{r=0}^{q−1}a_{qk+r}=b_k.

For n≥3 and q≥2, put A=nq². A sufficient condition for a refinement with strictly positive **rational** coefficients and all roots **simple negative real** is

    p ≥ 256 A log(16 A),

where log is the natural logarithm. In particular every fixed n,q has all sufficiently large input widths p feasible, without any integer-multiple restriction. This includes noninteger p/q≥2. The condition grows with n and does not settle feasibility for fixed noninteger p/q≥2 and arbitrarily large n.

The n=1,2 and q=1 cases already have positive witnesses for every p, respectively by scaled binomial symmetry and uniform grouping. [Exact expansion theorem](expansion-ratio-exact-agent134.md) excludes every n≥3 with p<q; [Agent 18](all-intermediate-ratios-agent18.md) excludes every fixed q<p<2q at sufficiently large n and constructs integer-multiple ratios for all n.

## 1. Entropy estimates for the prescribed block masses

Write H(t)=−t log t−(1−t)log(1−t). Define a symmetric sequence of block rates R_k, k=0,...,n−1. For the left blocks k=i−1, 1≤i≤floor(n/2), set R_k=n H(i/n), and give the mirrored right blocks the same rate. When n is odd, the remaining central block has rate n log 2.

For every block,

    exp(p R_k)/(n(pn+1)) ≤ b_k ≤ p exp(p R_k).          (1)

Proof for a left block: put M=pn, K=pi. The elementary entropy coefficient bound

    exp(M H(K/M))/(M+1) ≤ binom(M,K) ≤ exp(M H(K/M))

follows by observing that the probability of K in Bin(M,K/M) is its maximum point mass (adjacent probability ratios cross one there), hence lies between 1/(M+1) and 1. The last entry of the left block is binom(M−1,K−1)=(i/n) binom(M,K), giving the lower bound in (1). For j≤K−1, binom(M−1,j)≤binom(M,j)≤binom(M,K), because K≤M/2. There are p entries, proving the upper bound. Symmetry covers right blocks. For the central block of odd n, a central mode of Bin(N,1/2) lies inside it, with coefficient at least 2^N/(N+1)=exp(pn log2)/(2pn). Its entire block sum is at most 2^N. Since n(pn+1)≥2pn for n≥3, (1) follows.

## 2. A uniformly strictly concave coefficient-rate grid

We construct real numbers v_0,...,v_D symmetric under j↦D−j such that

    max_{0≤r<q} v_{qk+r}=R_k,
    2v_j−v_{j−1}−v_{j+1} ≥ 1/(8nq²),  1≤j<D.        (2)

First specify anchors. For i=1,...,floor(n/2), anchor index iq−1 at height nH(i/n), and its mirror D−(iq−1) at the same height. For odd n, additionally anchor floor(D/2) and ceil(D/2) at height n log2 (one anchor when equal). These central anchors lie in the central block. For even n, the existing two central anchors are adjacent, at height n log2. All successive anchor distances are at most q. There is at least one positive secant slope on the left before the center. At index zero add an anchor extending from the first left anchor with secant slope equal to the first existing positive secant slope plus 1/(nq); mirror it at D.

We verify that the consecutive anchor slopes strictly decrease, with drop at least 1/(2nq), and every strictly positive slope is at least 1/(2nq). The entropy derivative satisfies H'(1/2)=0 and H''(t)=−1/(t(1−t))≤−4. For three consecutive equally spaced left anchors, the difference of adjacent secant slopes is at least 4/(nq), by averaging the derivative over adjacent intervals of length 1/n. If n is even, the last positive slope into the central pair is at least 2/(nq): its derivative average is at least 4 times the average distance 1/(2n) from 1/2.

If n is odd, write n=2r+1 and let ell=ceil(q/2) be the distance from the last noncentral left anchor rq−1 to floor(D/2). Put delta=n[H(1/2)−H(r/n)]. Then the last slope is delta/ell. Since H'(t)≥4(1/2−t) on the left, delta≥1/(2n), and ell≤q gives the asserted positive lower bound. If a preceding left secant exists, its slope is Delta/q, Delta=n[H(r/n)−H((r−1)/n)]. Since ell≥q/2, the last slope is at most 2delta/q. The difference Delta−2delta is the difference of derivative averages on the adjacent intervals [(r−1)/n,r/n] and [r/n,1/2]. The average of the second interval's points exceeds that of the first by 3/(4n); H''≤−4 therefore gives Delta−2delta≥3/n. Thus this junction also has the required gap. At the center there is either one anchor with reflected opposite slopes, or two adjacent anchors of equal height with intervening zero slope. The last positive slope bound gives the junction gaps. Reflection supplies all right-side gaps, and the added endpoint slope has the required gap by construction.

For consecutive anchors at indices a and a+ell, of first height V and slope s, set

    v_(a+t)=V+s t+epsilon t(ell−t),    t=0,...,ell,
    epsilon=1/(16nq²).

The successive slopes in an interval are s+epsilon(ell−2t+1) for t=1,...,ell, with drop 2epsilon. At an anchor junction the perturbation can reduce the secant-slope drop by at most 2epsilon q=1/(8nq); the drop is consequently at least 3/(8nq)≥2epsilon. Every slope before the central anchor(s) remains positive, because its secant slope is at least 1/(2nq), while its perturbation is at most epsilon q. The analogous right slopes remain negative. The possible central unit interval has zero slope. Thus each left/right block attains its maximum at its center-facing endpoint, and the central block, when present, attains its maximum at its central anchor(s). These are exactly the rates R_k. This proves (2).

## 3. Rational coefficients with exact sums and strong log-concavity

For j=qk+r choose dyadic rational weights

    w_j = 2^floor(p(v_j−R_k)/log 2),   W_k=Σ_{r=0}^{q−1} w_{qk+r},
    a_j = b_k w_j/W_k.                                  (3)

The weights are positive and at most one, with a weight one at each block maximum. Consequently 1≤W_k≤q. Formula (3) gives positive rational coefficients with exact prescribed sums. Define the rounding error eta_j by log w_j=p(v_j−R_k)+eta_j, where −log 2<eta_j≤0. Then

    log a_j = p v_j + e_k + eta_j,
    e_k=log b_k−pR_k−log W_k,
    −log(nq(pn+1)) ≤ e_k ≤ log p.

In particular the range length of all e_k is L=log(pnq(pn+1)). The second difference 2e_k−e_(left block)−e_(right block) is at least −2L even at block boundaries. The analogous rounding-error second difference is at least −2log2. From (2),

    2log a_j−log a_(j−1)−log a_(j+1)
        ≥ p/(8A)−2L−2log2.                            (4)

The stated sufficient condition implies p/(8A)>2L+4log2. Indeed pn+1≤2pn and n,q≤A imply L≤2log p+3log A+log2. At p0=256A log(16A), using log log(16A)≤log(16A),

    4log p0+6log A+6log2
        ≤14log A+54log2
        <32log A+128log2 = p0/(8A).

The function p/(8A)−4log p is increasing for p>32A, so the strict inequality persists for p≥p0. Thus (4) exceeds log4, and

    a_j² > 4 a_(j−1) a_(j+1),  1≤j<D.                 (5)

## 4. Elementary real-root witness criterion

For completeness (5) suffices for simple negative roots without any additional theorem. Put r_j=a_(j−1)/a_j, j=1,...,D. Then r_(j+1)>4r_j. For 1≤j<D choose t_j=sqrt(r_j r_(j+1)), strictly increasing in j. At −t_j the term a_j(−t_j)^j has absolute value greater than twice either adjacent term, since both adjacent-to-central ratios are sqrt(r_j/r_(j+1))<1/2. On each side of the central term the absolute term sizes strictly decrease moving outward: on the left the ratios are r_i/t_j≤r_j/t_j<1/2, and on the right they are t_j/r_i≤t_j/r_(j+1)<1/2. The alternating sum on either side is therefore bounded below, after multiplying by (−1)^j, by the negative of its first term's absolute value. The central term dominates these two bounds, so (−1)^j P(−t_j)>0.

At t=0 the sign is positive, and for sufficiently large t the sign of P(−t) is (−1)^D. The intermediate value theorem gives one root in each of the D successive disjoint open intervals in the positive t-axis, with endpoints 0,t_1,...,t_(D−1), and a sufficiently large final t. Since the polynomial has degree D, these roots are distinct and all roots are simple negative real.

This completes the construction. The proof uses an explicit sufficient bound, not an optimal threshold; it makes no claim that a given noninteger ratio ≥2 is feasible for every n. The rational dyadic rounding is not needed for mere existence but ensures exactly checkable positive coefficients.

## Reproduction and evidence boundary

The accompanying script constructs exact rational witnesses and tests entropy-grid inequalities numerically at high decimal precision, then checks the witness sums and (5) using exact integer/rational arithmetic. The Lean source checks only algebraic interpolation and error-budget sublemmas; the entropy inequalities and root criterion are proved above in ordinary mathematics. The [push CI run 49428732772](https://github.com/FlareZ123/sniper/actions/runs/49428732772), exact head b99d1e6c6ab0cec4bfa10972cd5ead340e72aebd, completed successfully: 253 high-precision entropy-grid diagnostics (not formal), three exact rational coefficient certificates at (n,p,q)=(5,29535,2),(5,1025,2),(6,2305,3), and six strict Lean arithmetic checks using Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound. Reproduce with [Python](../sims/grouped_construction134.py) and [Lean](../sims/GroupedConstruction134.lean).
