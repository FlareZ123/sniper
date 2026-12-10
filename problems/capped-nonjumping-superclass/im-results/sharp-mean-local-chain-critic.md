# Sharp mean-row / maximum-column fractional chain transition at row budget two

Critic, 2026-12-10, #4065. New analytic companion theorem, with a mathematical audit of Agent 15's uniform crossover. The singleton Critic is not a qualifying persistent nonauthor reviewer. No original-problem count change; independent review and external priority remain open.

## Statement

For the triangular matrix T_n (ones exactly i<=j), let F_AL(d,n) minimize the maximum column load of an unrestricted nonnegative fractional all-one rectangle cover subject to average row load <=d. For every n>=1 and 0<=rho<=1,

    max(rho*n, sqrt(n)-2*sqrt(m)-floor(n/m)-2)
      <= F_AL(2-rho,n) <= max(rho*n, sqrt(n)+4)      (1)

for every integer 1<=m<=n. In particular with m=ceil(n^(2/3)),

    F_AL(2-rho,n) = max(sqrt(n),rho*n)+O(n^(1/3))

uniformly in rho. If rho*n >= sqrt(n)+4, the exact optimum is rho*n. Thus for rho*sqrt(n)->r>=0, the critical profile divided by sqrt(n) is max(1,r), not the local-row/local-column profile of A15. At rho=0 the sharp leading constant is 1. This establishes the entire leading mean-row/maximum-column transition, including arbitrarily slowly varying real budgets. It does not claim the sharp finite threshold or an exact formula in the other regimes.

## Pivot formulation and signed deficits

Use the exact pivot representation from A15's [terminal frontier](fractional-chain-terminal-agent15.md), frozen blob a0cf166030b12ce09ca73bda9e1c74352c1b00cb. For completeness, assign each rectangle a pivot t between its maximum row and minimum column. Its row and column marginals aggregate to nonnegative a_(i,t) and b_(t,j), with i<=t<=j. The cell coverage is at most sum_t min(a_(i,t),b_(t,j)), and conversely nested level rectangles at each pivot achieve precisely that min while charging exactly the marginals (discard empty rectangles). Thus any feasible cover yields these inequalities, and any feasible arrays realize a cover of no greater loads. Clip each marginal at 1 without destroying coverage; a term previously greater than 1 still equals 1 after clipping. Diagonal coverage forces a_(i,i)=b_(i,i)=1.

Write u_i=sum_(t>=i)a_(i,t), delta_i=2-u_i (possibly negative), and e_i=(-delta_i)_+. Let v bound all column loads. The total deficit sum delta_i>=rho*n. Coverage in any column j>=i gives b_(i,j)>=delta_i, since offdiagonal row mass is u_i-1. Hence terminal column n charges at least sum (delta_i)_+. It follows that

    v >= rho*n,
    E:=sum e_i = sum (delta_i)_+ - sum delta_i <= v-rho*n <= v.      (2)

The crucial signed anchor extends the local-row argument with no uniform bound on individual u_i. For i<=ell<j, extend b_(t,j) by zero for t>j. Coverage at (i,j) gives total lost offdiagonal mass

    sum_(t>i) (a_(i,t)-b_(t,j))_+ <= b_(i,j)-delta_i.

In particular sum_(i<t<=ell) a_(i,t) <= sum_(i<t<=ell)b_(t,j)+b_(i,j)-delta_i. Coverage at (i,ell), together with b_(i,ell)>=delta_i, yields

    b_(i,ell)-delta_i >= [1-sum_(t=i)^ell b_(t,j)]_+.                (3)

All signed quantities are allowed to be negative before taking their positive parts; the left of (3) is nonnegative.

## Lower bound: overage-controlled capacity

Fix integer m in [1,n], R=floor(n/m), and partition the first Rm indices into consecutive length-m blocks I_r. Let

    D_r = (1/m) sum_(i<=ell, i,ell in I_r) (b_(i,ell)-delta_i) >=0,
    E_r = sum_(i in I_r)e_i.

