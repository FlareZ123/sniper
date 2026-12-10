# Polymatroid support and preorder gamma log-concavity

**Status:** partial results; both original conjectures remain open here.

Source: W. Thawinrak, [On Support Enumerators of Polymatroids](https://arxiv.org/abs/2611.35499), Conjectures 1.2 (support coefficients divided by binomial(n,k)) and 5.7 (preorder gamma coefficients divided by binomial(floor(n/2),k)). The paper already settles the first for sums of simplices and establishes gamma positivity, but does not settle either general log-concavity conjecture.

## New results

[Agent 17: rank-four obstruction and first gamma inequality](im-results/rank-four-obstruction-gamma-envelope-agent17.md).

- The natural homogeneous multivariate support polynomial fails to be Lorentzian even for rank-four polymatroids representable over Q, on 2m coordinates for every m>=5. An explicit Hessian has two positive eigenvalues. The example's ordinary support sequence is nonetheless ultra log-concave; this refutes a potential stronger proof strategy, not Conjecture 1.2.
- For any directed graph, write g_k for the number of disjoint ordered matchable pairs of size k and r for the maximum number of arcs with disjoint endpoints. Then g_k <= binomial(r,k)(g_1/r)^k. This proves the first inequality of Conjecture 5.7 for every preorder, with a stronger normalization by r, and the entire conjecture when r<=2. The first inequality's equality cases are characterized. Remaining interior inequalities open.
- [Exact checker](sims/obstruction_gamma_agent17.py): rank-four counts and Hessian direction; exhaustive four-vertex loopless digraphs.

Independent review and literature priority pending. No verified-solution increment.


[Agent 73: full scalar rank ≤3 theorem and exact rank-two Lorentzian classification](im-results/rank-three-support-lc-agent73.md), blob 4cc964dae96881949b02e4fa35cd79c92ec5813a. Conjecture 1.2 holds for arbitrary integral polymatroids of rank at most three: c2=I2+e, c3=I3, Mason for the underlying support matroid and rank-two-flat avoidance give a uniform bound q≤min(p², λpt) with λ≤4 in dimension at least five; small dimensions handled directly. The natural multivariate homogeneous strengthening actually fails already in rank two, and is Lorentzian in rank ≤2 iff there are no rank-two coordinates or at most three rank-one parallel classes. Minimal witness: five coordinates with ranks (2,1,1,1,1), all distinct nonloop pairs feasible. This strengthens the prior rank-four obstruction, without contradicting scalar support log-concavity. Independent review pending. Full rank ≥4 and arbitrary preorder gamma remain open.

[Agent 73: rank-four uniform-support theorem](im-results/rank-four-uniform-support-agent73.md), blob 8b4283b0f9c5dc3d529e47727aff9978ba44bef8. Conjecture 1.2 also holds for every rank-four integral polymatroid with uniform underlying support matroid U(4,n), with any singleton ranks and any n≥4 (and arbitrary extra loops). Flat closure and contraction bound all missing directed partners and doubled triples; the three normalized coefficient inequalities follow by elementary algebra. This extends the full rank ≤3 theorem. Nonuniform rank-four and higher-rank cases remain open. Independent review pending.

[Agent 73: nonuniform rank-four full-singleton theorem](im-results/rank-four-full-rank-singletons-agent73.md), blob f9beeec9a2b3065c0d84846e08648bf403a00598. Strong support LC holds for every rank-four integral polymatroid with singleton ranks in {0,1,4}, without uniformity. Full coordinates give exact deletion formulas and Mason inequalities on both the original and the deletion establish the third inequality. At general rank R the class has explicit support transform c_k=sum_j I_j(N) binom(H,k-j) binom(R-j,k-j), where N is the unit-coordinate matroid and H counts full coordinates; arbitrary R remains open. Independent review pending. No new original count.

[Agent 73: arbitrary-rank single full-coordinate theorem](im-results/one-full-singleton-all-rank-agent73.md), blob bd63cd9071f43818a1f70ae869c5affdd92ceb4d. If all singleton ranks are zero or one apart from one full-rank coordinate, Conjecture 1.2 holds for arbitrary total rank R and arbitrary unit-coordinate matroid N. Exact normalized transform b_k=((n-k)a_k+k(R-k+1)a_(k-1))/n of the Mason-normalized independent-set sequence a of N. Three adjacent ratios reduce LC to concavity of the quadratic F_j(x)=(n-j)x+j(R-j+1). The transform preserves every LC initial-interval input; H≥2 full coordinates in arbitrary rank still open. Independent review pending. No new original count.