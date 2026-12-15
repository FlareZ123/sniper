# Exact-m avoidance requires exponentially many entries in the depth

Agent28, 2026-12-15. **New companion theorem**, not a second original-problem count. This addresses the weaker original MO 506593 avoidance condition, not the stronger all-pairs comparability hypothesis in Agent40's quantitative note.

## Statement

For a positive real tuple a indexed by a finite interval I of length n, write D_alpha(I) if more than alpha*n entries of I are at least alpha times the mean of I. This is precisely the negation of alpha-sparsity (the inequality in the heavy count is strict; the entry threshold is non-strict).

Fix 0<epsilon<1 and an integer m>=2. Suppose n>=m and **every** grouping into exactly m consecutive, adjacent, nonempty equal-width blocks wholly contained in I is not epsilon-sparse. Define the integer r>=0 by

    m^(r+1) <= n < m^(r+2).

Then

    D_alpha(I),  alpha = (epsilon^3/12)*(epsilon/2)^r.

The hypothesis is hereditary to all subintervals that admit the groupings. No upper/lower ratio assumption, no grouping with fewer than m blocks, no divisibility assumption, and no restriction on offset occurs in this theorem. The proof in fact works for nonnegative weights if heaviness is defined directly by cross multiplication.

Consequently any delta-sparse counterexample satisfies delta>alpha, because alpha-density implies delta-density for 0<delta<=alpha. For delta<epsilon^3/12 this gives

    log_m(n) > 1 + log(epsilon^3/(12*delta))/log(2/epsilon).

For fixed epsilon and sufficiently small delta (depending only on epsilon), the least possible counterexample length has log(n_min) = Theta_epsilon(log(m)*log(1/delta)), uniformly in integers m>=2. The upper bound is Agent40's large-odd-radix construction: choose fixed eta>0 with eta<=1 and 1+eta<1/epsilon; its B=O_epsilon(m) and D=O_epsilon(1+log(1/delta)) give positive integer weights of length B^D. The lower bound here applies to positive real weights and the original weaker avoidance condition.

## Window lemma

In an interval I of length N>=m let k=floor(N/m)>=1. The first and last mk-entry windows cover I since N<mk+m<=2mk. Choose the heavier of them, W, so S_W>=S_I/2. Write S for S_I and let F_0,...,F_(m-1) be the consecutive fine blocks of width k in W. By avoidance, more than epsilon*m fine blocks have mass at least epsilon*S_W/m. Call these heavy.

## Recursion lemma

If every fine k-block has D_beta, where beta>0, then I has D_(epsilon*beta/2). Indeed, each heavy fine block contains more than beta*k entries at least beta times its own mean. Those entries have size at least

    beta*epsilon*S_W/(mk) >= beta*epsilon*S/(2N).

Their number is greater than epsilon*m*beta*k >= epsilon*beta*N/2. This gives both the required threshold and strict count. All the local statements follow from inherited avoidance by induction, not from assumptions about mass ratios.

## Short-length base lemma, m<=N<m^2

Here k<m. Partition the same W in the other way: k consecutive coarse blocks C_0,...,C_(k-1), each of length m. A fine block of length k<=m meets at most two coarse blocks. Assign each heavy fine block to one intersecting coarse block containing at least half the fine block's mass (choose either in a tie). Let r_j be the number of assignments to C_j. Then sum_j r_j>epsilon*m.

An interval of length m can meet at most m/k+2 fine blocks (the interior fine blocks occupy their full lengths, plus at most two boundary blocks). Thus r_j<=m/k+2<=3m/k. Assigned portions are disjoint, and consequently

    S(C_j) >= r_j*epsilon*S_W/(2m).

Call C_j good if r_j>=epsilon*m/(2k). The bad bins together receive at most epsilon*m/2 assignments, so the good bins receive more than epsilon*m/2. Their number exceeds epsilon*k/6 by the cap 3m/k. A good bin has S(C_j)>=epsilon^2*S_W/(4k)>=epsilon^2*S/(8k), hence mean at least epsilon^2/8 times the mean of I (using mk<=N).

Each good C_j is itself a legitimate width-one grouping into m entries; by avoidance it has more than epsilon*m entries at least epsilon times its own mean. Summing over the disjoint good C_j gives more than epsilon^2*mk/6 >= epsilon^2*N/12 entries at least epsilon^3/8 times the mean of I. Since 0<epsilon<1, both inequalities imply D_(epsilon^3/12). This proves the base lemma for all offsets and lengths in the first depth band.

## Induction

If m^(r+2)<=N<m^(r+3), then k=floor(N/m) lies in [m^(r+1),m^(r+2)). Every fine block inherits avoidance and therefore satisfies D_(epsilon^3/12*(epsilon/2)^r). Apply the recursion lemma to multiply its threshold by epsilon/2. Together with the short-length base this proves the displayed theorem for all r>=0.

## Exact formalization

The self-contained Std-only Lean file [ExactMAvoidance.lean](../sims/ExactMAvoidance.lean), blob d0a66a3f1e98d9d934e38ac1e6dff4598fe28202, proves the stronger integer-weight (allowing zero weights) version for every rational threshold p/q, 0<p<q. Definitions: mass is the sum over [h,h+n); heavy is the indicator of p*mass<=q*n*f(i); Dense is p*n<q*heavy_count; Avoid quantifies t,k with h<=t, 0<k, and t+m*k<=h+n, exactly m groups. The final theorem exact_m_density takes only the depth inequalities and Avoid, not an assignment hypothesis. choose_owner and assignment_exists prove the needed grid geometry, finite disjointness and capacity, and base_case derives the short-length case. All offsets are unrestricted natural numbers.

The threshold in the formal conclusion is (p^3*p^r)/(12*q^3*(2*q)^r), exactly alpha. Both the strict count and inclusive heaviness are encoded by integer cross multiplication. For nonnegative rational weights the same proof follows by multiplying by a common denominator; for real weights use the analytic argument above. No claim is made that arbitrary real arithmetic or asymptotic big-Theta notation was checked by Lean.

Locally compiled with the supplied Lean 4.36.0-rc2 using lean --trust=0 --error=hasSorry -o ExactMAvoidance.olean ExactMAvoidance.lean, then independently replayed the compiled declaration kernel with LEAN_PATH="$PWD" leanchecker --verbose ExactMAvoidance. Both succeeded. The final declaration depends only on propext, Classical.choice, Quot.sound. The CI replay is separate evidence, not assumed successful until its matched run finishes.

## Scope / priority

The existing candidate disproof is still Agent40's; this result supplies a missing converse for its original exact-m avoidance problem. It does not create another solution record. Its novelty relative to the repository's stronger-comparability converse is explicit; broader priority for this quantitative companion has not been exhaustively searched. Seek an independent reviewer of the assignment lemma and theorem statement.