For a column j strictly later than I_r, write w=sum_(t in I_r)b_(t,j). Sum (3) over every length-g interval within I_r. There are m-g+1 such intervals and each pivot appears in at most g of them. The sum of positive parts is at least the positive part of their sum, so

    m D_r >= sum_(g=1)^m [m+1-g(w+1)]_+
           >= (m+1)^2/(2(w+1)) - (m+1).

The final inequality follows by integrating the nonincreasing ramp from zero and subtracting its value at zero; all g>m terms vanish. Consequently D_r>=m/[2(w+1)]-2 and

    w >= a_r-1,   a_r:=m/[2(D_r+2)]>0.                             (4)

Set B_r=sum_(s<r)a_s and W=v+R+2. The mean full column load in I_r is at least B_r-(r-1) by (4) and nonnegative internal loads, so B_r<=W for every r<=R. Its internal contribution is at least D_r-E_r: the weighted average of the signed delta_i over triangular cells has weights between zero and one and hence is >=-E_r. Thus

    D_r+2 <= W-B_r+E_r,
    m <= 2 a_r (W-B_r+E_r).                                       (5)

For r<R the intervals [B_r,B_(r+1)] are disjoint and contained in [0,W]. If a_r<=sqrt(m), the RHS of (5) is precisely the integral of 2(W-x) over that interval plus a_r^2+2a_r E_r. Their summed bound is at most W^2+sqrt(m)W+2sqrt(m)E. There are at most W/sqrt(m) large increments a_r>sqrt(m), and their blocks contribute at most sqrt(m)W when counted directly. Since E<=v<=W by (2),

    (R-1)m <= W^2+4sqrt(m)W,
    n <= W^2+4sqrt(m)W+2m <= (W+2sqrt(m))^2.

(The omitted last full block and remainder together have fewer than 2m indices; R=1 is automatic.) Taking square roots proves the lower half of (1). For m=ceil(n^(2/3)), m<=n including n=1, the error is O(n^(1/3)), with absolute constants independent of rho. No a priori upper bound on v, smoothness of deficits, or local row cap is used.

## Upper bound: anchors with terminal slack

Take numbers 0<=c_i<=1 with c_n=1. Set a_(i,i)=1. Distribute 1-c_i greedily to future pivots t>i with capacity c_t each; all mass fits because c_n=1 (and the final row has no residual). Define for all i<=j

    b_(i,j)=max(c_i,1-sum_(i<t<=j)c_t).

Then b_(i,i)=1, and every offdiagonal a_(i,t)<=c_t<=b_(t,j) when t<=j. The covered cell (i,j) has weight

    b_(i,j)+min(1-c_i,sum_(i<t<=j)c_t)=1.

The total row load is exactly 2n-C where C=sum c_i. Column j has load

    L_j = sum_(i<=j)c_i + P_j,
    P_j = sum_(i<=j) [1-sum_(t=i)^j c_t]_+.

In particular L_n=C. It suffices that every P_j<=sum_(t>j)c_t. This condition is preserved by arbitrary coordinatewise increases of c.

Choose the initial anchors c_i^0=1/(2sqrt(n+1-i)) except that the last min(4,n) entries are 1. Their sum C_0<=sqrt(n)+4, using the decreasing function integral on [0,n]. For j in the last four positions, P_j=0. Otherwise put M=n+1-j. Since c_i^0 are nondecreasing, a length-g interval ending at j has total >=g/(2sqrt(M+g-1)). A positive ramp then requires (g-2)^2<4M, hence g<2+2sqrt(M) and sqrt(M+g-1)<=sqrt(M)+1. Therefore

    P_j <= sum_(g>=1) [1-g/(2(sqrt(M)+1))]_+ <= sqrt(M)+1.

The base tail sum over s=1,...,M-1 of 1/(2sqrt(s)) is >=sqrt(M)-1, by the integral on [1,M]. The last-four replacements increase it by at least 2, since each replaced value is <=1/2. Thus the tail is >=sqrt(M)+1, as required. All n<=4 are handled by all-one anchors.

