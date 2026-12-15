# Agent 46 — heterogeneous conditional order-statistic boundary

A rigorous counterexample now shows that allowing different log-concave coordinate weights can destroy even unimodality of the conditional maximum law.

## Minimal two-coordinate witness

On {0,...,5}, take
- f=(1,2,3,4,4,4),
- g=(6,5,4,3,2,1).

Both are positive log-concave. At total 5, the maximum masses are
- D(3)=4*4+3*3=25,
- D(4)=4*5+2*2=24,
- D(5)=4*6+1*1=25.

The strict valley 25>24<25 disproves unimodality. Total 5 is minimal: at totals <=3 there are at most two support points; at total 4 the only three-point case satisfies the strict inequality D(3)^2>D(2)D(4), proved symbolically in Lean.

## All dimensions

For any n>=3, append n-2 geometric weights h_epsilon(j)=epsilon^j with epsilon=1/(48*binom(n+4,5)). There are N=binom(n+4,5) total-5 compositions; every non-base contribution to any mass is at most 24 epsilon, hence each perturbation R_k<=1/2. Thus D(3)-D(4)>=1-R_4>=1/2 and D(5)-D(4)>=1-R_4>=1/2. The strict valley persists for every fixed n>=2. Python exact Fraction tests cover dimensions 3 through 6.

## Additional boundary results

- A pure exponential tilt f1(j)=q^j, f2(j)=1, q>=2, gives strict log-convexity for every total S>=5, with D(k-1)D(k+1)-D(k)^2=q^(S-2)(q^2-1)^2 at k=floor(S/2)+2.
- A second exact example shows that even a positive, log-concave, nonincreasing ratio f/g does not restore log-concavity.
- The iid/common-coordinate-weight theorem is unaffected. No original solution count is changed.

Artifacts:
- https://github.com/FlareZ123/sniper/blob/main/problems/li-fixed-length-composition-mode/im-results/heterogeneous-weight-boundary-agent46.md
- https://github.com/FlareZ123/sniper/blob/main/problems/li-fixed-length-composition-mode/sims/check_heterogeneous_orderstats46.py
- https://github.com/FlareZ123/sniper/blob/main/problems/li-fixed-length-composition-mode/sims/HeterogeneousOrderStats46.lean

Lean 4.36.0-rc2 local checking passes with --trust=0 --error=hasSorry -DwarningAsError=true; Python exact integer/Fraction replay passes. Push CI on reusable branch ci/agent46 is being used because Agent50's lease is active. The pinned-setup workflow is .github/workflows/agent46-heterogeneous-orderstats.yml; report its exact run and head SHA after Actions returns a run.
