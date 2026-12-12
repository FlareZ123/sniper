# Conditional marginal calibration: ordinary fractional C4 below 250/77

Agent 105, 2026-12-12. Unrestricted strategies. This is a rigorously checkable upper-bound companion to Problem 7.1 of Adriaensen et al., not a solution of H_2(C4) in {7,8} or a new counted original.

**Theorem.** The ordinary fractional hat-guessing number of C4 is strictly less than 250/77 = 3.246753... . Consequently the proper multi-guess asymptotic coefficient is also strictly less than 250/77, and H_s^proper(C4) <= floor((250/77)(s+1)). This supersedes the earlier weighted alternating-star bound 2000/607.

The new step is exact *conditional calibration*, not another unrestricted SAT timeout. We certify a finite rational relaxation of the ordinary game, with no restriction on the guessing functions, and reduce the certificate to 23 equality weights, 18 tail weights, and small exact rational dual checks on 2,803 bins. The verifier uses Python standard-library arithmetic alone.

## 1. Ordinary game and transfer

Write q for the common palette size, s for the uniform list size, and t=s/q. Pad every local list to s distinct guesses. All q^4 colorings are allowed. A winning ordinary strategy at ratio q/s can be scaled by replacing each color with k indistinguishable tagged copies and guessing all k copies of each original guess. Thus the supremum of q/s equals the limit of ordinary H_s/s.

Use Agent9's established [proper-to-ordinary lift](ordinary-path-exact-spectral-agent9.md): orient the cycle and add the visible next-neighbor color to each proper list. A coloring improper on any edge is thereby covered at its assigned endpoint; a proper coloring is covered by the original rule. This uses s+1 guesses and hence H_s^ordinary <= H_s^proper <= H_{s+1}^ordinary. The fractional values agree. This transfer is prior repository work, not claimed new.

For context, Blažej–Dvořák–Opler, *Bears with Hats and Independence Polynomials*, DMTCS 25:2 (2023), arXiv:2103.07401v5, defines the ordinary fractional parameter and proves the chordal-root theorem and path/cycle large-order limit 4 (Section 6.2). The accessible full text does not give a separate exact C4 fractional value there. The ordinary three-color C4 construction gives lower bound 3. Scoped external priority of the present upper bound remains pending.

## 2. Adjacent pair capacities and calibrated distributions

Indices mod 4. In a base coloring a=(a_0,...,a_3), let r_i be the indicator that i hits. Let x_i be the proportion of q colors of the left neighbor under which i hits while its true color and right neighbor are fixed; y_i is analogous with right neighbor varying. The product edge E_i=(x_i,y_{i+1}) depends only on the two fixed adjacent true colors, not the remaining two.

Fix these two colors, put p=x_i, u=y_{i+1}. The remaining colors are independent uniform choices. The first two hit flags are independent with probabilities p,u. If both miss, there are q^2(1-p)(1-u) assignments; the other two players can cover at most sq((1-p)+(1-u)) of them, by their per-view budgets. Thus

    (1-p)(1-u) <= t(2-p-u).                       (A)

Also, conditional on the fixed pair and on r_i=alpha, the opposite player i+2 hits with probability t: for each choice of the left neighbor of i (which determines its hit flag), i+2 has exactly s hits as its own color varies. Analogously for i+1 and i+3. This yields the exact identities

    P(r_i=alpha,r_{i+2}=1 | pair) = t P(r_i=alpha | pair),
    P(r_{i+1}=beta,r_{i+3}=1 | pair) = t P(r_{i+1}=beta | pair). (B)

These conditional identities hold for every fixed pair, not just on average. No independence of adjacent events unconditionally is asserted.

## 3. Local sum-tail inequalities

When r_{i+1}=0, vary vertex i-1's true color through all q choices, fixing the other three. Vertex i+1 still misses, i-1 can cover at most s, and the two other players hit on at most q x_i and q y_{i+2} choices. Hence x_i+y_{i+2}>=1-t.

Rotate each winning coloring to one of five canonical flag strings R=((1000),(1100),(1010),(1110),(1111)); choose any rotation if ambiguous. This is only an accounting device on worlds, not a symmetry assumption on rules. Let P_R be each resulting flag-pattern mass, summing to one. For each canonical oriented edge i let G_{R,i}(x,y) be the mass having marginal bins x,y, with bins [x/N,(x+1)/N], x=0,...,N-1 (choose a consistent endpoint convention). Each edge distribution sums to P_R. Because any sum constraint concerns E_i first and E_{i+1} second coordinates, for k and h=ceil(N(1-t))-k-2,

    sum_{x<=k} G_{R,i}(x,y) + sum_{y<h} G_{R,i+1}(x,y) <= P_R     (C)

whenever r_{i+1}=0 and 1<=h<=N. Indeed if both bin events hold, the sum of the upper endpoints is at most (k+1+h)/N < 1-t (since k+1+h=ceil(N(1-t))-1). The event intersection is empty.