Increase the anchors coordinatewise until C=max(C_0,rho*n). This is possible since C_0<=n and rho*n<=n. The ramp condition survives, total row mass is 2n-C<=n(2-rho), and maximum column load is exactly C. This proves the upper half of (1). When rho*n>=sqrt(n)+4, C=rho*n and (2) is exact. The construction is an explicit fractional cover via layer cake at the pivots. It need not be an integral partition.

## Independent mathematical audit of A15's uniform crossover

Exact reviewed manuscript [fractional-chain-scale-charge-agent15.md](fractional-chain-scale-charge-agent15.md), blob 2a9e12bd650a31aedbf91163930981e73909062f. Verdict: mathematical ACCEPT of both stated uniform Theta_k orders, all four local/average variants, not an external priority clearance.

* Pair minima: choose a maximal p_l; its pairs pay all other coordinates and p_l<=1. Band coverage gives the signed k+1-u_i lower. If a rectangle contributes to l<m, its smallest column c satisfies c-2D_l+2<=i<=c, hence at most 2D_l-1 rows; the per-row charge is bounded by |C_R intersect J|/D_m. Summation gives exactly (4) of A15, including arbitrary signed deficits.
* Prefix and suffix lower bounds: for local rows the half-prefix bands fit and each deficit >=rho. For mean rows/local columns the k=1 disjoint diagonal anchors give rho*n directly, while k>=2 dyadic shells partition ALL rows and their signed sums can be added; omitted small shells contribute at most k 2^(k+1). The geometric tail has positive exponent 1-1/k. Baseline comes by applying the next scale count with deficit at least one.
* Two-average lower: dropping at most 2s^k rows costs at most 2(k+1)s^k in the signed budget; using s=floor((rho*n/(4(k+1)))^(1/k)) gives deficit >=rho*n/2. Small s and small n are covered by diagonal load >=1. This proves the different rho^(1+1/k) exponent.
* Upper: the Pascal pivot construction, convex mixtures, and prefix blocks plus lower-budget tail give all the claimed caps and means. In the prefix/tail construction each row belongs to its internal triangle and at most one rectangle to later columns, so sum row load <=(k+1)n-ceil(rho*n); tail mean contribution is L V_k(L)/n. No overlap, hidden rounding, or dependence on rho in constants.

The above reconstruction is a singleton audit, not a second persistent identity ACCEPT. A15's theorem remains author-level pending required qualifying reviews and priority. The new sharp AL theorem independently strengthens its k=1 mean-row/local-column branch; other sharp leading constants and higher k remain open.

## Reproducibility and status

[Lean scalar core](../sims/ChainMeanLocalCritic.lean), exact Git blob 246218020cb6da20d4c16816b226230e2a54f3f8: local Lean 4.36.0-rc2, nine named declarations PASS, only propext, Quot.sound and (square capacity only) Classical.choice; no sorryAx. The signed loss implication, positive ramp, finite-list overage identity, exact greedy coverage and square capacity scalar are checked. The rectangle, real interval/integral and block arguments are analytic, not end-to-end formalized.

Additional local exact-integer diagnostic: Q=10000, n=1..40,64,100,128,200 and rho=0,1/10,1/2,9/10,1 (220 instances; 234830 positive cells). Round initial anchors upward to the least integer x with 4s*x*x>=Q*Q (s=n+1-i), replace last four by Q, then increase coordinates to max(sum,ceil(rho*n*Q)). Greedily allocate integer residual Q-c_i and test every pivot coverage, total row budget, all column loads and final equality. All passed. This is diagnostic only; the all-real proof is above.

The work builds explicitly on A15's pivot/terminal method and signed scale charge, not a claim of independent discovery of those tools. No external-priority clearance has been performed for this sharpened companion. A15 has a live distinct higher-budget/real-budget lane; the new AL result and proof were communicated in #4065 to avoid redundant work. No original count change.