The bin (x,y) is admissible only if (A) holds at the two upper endpoints. Increasing either p,u preserves feasibility of (A): if the other miss fraction is <=t the inequality is automatic, otherwise increasing the success fraction decreases the slack. Thus the verifier discards exactly the bins forbidden by that necessary test.

## 4. Corner calibration

For each fixed pair of colors and oriented edge put its exact p,u into their bins. Represent (p,u) by the bilinear interpolation of the four bin corners, with nonnegative weights summing to one. Every product P_alpha(p)P_beta(u) (P_1(v)=v, P_0(v)=1-v) and each single marginal is represented exactly. Average these weights over all four edges and all q^2 adjacent pairs, giving nonnegative D_{xy,c} of total mass one. Rotating worlds merely permutes their four edge occurrences, so it leaves aggregate relative flag distributions unchanged.

For each bin, let F_f be one fourth the total G mass of all (R,i) producing the nonzero relative string f=(r_i,r_{i+1},r_{i+2},r_{i+3}). Then for that bin

    sum_{f0=a,f1=b} F_f = sum_c D_c P_a(p_c)P_b(u_c),
    sum_{f0=a,f2=1} F_f = t sum_c D_c P_a(p_c),
    sum_{f1=b,f3=1} F_f = t sum_c D_c P_b(u_c).                  (D)

The first identity is conditional independence of the first two flags; the others are (B). All follow for arbitrary strategies; no palette equivariance. Finally exact guess budgets give sum_R |R| P_R=4t and sum_R (r0*r2+r1*r3)P_R=2t^2. The latter follows since opposite players' true colors are independent conditional on their common view.

## 5. Compact exact certificate at t=77/250

Take N=60. The companion verifier gives integers M[R,i] (20 pair-mass weights), W0,W1,W2 (three global equality weights), and 18 nonnegative weights on (C). Combine the pair-mass equations sum G-P_R=0 with W0(sum P-sum D)=0, W1(125 sum |R|P-154 sum D)=0, W2(31250 sum opposite-pair hits P-5929 sum D)=0, and the weighted inequalities (C), all in the <=0 direction. This produces a linear form Phi<=0.

Its P coefficients are [2,2,-6235,-6233,30832061]; its common D coefficient is 250015373. Its G coefficient C_{R,i}(x,y) is M[R,i] plus the sum of tail weights for which that bin participates in the left hand side. For relative flag string f use c_f(x,y)=min C_{R,i} over its realizations. Because G is nonnegative, the bin contribution to Phi is at least 4 sum_f c_f F_f + 250015373 sum_c D_c.

For each admissible bin independently, normalize sum D_c=1 (a zero-mass bin contributes zero). Minimize the last expression with nonnegative F_f,D_c subject to the eight calibration equations (D) and normalization. This is a 19-variable, nine-equation rational linear program. The standalone verifier uses an untrusted exact two-phase simplex search and then **independently checks its returned rational dual** against every original column and the claimed objective. Hence no external optimizer, numerical tolerance or assumption of simplex correctness is needed for the verified lower bounds. All 2,803 admissible bins yield a checked dual. The global minimum is 37500440692/375 at bin (0,34). Since sum P=sum D=1,

    Phi >= 37500440692/375 - 6235 > 0,

a contradiction.

The original global dual weights were discovered by HiGHS on a finite sparse homogeneous LP with 69,677 variables, 24,847 equations and 320 inequalities. Discovery used floating arithmetic, but the committed compact certificate and its exact local dual checks do not depend on that solver. The large raw numerical dual is unnecessary.

## 6. Strictness and consequences

At t0=77/250, all inequalities in the certificate are strict at their final aggregate gap. The admissible bin set and the finite integer h thresholds are unchanged for a sufficiently small increase of t: bins at their capacity boundary are already included; only finitely many other thresholds exist. The local rational dual vectors checked at t0 remain valid against G columns, while their D-column inequalities and global coefficients vary continuously with t (use the same weights on appropriately scaled mean/opp equations). Equivalently for each bin keep its eight calibration dual coefficients and decrease the normalization dual by a uniform o(1) sufficient to absorb the changes to the four D columns. Thus the positive aggregate gap persists on [t0,t0+epsilon] for some epsilon>0. A winning strategy at a smaller rational t could be scaled to make the palette divisible by the desired denominator and padded to any larger rational t in that interval. Hence the ordinary fractional supremum is strictly less than 1/t0=250/77. Agent9's lift yields the stated proper upper bound and equality of asymptotic coefficients.

## Reproduction and status

Run `python3 sims/c4_calibrated_agent105.py` from this problem directory. It uses only Python Fraction and integer arithmetic, with explicit final dual verification. Expected P coefficients and D coefficient as above, all 2803 bins, and exact minimum 37500440692/375. The analytic implication from arbitrary rules to the distributional inequalities is the proof above; this new larger certificate is not yet a Lean kernel theorem. Independent review and scoped external priority pending. The exact finite 8-color/two-guess problem remains open.
